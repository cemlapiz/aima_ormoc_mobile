import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/data/repositories/authentication_repository.dart';
import 'package:aima_ormoc_mobile/data/services/api_donor_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _Server implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body =
        (options.uri.path.endsWith('/auth/login') ||
            options.uri.path.endsWith('/auth/verify') ||
            options.uri.path.endsWith('/terms/accept'))
        ? {
            'access_token': 'session-token',
            'token_type': 'Bearer',
            'user': {
              'id': 17,
              'email': 'donor@example.test',
              'first_name': 'Aima',
              'last_name': 'Donor',
              'display_name': 'Aima Donor',
              'donor_id': 'D-17',
              'blood_type': 'O+',
              'total_donations': 0,
              'first_donation_on': null,
              'last_donation_on': null,
              'next_donation': 'Visit a blood bank',
              'eligible_date': '2026-08-01',
              'live_location_consented': false,
              'active_status': 'ACTIVE',
              'donor_access_version': 1,
              'eligibility_status': 'waiting',
              'termsconditions_consented': true,
              'require_pw_change': false,
            },
          }
        : {'message': 'ok'};
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('signing out tells whatever follows the session, so the hourly location job and the push registration stop (R6.1, R2.8)', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final client = ApiClient(baseUrl: 'https://example.test/api/v1');
    client.dio.httpClientAdapter = _Server();
    client.setDeviceId('device-123');
    final repository = ApiAuthenticationRepository(
      apiService: ApiDonorService(client: client),
    );
    await repository.signIn(email: 'donor@example.test', password: 'secret');
    var told = 0;
    repository.addListener(() => told++);

    repository.signOut();

    expect(repository.session, isNull);
    expect(repository.isApiSession, isFalse);
    expect(told, 1);
  });

  Future<ApiAuthenticationRepository> repositoryWithAServer() async {
    FlutterSecureStorage.setMockInitialValues({});
    final client = ApiClient(baseUrl: 'https://example.test/api/v1');
    client.dio.httpClientAdapter = _Server();
    client.setDeviceId('device-123');
    return ApiAuthenticationRepository(
      apiService: ApiDonorService(client: client),
    );
  }

  test('signing in tells whatever follows the session, so the push registration and the hourly location job start without an app restart (R6.1, R2.8)', () async {
    final repository = await repositoryWithAServer();
    var told = 0;
    repository.addListener(() => told++);

    await repository.signIn(email: 'donor@example.test', password: 'secret');

    expect(repository.isApiSession, isTrue);
    expect(told, 1);
  });

  test('confirming the sign-in code tells whatever follows the session (R6.1, R2.8)', () async {
    final repository = await repositoryWithAServer();
    var told = 0;
    repository.addListener(() => told++);

    await repository.verifyOtp(code: '123456', tempToken: 'temporary');

    expect(repository.isApiSession, isTrue);
    expect(told, 1);
  });

  test('accepting the Terms tells whatever follows the session, since the donor is active only past them (R6.1, R1.15)', () async {
    final repository = await repositoryWithAServer();
    await repository.signIn(email: 'donor@example.test', password: 'secret');
    var told = 0;
    repository.addListener(() => told++);

    await repository.acceptTerms();

    expect(repository.session?.termsAccepted, isTrue);
    expect(told, 1);
  });
}
