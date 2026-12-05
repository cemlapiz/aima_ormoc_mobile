import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/data/repositories/authentication_repository.dart';
import 'package:aima_ormoc_mobile/data/services/api_donor_service.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_session.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _user() => {
  'id': 17,
  'email': 'donor@example.test',
  'first_name': 'Aima',
  'last_name': 'Donor',
  'display_name': 'Aima Donor',
  'donor_id': 'D-17',
  'blood_type': 'O+',
  'total_donations': 2,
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
};

/// A server that answers sign-in, and answers "stop using my data" as the test chooses, remembering every path called.
class _Server implements HttpClientAdapter {
  _Server(this.withdrawStatus, this.withdrawBody);

  final int withdrawStatus;
  final Map<String, dynamic> withdrawBody;
  final paths = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    paths.add(path);
    var status = 200;
    Map<String, dynamic> body = {'message': 'ok'};
    if (path.endsWith('/auth/login')) {
      body = {
        'access_token': 'session-token',
        'token_type': 'Bearer',
        'user': _user(),
      };
    } else if (path.endsWith('/donor/stop-using-data')) {
      status = withdrawStatus;
      body = withdrawBody;
    }
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<(ApiAuthenticationRepository, ApiClient, _Server)> _signedIn(
  _Server server,
) async {
  FlutterSecureStorage.setMockInitialValues({});
  final client = ApiClient(baseUrl: 'https://example.test/api/v1');
  client.dio.httpClientAdapter = server;
  client.setDeviceId('device-123');
  final repository = ApiAuthenticationRepository(
    apiService: ApiDonorService(client: client),
  );
  await repository.signIn(email: 'donor@example.test', password: 'secret');
  return (repository, client, server);
}

void main() {
  test('once the donor has stopped the use of their data the app holds no session and does not call logout (R2.11)', () async {
    final (repository, client, server) = await _signedIn(
      _Server(200, {'message': 'Your data is no longer in use.'}),
    );
    expect(repository.session, isNotNull);

    await repository.stopUsingMyData(password: 'secret');

    expect(repository.session, isNull);
    expect(client.token, isNull);
    // The server ended every app session with the block; a logout would only come back unauthorised.
    expect(server.paths.any((path) => path.endsWith('/auth/logout')), isFalse);
  });

  test('a wrong password is refused with the reason, and the donor stays signed in (R2.11)', () async {
    final (repository, client, _) = await _signedIn(
      _Server(422, {
        'message': 'The password is incorrect.',
        'errors': {
          'password': ['The password is incorrect.'],
        },
      }),
    );

    await expectLater(
      repository.stopUsingMyData(password: 'wrong'),
      throwsA(
        isA<AuthenticationException>().having(
          (e) => e.message,
          'message',
          'The password is incorrect.',
        ),
      ),
    );
    expect(repository.session, isNotNull);
    expect(client.token, 'session-token');
  });

  test('the last administrator is refused with the server\'s reason and stays signed in (R2.11)', () async {
    final (repository, _, _) = await _signedIn(
      _Server(409, {
        'message': 'You are the last active App Administrator. Another App Administrator must be active before you can stop the use of your data.',
      }),
    );

    await expectLater(
      repository.stopUsingMyData(password: 'secret'),
      throwsA(
        isA<AuthenticationException>().having(
          (e) => e.message,
          'message',
          contains('last active App Administrator'),
        ),
      ),
    );
    expect(repository.session, isNotNull);
  });
}
