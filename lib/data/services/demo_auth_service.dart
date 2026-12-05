import 'package:flutter/foundation.dart';

const _demoAuthEnabled =
    kDebugMode && bool.fromEnvironment('AIMA_ENABLE_DEMO_AUTH');

/// Local fixtures only. Replace through the repository when generated login
/// endpoints become available; never sends requests or issues tokens.
class DemoAuthService {
  const DemoAuthService();

  static const credentials = (
    email: 'donor.demo@aima.test',
    password: 'AimaDemo!2026',
  );

  bool get isEnabled => _demoAuthEnabled;

  Future<({String fullName, String email})> signIn({
    required String email,
    required String password,
  }) async {
    if (!isEnabled) throw const DemoUnavailableException();
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (email != credentials.email || password != credentials.password) {
      throw const DemoCredentialsException();
    }
    return (fullName: 'Alex Donor', email: credentials.email);
  }
}

final class DemoCredentialsException implements Exception {
  const DemoCredentialsException();
}

final class DemoUnavailableException implements Exception {
  const DemoUnavailableException();
}
