import 'package:flutter/foundation.dart';

import '../../../../data/repositories/authentication_repository.dart';
import '../../../../domain/models/donor_session.dart';
import '../../../../domain/models/terms_document.dart';
import 'forgot_password_view_model.dart';

typedef LoginState = ({
  DonorSession? session,
  bool isSubmitting,
  String? emailError,
  String? passwordError,
  String? errorMessage,
  bool needsOtp,
  String? otpReason,
  String? tempToken,
});

class LoginViewModel extends ChangeNotifier {
  LoginViewModel({required AuthenticationRepository authenticationRepository})
    : _repository = authenticationRepository,
      _state = (
        session: authenticationRepository.session,
        isSubmitting: false,
        emailError: null,
        passwordError: null,
        errorMessage: null,
        needsOtp: false,
        otpReason: null,
        tempToken: null,
      ) {
    _repository.addListener(_onRepositoryChanged);
  }

  final AuthenticationRepository _repository;
  LoginState _state;
  bool _disposed = false;

  LoginState get state => _state;
  LoginCredentials? get demoCredentials => _repository.demoCredentials;

  void _onRepositoryChanged() {
    if (_disposed) return;
    _emit(session: _repository.session);
  }

  Future<void> signIn({required String email, required String password}) async {
    if (_disposed || _state.isSubmitting || _state.session != null) return;

    final normalizedEmail = email.trim().toLowerCase();
    final emailError = normalizedEmail.isEmpty
        ? 'Enter your email address.'
        : !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(normalizedEmail)
        ? 'Enter a valid email address.'
        : null;
    final passwordError = password.isEmpty ? 'Enter your password.' : null;
    if (emailError != null || passwordError != null) {
      _emit(emailError: emailError, passwordError: passwordError);
      return;
    }

    _emit(isSubmitting: true);
    try {
      final result = await _repository.signIn(
        email: normalizedEmail,
        password: password,
      );
      if (_disposed) return;

      if (result.requiresOtp) {
        _emit(
          needsOtp: true,
          otpReason: result.otpReason,
          tempToken: result.tempToken,
        );
      } else {
        _emit(session: result.session);
      }
    } on AuthenticationException catch (error) {
      if (_disposed) return;
      _emit(errorMessage: error.message);
    } catch (_) {
      if (_disposed) return;
      _emit(errorMessage: 'Unable to sign in. Please try again.');
    }
  }

  Future<void> verifyOtp(String code) async {
    if (_disposed || _state.isSubmitting || _state.tempToken == null) return;

    _emit(
      isSubmitting: true,
      needsOtp: true,
      tempToken: _state.tempToken,
      otpReason: _state.otpReason,
    );
    try {
      final session = await _repository.verifyOtp(
        code: code,
        tempToken: _state.tempToken!,
      );
      if (_disposed) return;
      _emit(session: session);
    } on AuthenticationException catch (error) {
      if (_disposed) return;
      _emit(
        errorMessage: error.message,
        needsOtp: true,
        tempToken: _state.tempToken,
        otpReason: _state.otpReason,
      );
    } catch (_) {
      if (_disposed) return;
      _emit(
        errorMessage: 'Invalid OTP code. Please try again.',
        needsOtp: true,
        tempToken: _state.tempToken,
        otpReason: _state.otpReason,
      );
    }
  }

  Future<void> acceptTerms() async {
    if (_disposed || _state.session == null) return;
    try {
      await _repository.acceptTerms();
      if (_disposed) return;
      _emit(session: _repository.session);
    } catch (e) {
      if (_disposed) return;
      _emit(
        errorMessage: 'Failed to accept terms. Please try again.',
        session: _state.session,
      );
    }
  }

  /// R1.9: Forgot password. Its steps (the contact, the texted code, the new password) are driven by the sheet's own
  /// view model, which these hand to the repository.
  ForgotPasswordViewModel forgotPassword() => ForgotPasswordViewModel(
    request: _repository.requestPasswordReset,
    confirmCode: _repository.confirmPasswordResetCode,
    complete:
        ({
          required String proof,
          required String password,
          required String confirmation,
        }) async {
          await _repository.completePasswordReset(
            proof: proof,
            password: password,
            confirmation: confirmation,
          );
        },
  );

  /// R1.15: the official Terms, to read before accepting. Throws the reason it could not be loaded.
  Future<TermsDocument> loadTerms() => _repository.loadTerms();

  /// R2.1: the donor confirms reactivating donor access. Returns why it failed, or null when it worked.
  Future<String?> reactivate() async {
    if (_disposed || _state.session == null) return null;
    try {
      await _repository.reactivate();
      if (_disposed) return null;
      _emit(session: _repository.session);
      return null;
    } on AuthenticationException catch (error) {
      return error.message;
    } catch (_) {
      return 'Donor access could not be reactivated. Please try again.';
    }
  }

  /// R2.1: the donor leaves donor access, confirming with their current password. Returns why it failed, or null
  /// when it worked; the app then holds them at the reactivation confirmation.
  Future<String?> deactivate(String password) async {
    if (_disposed || _state.session == null) return null;
    try {
      await _repository.deactivate(password: password);
      if (_disposed) return null;
      _emit(session: _repository.session);
      return null;
    } on AuthenticationException catch (error) {
      return error.message;
    } catch (_) {
      return 'Donor access could not be deactivated. Please try again.';
    }
  }

  /// R2.11: stop using my data, with the current password. Returns why it failed, or null when it worked; the donor is
  /// then signed out and the sign-in screen says so.
  Future<String?> stopUsingMyData(String password) async {
    if (_disposed || _state.session == null) return null;
    try {
      await _repository.stopUsingMyData(password: password);
      if (_disposed) return null;
      _emit(
        errorMessage:
            'Your data is no longer in use, and you have been signed out.',
      );
      return null;
    } on AuthenticationException catch (error) {
      return error.message;
    } catch (_) {
      return 'Your data could not be withdrawn. Please try again.';
    }
  }

  void cancelOtp() {
    if (_disposed || _state.isSubmitting) return;
    _emit(needsOtp: false, tempToken: null, otpReason: null);
  }

  void clearErrors() {
    if (_disposed || _state.isSubmitting || _state.session != null) return;
    if (_state.emailError != null ||
        _state.passwordError != null ||
        _state.errorMessage != null) {
      _emit(
        needsOtp: _state.needsOtp,
        tempToken: _state.tempToken,
        otpReason: _state.otpReason,
      );
    }
  }

  void signOut() {
    if (_disposed || _state.isSubmitting) return;
    _repository.signOut();
    _emit();
  }

  void _emit({
    DonorSession? session,
    bool isSubmitting = false,
    String? emailError,
    String? passwordError,
    String? errorMessage,
    bool needsOtp = false,
    String? otpReason,
    String? tempToken,
  }) {
    _state = (
      session: session,
      isSubmitting: isSubmitting,
      emailError: emailError,
      passwordError: passwordError,
      errorMessage: errorMessage,
      needsOtp: needsOtp,
      otpReason: otpReason,
      tempToken: tempToken,
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _repository.removeListener(_onRepositoryChanged);
    super.dispose();
  }
}
