import 'package:aima_ormoc_mobile/data/repositories/authentication_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_session.dart';
import 'package:aima_ormoc_mobile/domain/models/password_reset.dart';
import 'package:aima_ormoc_mobile/domain/models/terms_document.dart';
import 'package:aima_ormoc_mobile/ui/features/auth/view_models/login_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Holds a signed-in donor and lets a test choose how deactivating and reactivating answer.
class _FakeAuthenticationRepository extends ChangeNotifier
    implements AuthenticationRepository {
  _FakeAuthenticationRepository(this._session);

  DonorSession? _session;
  AuthenticationException? deactivateFails;
  AuthenticationException? stopUsingDataFails;

  @override
  bool get isApiSession => true;

  @override
  LoginCredentials? get demoCredentials => null;

  @override
  DonorSession? get session => _session;

  @override
  Future<void> restoreSession() async {}

  @override
  Future<AuthenticationResult> signIn({
    required String email,
    required String password,
  }) => throw UnimplementedError();

  @override
  Future<DonorSession> verifyOtp({
    required String code,
    required String tempToken,
  }) => throw UnimplementedError();

  @override
  Future<void> acceptTerms() async {}

  @override
  Future<PasswordResetAsked> requestPasswordReset(String contact) async =>
      const PasswordResetAsked(message: 'sent', usesCode: false);

  @override
  Future<String> confirmPasswordResetCode({
    required String contact,
    required String code,
  }) => throw UnimplementedError();

  @override
  Future<DonorSession> completePasswordReset({
    required String proof,
    required String password,
    required String confirmation,
  }) => throw UnimplementedError();

  @override
  Future<TermsDocument> loadTerms() async =>
      const TermsDocument(version: 'test', blocks: []);

  @override
  Future<void> deactivate({required String password}) async {
    final failure = deactivateFails;
    if (failure != null) throw failure;
    _session = _session!.copyWith(isDeactivated: true);
  }

  @override
  Future<void> stopUsingMyData({required String password}) async {
    final failure = stopUsingDataFails;
    if (failure != null) throw failure;
    _session = null;
  }

  @override
  Future<void> reactivate() async {
    _session = _session!.copyWith(isDeactivated: false);
  }

  @override
  void signOut() => _session = null;
}

void main() {
  const donor = DonorSession(
    displayName: 'Aima Donor',
    email: 'donor@example.test',
    termsAccepted: true,
  );

  group('LoginViewModel donor access', () {
    test('a failed deactivation returns the reason and keeps the donor signed in (R2.1)', () async {
      final repository = _FakeAuthenticationRepository(donor)
        ..deactivateFails = const AuthenticationException(
          'Your donor access changed. Refresh and try again.',
        );
      final viewModel = LoginViewModel(authenticationRepository: repository);

      final reason = await viewModel.deactivate('secret');

      expect(reason, 'Your donor access changed. Refresh and try again.');
      expect(viewModel.state.session, isNotNull);
      expect(viewModel.state.session?.isDeactivated, isFalse);
    });

    test('deactivating holds the donor at the reactivation gate until they reactivate (R2.1)', () async {
      final repository = _FakeAuthenticationRepository(donor);
      final viewModel = LoginViewModel(authenticationRepository: repository);

      expect(await viewModel.deactivate('secret'), isNull);
      expect(viewModel.state.session?.isDeactivated, isTrue);

      expect(await viewModel.reactivate(), isNull);
      expect(viewModel.state.session?.isDeactivated, isFalse);
    });
  });

  group('LoginViewModel stopping the use of my data', () {
    test('a refused attempt (a wrong password, the last administrator) returns the reason and keeps the donor signed in (R2.11)', () async {
      final repository = _FakeAuthenticationRepository(donor)
        ..stopUsingDataFails = const AuthenticationException(
          'The password is incorrect.',
        );
      final viewModel = LoginViewModel(authenticationRepository: repository);

      final reason = await viewModel.stopUsingMyData('wrong');

      expect(reason, 'The password is incorrect.');
      expect(viewModel.state.session, isNotNull);
    });

    test('once it works the donor is signed out and the sign-in screen says why (R2.11)', () async {
      final repository = _FakeAuthenticationRepository(donor);
      final viewModel = LoginViewModel(authenticationRepository: repository);

      expect(await viewModel.stopUsingMyData('secret'), isNull);

      expect(viewModel.state.session, isNull);
      expect(viewModel.state.errorMessage, isNotNull);
    });
  });
}
