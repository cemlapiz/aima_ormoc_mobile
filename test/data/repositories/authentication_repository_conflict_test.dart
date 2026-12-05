import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/data/repositories/authentication_repository.dart';
import 'package:aima_ormoc_mobile/data/services/api_donor_service.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_session.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _user({required String status, required int version}) => {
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
  'active_status': status,
  'donor_access_version': version,
  'eligibility_status': 'waiting',
  'termsconditions_consented': true,
  'require_pw_change': false,
};

/// A server whose donor access was changed on the web after the app signed in: the app holds version 1, the server is at
/// version 2, so the first deactivate is refused with a 409.
class _ServerAheadAdapter implements HttpClientAdapter {
  final deactivateVersions = <Object?>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    int status = 200;
    Map<String, dynamic> body;

    if (path.endsWith('/auth/login')) {
      body = {
        'access_token': 'session-token',
        'token_type': 'Bearer',
        'user': _user(status: 'ACTIVE', version: 1),
      };
    } else if (path.endsWith('/auth/me')) {
      body = {'user': _user(status: 'ACTIVE', version: 2)};
    } else if (path.endsWith('/donor/deactivate')) {
      final sent = options.data;
      final decoded = sent is String ? jsonDecode(sent) : sent;
      deactivateVersions.add((decoded as Map)['version']);
      if (deactivateVersions.length == 1) {
        status = 409;
        body = {'message': 'Your donor access changed. Refresh and try again.'};
      } else {
        body = {'user': _user(status: 'DEACTIVATED', version: 3)};
      }
    } else {
      status = 404;
      body = {'message': 'not found'};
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

void main() {
  test('a deactivation refused because the access changed elsewhere reads the session again, so the next try carries the current version (R2.1, OCC)', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final client = ApiClient(baseUrl: 'https://example.test/api/v1');
    final server = _ServerAheadAdapter();
    client.dio.httpClientAdapter = server;
    client.setDeviceId('device-123');
    final repository = ApiAuthenticationRepository(
      apiService: ApiDonorService(client: client),
    );
    await repository.signIn(email: 'donor@example.test', password: 'secret');
    expect(repository.session?.donorAccessVersion, 1);

    await expectLater(
      repository.deactivate(password: 'secret'),
      throwsA(
        isA<AuthenticationException>().having(
          (e) => e.message,
          'message',
          'Your donor access changed. Refresh and try again.',
        ),
      ),
    );
    expect(repository.session?.donorAccessVersion, 2);

    await repository.deactivate(password: 'secret');

    expect(server.deactivateVersions, [1, 2]);
    expect(repository.session?.isDeactivated, isTrue);
  });
}
