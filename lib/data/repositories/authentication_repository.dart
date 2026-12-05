import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../../core/network/api_errors.dart';
import '../../domain/models/donor_session.dart';
import '../../domain/models/password_reset.dart';
import '../../domain/models/terms_document.dart';
import '../services/api_donor_service.dart';
import '../services/demo_auth_service.dart';
import 'session_storage.dart';

typedef AuthenticationResult = ({
  DonorSession? session,
  bool requiresOtp,
  String? otpReason,
  String? tempToken, // Used to verify OTP
});

abstract interface class AuthenticationRepository implements Listenable {
  bool get isApiSession;
  LoginCredentials? get demoCredentials;
  DonorSession? get session;
  Future<void> restoreSession();

  Future<AuthenticationResult> signIn({
    required String email,
    required String password,
  });

  Future<DonorSession> verifyOtp({
    required String code,
    required String tempToken,
  });

  Future<void> acceptTerms();

  /// R1.9: ask for a new password; no sign-in needed. An email address is sent a link and a mobile number a 6-digit
  /// code. The answer is the same whether or not an account matched. Throws [ApiActionException] when the request
  /// itself failed.
  Future<PasswordResetAsked> requestPasswordReset(String contact);

  /// R1.9: the code texted to a mobile number or emailed to an address. Returns the proof to set the password with; throws [ApiActionException]
  /// with the reason (the same answer for every miss).
  Future<String> confirmPasswordResetCode({
    required String contact,
    required String code,
  });

  /// R1.9: sets the new password after a right code. The server trusts this phone and signs the donor in on it, so this
  /// leaves the app signed in. Throws [ApiActionException], by field when the server gives one.
  Future<DonorSession> completePasswordReset({
    required String proof,
    required String password,
    required String confirmation,
  });

  /// R1.15: the official Terms to read before accepting. Throws [AuthenticationException] with the reason.
  Future<TermsDocument> loadTerms();

  /// R2.1: confirm reactivating donor access after signing in as a deactivated donor.
  Future<void> reactivate();

  /// R2.1: leave donor access. Asks for the current password; throws [AuthenticationException] with the reason.
  Future<void> deactivate({required String password});

  /// R2.11: stop using my data. The server blocks the profile and ends the app's sessions; on return the donor is
  /// signed out here too. Throws [AuthenticationException] with the reason (a wrong password, the last administrator).
  Future<void> stopUsingMyData({required String password});

  void signOut();
}

/// Uses demo credentials only for the explicit local demo account; all other
/// sign-ins go to the Laravel API without a fallback.
class ApiAuthenticationRepository extends ChangeNotifier
    implements AuthenticationRepository {
  ApiAuthenticationRepository({
    required this.apiService,
    this._secureStorage = sessionSecureStorage,
    this._demoService = const DemoAuthService(),
  }) {
    apiService.client.onUnauthorized = _handleUnauthorized;
    apiService.client.onSessionGate = _handleSessionGate;
  }

  final ApiDonorService apiService;
  final DemoAuthService _demoService;
  final FlutterSecureStorage _secureStorage;
  DonorSession? _session;
  bool _isApiSession = false;

  static const _deviceIdKey = deviceIdStorageKey;
  static const _tokenKey = accessTokenStorageKey;
  static const _sessionKey = donorSessionStorageKey;

  void _handleUnauthorized() {
    _session = null;
    _isApiSession = false;
    unawaited(_clearPersistedSession());
    notifyListeners();
  }

  bool _isRefreshingSession = false;

  /// The server holds the donor at a gate the app did not know about (R1.15, R2.1): read the session again, and the
  /// gate screen shows. One read at a time, however many calls were refused.
  void _handleSessionGate() {
    if (_isRefreshingSession || !_isApiSession || _session == null) return;
    _isRefreshingSession = true;
    unawaited(
      apiService
          .getCurrentSession()
          .then((session) async {
            _session = session;
            await _persistCurrentSession();
            notifyListeners();
          })
          // A failed read changes nothing; a 401 is handled by onUnauthorized.
          .catchError((Object _) {})
          .whenComplete(() => _isRefreshingSession = false),
    );
  }

  @override
  LoginCredentials? get demoCredentials =>
      _demoService.isEnabled ? DemoAuthService.credentials : null;

  @override
  DonorSession? get session => _session;

  @override
  bool get isApiSession => _isApiSession;

  @override
  Future<void> restoreSession() async {
    final deviceId =
        await _secureStorage.read(key: _deviceIdKey) ?? const Uuid().v4();
    await _secureStorage.write(key: _deviceIdKey, value: deviceId);
    apiService.client.setDeviceId(deviceId);

    final token = await _secureStorage.read(key: _tokenKey);
    final encodedSession = await _secureStorage.read(key: _sessionKey);
    if (token == null || encodedSession == null) {
      await _clearPersistedSession();
      return;
    }

    late final Map<String, dynamic> decoded;
    try {
      decoded = jsonDecode(encodedSession) as Map<String, dynamic>;
    } on FormatException {
      await _clearPersistedSession();
      return;
    }
    try {
      _session = _sessionFromJson(decoded);
    } on FormatException {
      await _clearPersistedSession();
      return;
    } on TypeError {
      await _clearPersistedSession();
      return;
    }
    apiService.client.setToken(token);
    _isApiSession = true;
    try {
      _session = await apiService.getCurrentSession();
      await _secureStorage.write(
        key: _sessionKey,
        value: jsonEncode(_sessionToJson(_session!)),
      );
    } on DioException catch (error) {
      if (error.response?.statusCode == 401) {
        _session = null;
        _isApiSession = false;
        await _clearPersistedSession();
      } else if (error.type != DioExceptionType.connectionError &&
          error.type != DioExceptionType.connectionTimeout &&
          error.type != DioExceptionType.receiveTimeout) {
        rethrow;
      }
    }
    notifyListeners();
  }

  @override
  Future<AuthenticationResult> signIn({
    required String email,
    required String password,
  }) async {
    if (_demoService.isEnabled &&
        email == DemoAuthService.credentials.email &&
        password == DemoAuthService.credentials.password) {
      final account = await _demoService.signIn(
        email: email,
        password: password,
      );
      _session = DonorSession(
        displayName: account.fullName,
        email: account.email,
        donorId: '2a4c064a-7c50-48bc-86ac-09f01cdc87a7',
        bloodType: 'O+',
        nextEligibleDate: DateTime.now(),
        eligibilityStatus: 'eligible',
        totalDonations: 4,
        liveLocationConsented: true,
        termsAccepted: true,
      );
      _isApiSession = false;
      return (
        session: _session,
        requiresOtp: false,
        otpReason: null,
        tempToken: null,
      );
    }

    try {
      final result = await apiService.login(email: email, password: password);
      _session = result.session;
      if (result.token != null && result.session != null) {
        await _persistSession(result.token!, result.session!);
        _isApiSession = true;
        // What follows the session (the push registration, the hourly location job) starts now, not at the next app start.
        notifyListeners();
      }
      return (
        session: result.session,
        requiresOtp: result.requiresOtp,
        otpReason: result.otpReason,
        tempToken: result.tempToken,
      );
    } on DioException catch (error) {
      throw AuthenticationException(_apiErrorMessage(error));
    }
  }

  @override
  Future<DonorSession> verifyOtp({
    required String code,
    required String tempToken,
  }) async {
    try {
      final result = await apiService.verifyOtp(
        code: code,
        tempToken: tempToken,
      );
      _session = result.session;
      _isApiSession = true;
      await _persistSession(result.token, result.session);
      notifyListeners();
      return result.session;
    } on DioException catch (error) {
      throw AuthenticationException(_apiErrorMessage(error));
    }
  }

  @override
  Future<void> acceptTerms() async {
    if (_isApiSession) {
      try {
        await apiService.acceptTerms();
      } on DioException catch (error) {
        throw AuthenticationException(_apiErrorMessage(error));
      }
    }
    if (_session != null) {
      _session = _session!.copyWith(termsAccepted: true);
      if (_isApiSession) {
        await _secureStorage.write(
          key: _sessionKey,
          value: jsonEncode(_sessionToJson(_session!)),
        );
      }
      // A donor is active only past the Terms, so what follows the session starts here for a donor who just accepted them.
      notifyListeners();
    }
  }

  @override
  Future<PasswordResetAsked> requestPasswordReset(String contact) async {
    try {
      return await apiService.requestPasswordReset(contact);
    } on DioException catch (error) {
      throw ApiActionException.from(
        error,
        fallback: 'The request could not be sent. Please try again.',
      );
    }
  }

  @override
  Future<String> confirmPasswordResetCode({
    required String contact,
    required String code,
  }) async {
    try {
      return await apiService.confirmPasswordResetCode(
        contact: contact,
        code: code,
      );
    } on DioException catch (error) {
      throw ApiActionException.from(
        error,
        fallback: 'The code could not be checked. Please try again.',
      );
    }
  }

  @override
  Future<DonorSession> completePasswordReset({
    required String proof,
    required String password,
    required String confirmation,
  }) async {
    try {
      final result = await apiService.completePasswordReset(
        proof: proof,
        password: password,
        confirmation: confirmation,
      );
      _session = result.session;
      _isApiSession = true;
      await _persistSession(result.token, result.session);
      notifyListeners();
      return result.session;
    } on DioException catch (error) {
      throw ApiActionException.from(
        error,
        fallback: 'Your password could not be set. Please try again.',
      );
    }
  }

  @override
  Future<TermsDocument> loadTerms() async {
    try {
      return await apiService.getTerms();
    } on DioException catch (error) {
      throw AuthenticationException(
        _apiErrorMessage(
          error,
          fallback: 'The Terms could not be loaded. Please try again.',
        ),
      );
    }
  }

  @override
  Future<void> reactivate() async {
    if (_session == null) return;
    try {
      if (_isApiSession) {
        _session = await apiService.reactivate();
        await _persistCurrentSession();
      } else {
        _session = _session!.copyWith(isDeactivated: false);
      }
    } on DioException catch (error) {
      await _readSessionAfterConflict(error);
      throw AuthenticationException(
        _apiErrorMessage(
          error,
          fallback: 'Donor access could not be reactivated. Please try again.',
        ),
      );
    }
  }

  /// A 409 means the donor access changed elsewhere (R2.1, OCC) after the app read it. Read it again, so the screen
  /// shows what is true now and the donor's next try carries the current version instead of failing the same way.
  Future<void> _readSessionAfterConflict(DioException error) async {
    if (error.response?.statusCode != 409) return;
    try {
      _session = await apiService.getCurrentSession();
      await _persistCurrentSession();
      notifyListeners();
    } on Object {
      // The original refusal is what the donor is told; a failed read changes nothing.
    }
  }

  @override
  Future<void> deactivate({required String password}) async {
    if (_session == null) return;
    if (!_isApiSession) {
      // The local demo account: a simulation that follows the live flow, changing nothing real.
      if (password.isEmpty) {
        throw const AuthenticationException('Enter your current password.');
      }
      _session = _session!.copyWith(isDeactivated: true);
      return;
    }
    try {
      _session = await apiService.deactivate(
        password: password,
        version: _session!.donorAccessVersion,
      );
      await _persistCurrentSession();
    } on DioException catch (error) {
      await _readSessionAfterConflict(error);
      throw AuthenticationException(
        _apiErrorMessage(
          error,
          fallback: 'Donor access could not be deactivated. Please try again.',
        ),
      );
    }
  }

  @override
  Future<void> stopUsingMyData({required String password}) async {
    if (_session == null) return;
    if (!_isApiSession) {
      // The local demo account: a simulation that follows the live flow, changing nothing real.
      if (password.isEmpty) {
        throw const AuthenticationException('Enter your current password.');
      }
      _session = null;
      return;
    }
    try {
      await apiService.stopUsingMyData(password);
    } on DioException catch (error) {
      throw AuthenticationException(
        _apiErrorMessage(
          error,
          fallback: 'Your data could not be withdrawn. Please try again.',
        ),
      );
    }
    // The server ended every app session with the block, so there is no logout to call.
    _session = null;
    _isApiSession = false;
    await _clearPersistedSession();
  }

  Future<void> _persistCurrentSession() async {
    final session = _session;
    if (session == null) return;
    await _secureStorage.write(
      key: _sessionKey,
      value: jsonEncode(_sessionToJson(session)),
    );
  }

  @override
  void signOut() {
    final logout = _isApiSession ? apiService.logout() : Future<void>.value();
    _session = null;
    _isApiSession = false;
    // Whoever follows the session (the hourly location job, the push registration) has to be told it ended.
    notifyListeners();
    unawaited(logout.whenComplete(_clearPersistedSession));
  }

  Future<void> _persistSession(String token, DonorSession session) async {
    await _secureStorage.write(key: _tokenKey, value: token);
    await _secureStorage.write(
      key: _sessionKey,
      value: jsonEncode(_sessionToJson(session)),
    );
  }

  Future<void> _clearPersistedSession() async {
    await _secureStorage.delete(key: _tokenKey);
    await _secureStorage.delete(key: _sessionKey);
    apiService.client.clearToken();
  }

  Map<String, Object?> _sessionToJson(DonorSession session) => {
    'displayName': session.displayName,
    'email': session.email,
    'donorId': session.donorId,
    'bloodType': session.bloodType,
    'nextEligibleDate': session.nextEligibleDate?.toIso8601String(),
    'totalDonations': session.totalDonations,
    'liveLocationConsented': session.liveLocationConsented,
    'termsAccepted': session.termsAccepted,
    'isDeactivated': session.isDeactivated,
    'donorAccessVersion': session.donorAccessVersion,
    'eligibilityStatus': session.eligibilityStatus,
    'firstDonationOn': session.firstDonationOn?.toIso8601String(),
    'lastDonationOn': session.lastDonationOn?.toIso8601String(),
    'nextDonation': session.nextDonation,
  };

  DonorSession _sessionFromJson(Map<String, dynamic> json) {
    final nextEligibleDate = json['nextEligibleDate'] as String?;
    return DonorSession(
      displayName: json['displayName'] as String,
      email: json['email'] as String,
      donorId: json['donorId'] as String,
      bloodType: json['bloodType'] as String,
      nextEligibleDate: nextEligibleDate == null
          ? null
          : DateTime.parse(nextEligibleDate),
      totalDonations: (json['totalDonations'] as num).toInt(),
      liveLocationConsented: json['liveLocationConsented'] as bool,
      termsAccepted: json['termsAccepted'] as bool,
      isDeactivated: json['isDeactivated'] as bool? ?? false,
      donorAccessVersion: (json['donorAccessVersion'] as num?)?.toInt(),
      eligibilityStatus: json['eligibilityStatus'] as String?,
      firstDonationOn: DateTime.tryParse(
        json['firstDonationOn'] as String? ?? '',
      ),
      lastDonationOn: DateTime.tryParse(
        json['lastDonationOn'] as String? ?? '',
      ),
      nextDonation: json['nextDonation'] as String?,
    );
  }

  String _apiErrorMessage(
    DioException error, {
    String fallback = 'Sign-in could not be completed. Please try again.',
  }) => describeApiError(error, fallback: fallback);
}
