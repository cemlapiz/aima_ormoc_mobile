import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/data/services/api_donor_service.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/domain/models/notification_choices.dart';
import 'package:aima_ormoc_mobile/domain/models/terms_document.dart';
import 'package:aima_ormoc_mobile/domain/models/visit_history.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiDonorService generated client integration', () {
    test(
      'login parses the OTP challenge and sends the device identifier',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        final adapter = _JsonResponseAdapter({
          'challenge_required': true,
          'otp_reason': 'Verify this device to continue.',
          'temp_token': 'temporary-token',
        });
        client.dio.httpClientAdapter = adapter;
        client.setDeviceId('device-123');

        final result = await ApiDonorService(client: client)
            .login(email: 'donor@example.test', password: 'secret');

        expect(result.requiresOtp, isTrue);
        expect(result.otpReason, 'Verify this device to continue.');
        expect(result.tempToken, 'temporary-token');
        expect(adapter.lastRequest?.uri.path, '/api/v1/auth/login');
        expect(adapter.lastRequest?.headers['X-Device-Id'], 'device-123');
      },
    );

    test('login parses the authenticated session model', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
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
          'total_donations': 2,
          'first_donation_on': '2025-03-14',
          'last_donation_on': '2026-05-09',
          'next_donation': 'Eligible from Aug 1, 2026',
          'eligible_date': '2026-08-01',
          'live_location_consented': false,
          'active_status': 'active',
          'donor_access_version': 1,
          'eligibility_status': 'waiting',
          'termsconditions_consented': true,
          'require_pw_change': false,
        },
      });
      client.dio.httpClientAdapter = adapter;
      client.setDeviceId('device-123');

      final result = await ApiDonorService(client: client)
          .login(email: 'donor@example.test', password: 'secret');

      expect(result.requiresOtp, isFalse);
      expect(result.token, 'session-token');
      expect(result.session?.displayName, 'Aima Donor');
      expect(result.session?.donorId, 'D-17');
      expect(result.session?.bloodType, 'O+');
      // The donation record the donor panel's Home and Overview show (B121), as dates and the web's own sentence.
      expect(result.session?.firstDonationOn, DateTime(2025, 3, 14));
      expect(result.session?.lastDonationOn, DateTime(2026, 5, 9));
      expect(result.session?.nextDonation, 'Eligible from Aug 1, 2026');
      expect(result.session?.termsAccepted, isTrue);
      expect(client.token, 'session-token');
    });

    test('a donor with no recorded blood type or eligibility date still signs in (R4.3, R6.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'access_token': 'session-token',
        'token_type': 'Bearer',
        'user': {
          'id': 18,
          'email': 'new@example.test',
          'first_name': 'New',
          'last_name': 'Donor',
          'display_name': 'New Donor',
          'donor_id': 'D-18',
          'blood_type': null,
          'total_donations': 0,
          'first_donation_on': null,
          'last_donation_on': null,
          'next_donation': 'Visit a blood bank',
          'eligible_date': null,
          'live_location_consented': false,
          'active_status': 'ACTIVE',
          'donor_access_version': 1,
          'eligibility_status': 'waiting',
          'termsconditions_consented': false,
          'require_pw_change': false,
        },
      });
      client.setDeviceId('device-123');

      final result = await ApiDonorService(client: client)
          .login(email: 'new@example.test', password: 'secret');

      expect(result.session?.bloodType, isEmpty);
      expect(result.session?.nextEligibleDate, isNull);
      expect(result.session?.termsAccepted, isFalse);
    });

    test('the trusted device list marks the device in use so it has no revoke (R1.13)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'data': [
          {
            'id': 'device-123',
            'label': 'This phone',
            'platform': 'ANDROID',
            'is_current_device': true,
            'last_used': '2026-11-05T08:00:00+00:00',
          },
          {
            'id': 'device-456',
            'label': 'Old phone',
            'platform': 'ANDROID',
            'is_current_device': false,
            'last_used': '2026-10-01T08:00:00+00:00',
          },
        ],
      });

      final devices = await ApiDonorService(client: client).getTrustedDevices();

      expect(devices.map((d) => d.isCurrentDevice), [true, false]);
      expect(devices.first.label, 'This phone');
    });

    test('history reads only the first page by default (R4.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _PagedJsonAdapter({
        1: _historyPage(page: 1, lastPage: 3, visits: [_visit('1')]),
      });
      client.dio.httpClientAdapter = adapter;

      final history = await ApiDonorService(client: client).getHistoryPage();

      expect(history.records.map((record) => record.id), ['1']);
      expect(adapter.pagesRequested, [1]);
    });

    test('a history page is asked for with the outcome and year the donor chose, and says whether more follow (R4.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _PagedJsonAdapter({
        2: _historyPage(page: 2, lastPage: 3, visits: [_visit('11')]),
      });
      client.dio.httpClientAdapter = adapter;

      final page = await ApiDonorService(
        client: client,
      ).getHistoryPage(outcome: HistoryOutcome.deferred, year: 2025, page: 2);

      expect(adapter.lastQuery, {
        'outcome': 'deferred',
        'year': '2025',
        'page': '2',
      });
      expect(page.records.single.id, '11');
      expect(page.hasMore, isTrue);
    });

    test('"All" sends no outcome, so the server applies none (R4.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _PagedJsonAdapter({
        1: _historyPage(page: 1, lastPage: 1, visits: [_visit('1')]),
      });
      client.dio.httpClientAdapter = adapter;

      final page = await ApiDonorService(client: client).getHistoryPage();

      expect(adapter.lastQuery.containsKey('outcome'), isFalse);
      expect(adapter.lastQuery.containsKey('year'), isFalse);
      expect(page.hasMore, isFalse);
    });

    test(
      'the years the history can be filtered by arrive newest first (R4.3)',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        client.dio.httpClientAdapter = _JsonResponseAdapter({
          'years': [2026, 2024],
        });

        expect(await ApiDonorService(client: client).getHistoryYears(), [
          2026,
          2024,
        ]);
      },
    );

    test('the visit in progress arrives with the step awaited, what to expect and the steps so far (R4.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'id': '77',
        'facility_name': 'Ormoc District Hospital',
        'started_at': '2026-11-05T09:00:00+00:00',
        'status': 'WAITING_INTERVIEW',
        'status_label': 'Waiting for interview',
        'waiting_for': 'interview',
        'instruction': 'Stay nearby for your call.',
        'source': 'Facility visit',
        'stages': [
          {
            'stage_name': 'Applied',
            'description': 'Applied',
            'occurred_at': '2026-11-05T09:00:00+00:00',
          },
        ],
      });

      final visit = await ApiDonorService(client: client).getCurrentVisit();

      expect(visit?.waitingFor, 'interview');
      expect(visit?.title, "You're checked in: waiting for interview");
      expect(visit?.stages.single.stageName, 'Applied');
    });

    test(
      'no visit in progress (204) is no visit, not an error (R4.3)',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        client.dio.httpClientAdapter = _NoContentAdapter();

        expect(await ApiDonorService(client: client).getCurrentVisit(), isNull);
      },
    );
    test('a finished visit with no recorded blood type loads with the group empty (R4.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _PagedJsonAdapter({
        1: _historyPage(
          page: 1,
          lastPage: 1,
          visits: [_visit('1', bloodGroup: null)],
        ),
      });

      final history = await ApiDonorService(client: client).getHistoryPage();

      expect(history.records.single.bloodGroup, isNull);
      expect(history.records.single.stages.single.stageName, 'Donated');
    });

    test('a deactivated donor signs in marked for the reactivation confirmation (R2.1)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'access_token': 'session-token',
        'token_type': 'Bearer',
        'user': _userJson(activeStatus: 'DEACTIVATED', version: 4),
      });
      client.setDeviceId('device-123');

      final result = await ApiDonorService(client: client)
          .login(email: 'donor@example.test', password: 'secret');

      expect(result.session?.isDeactivated, isTrue);
      expect(result.session?.donorAccessVersion, 4);
    });

    test('deactivating sends the current password and the access version last read (R2.1)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'user': _userJson(activeStatus: 'DEACTIVATED', version: 5),
      });
      client.dio.httpClientAdapter = adapter;

      final session = await ApiDonorService(client: client)
          .deactivate(password: 'secret', version: 4);

      final sent = adapter.lastRequest!.data;
      final body = sent is String ? jsonDecode(sent) : sent;
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/deactivate');
      expect(body['password'], 'secret');
      expect(body['version'], 4);
      expect(session.isDeactivated, isTrue);
      expect(session.donorAccessVersion, 5);
    });

    test('reactivating returns the active donor session (R2.1)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'user': _userJson(activeStatus: 'ACTIVE', version: 6),
      });
      client.dio.httpClientAdapter = adapter;

      final session = await ApiDonorService(client: client).reactivate();

      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/reactivate');
      expect(session.isDeactivated, isFalse);
    });

    test('the official Terms arrive as blocks the app can draw, tables and bold included (R1.15)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'version': 'a1b2c3d4e5f6',
        'blocks': [
          _termsBlock('heading', level: 2, text: '2. Your account'),
          _termsBlock(
            'list_item',
            level: 1,
            ordered: true,
            number: 3,
            text: 'Nested step',
          ),
          {
            ..._termsBlock('table'),
            'rows': [
              {
                'header': true,
                'cells': [
                  {
                    'spans': [_termsSpan('Who')],
                  },
                ],
              },
              {
                'header': false,
                'cells': [
                  {
                    'spans': [_termsSpan('Staff', bold: true)],
                  },
                ],
              },
            ],
          },
          // A kind of block this version of the app has never heard of.
          _termsBlock('callout', text: 'Read this'),
        ],
      });

      final terms = await ApiDonorService(client: client).getTerms();

      expect(terms.version, 'a1b2c3d4e5f6');
      expect(terms.blocks.map((block) => block.type), [
        TermsBlockType.heading,
        TermsBlockType.listItem,
        TermsBlockType.table,
        TermsBlockType.paragraph,
      ]);
      expect(terms.blocks[0].level, 2);
      expect(terms.blocks[1].number, 3);
      final table = terms.blocks[2];
      expect(table.rows[0].header, isTrue);
      expect(table.rows[1].cells.single.single.bold, isTrue);
      // The unknown block still shows its text.
      expect(terms.blocks[3].spans.single.text, 'Read this');
    });

    test('the eligibility details arrive with real dates, the deferral and who recorded it (R4.3, R6.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'status': 'waiting',
        'summary': 'Return for screening from Nov 1, 2026',
        'eligible_date': '2026-11-01',
        'deferral': 'Temporary',
        'deferral_status': 'TEMPORARY',
        'deferred_until': '2026-11-01',
        'deferral_ended': false,
        'deferral_facility': 'Ormoc Blood Bank',
        'days_since_donation': 12,
        'visit': {
          'title': 'You have a donation visit underway',
          'site_name': 'Ormoc Blood Bank',
          'message': 'Continue your visit at Ormoc Blood Bank. Staff will guide you through the next step.',
        },
        'suggestions': {
          'title': 'You can help',
          'requests': 2,
          'drives': 1,
          'message': '2 matching blood requests need donors. 1 blood drive is upcoming or ongoing.',
        },
        'show_donation_locations': false,
        'help': [
          {
            'title': 'Before you visit',
            'text': 'Rest, eat a meal, drink water.',
          },
        ],
      });
      client.dio.httpClientAdapter = adapter;

      final details = await ApiDonorService(client: client).getEligibility();

      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/eligibility');
      expect(details.status, 'waiting');
      expect(details.summary, 'Return for screening from Nov 1, 2026');
      expect(details.eligibleDate, DateTime.parse('2026-11-01'));
      expect(details.deferralStatus, 'TEMPORARY');
      expect(details.deferralFacility, 'Ormoc Blood Bank');
      expect(details.isEligible, isFalse);
      // What the web's Eligibility page says around the state (B122), in its own words.
      expect(details.visit?.siteName, 'Ormoc Blood Bank');
      expect(details.visit?.message, startsWith('Continue your visit at'));
      expect(details.suggestions?.requests, 2);
      expect(details.suggestions?.drives, 1);
      expect(details.showDonationLocations, isFalse);
      expect(details.help.single.title, 'Before you visit');
    });

    test(
      'a donor with nothing to wait for has no dates and no deferral (R6.3)',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        client.dio.httpClientAdapter = _JsonResponseAdapter({
          'status': 'first_donation',
          'summary': 'No completed donation recorded',
          'eligible_date': null,
          'deferral': 'None',
          'deferral_status': null,
          'deferred_until': null,
          'deferral_ended': false,
          'deferral_facility': null,
          'days_since_donation': null,
          'visit': null,
          'suggestions': null,
          'show_donation_locations': true,
          'help': <Map<String, dynamic>>[],
        });

        final details = await ApiDonorService(client: client).getEligibility();

        expect(details.eligibleDate, isNull);
        expect(details.deferralStatus, isNull);
        expect(details.deferralFacility, isNull);
        expect(details.isEligible, isTrue);
        expect(details.visit, isNull);
        expect(details.suggestions, isNull);
        expect(details.showDonationLocations, isTrue);
      },
    );

    test('location sharing says only whether it is on, and a report sends only the position it was given (R2.4, R2.8)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': {'consented': true},
      });
      client.dio.httpClientAdapter = adapter;
      final service = ApiDonorService(client: client);

      expect(await service.getLocationSharing(), isTrue);
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/location-sharing');

      expect(await service.reportLocation(11.004237, 124.61129), isTrue);
      expect(
        adapter.lastRequest?.uri.path,
        '/api/v1/donor/location-sharing/report',
      );
      expect(adapter.lastRequest?.method, 'POST');
      final sent = adapter.lastRequest!.data as Map;
      expect(sent.keys.toSet(), {'latitude', 'longitude'});
      expect(sent['latitude'], 11.004237);
    });

    test('turning sharing on or off returns the choice the server now holds (R2.4)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'live_location_consented': false,
        'message': 'Live location sharing withdrawn.',
      });
      client.dio.httpClientAdapter = adapter;

      final consented = await ApiDonorService(client: client)
          .setLocationSharing(false);

      expect(
        adapter.lastRequest?.uri.path,
        '/api/v1/donor/consent/live-location',
      );
      expect((adapter.lastRequest!.data as Map)['consented'], false);
      expect(consented, isFalse);
    });
    test('changing the password sends the current and the new one, confirmed (R1.8)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'message':
            'Your password was changed. Your other devices were signed out.',
      });
      client.dio.httpClientAdapter = adapter;

      final message = await ApiDonorService(client: client).changePassword(
        currentPassword: 'Old-Passw0rd!x',
        newPassword: 'N3w-Passw0rd!x',
        confirmation: 'N3w-Passw0rd!x',
      );

      final sent = adapter.lastRequest!.data;
      final body = sent is String ? jsonDecode(sent) : sent;
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/password');
      expect(body['current_password'], 'Old-Passw0rd!x');
      expect(body['password'], 'N3w-Passw0rd!x');
      expect(body['password_confirmation'], 'N3w-Passw0rd!x');
      expect(message, contains('other devices'));
    });

    test('asking for a reset sends only the contact the donor typed, trimmed, and reads how it will arrive (R1.9)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'message': 'If an account matches, a link was sent.',
        'method': 'link',
      });
      client.dio.httpClientAdapter = adapter;

      final asked = await ApiDonorService(client: client)
          .requestPasswordReset('  donor@example.test ');

      final sent = adapter.lastRequest!.data;
      final body = sent is String ? jsonDecode(sent) : sent;
      expect(adapter.lastRequest?.uri.path, '/api/v1/auth/password-reset');
      expect(body, {'contact': 'donor@example.test'});
      expect(asked.usesCode, isFalse);
      // No sign-in is needed for this call.
      expect(adapter.lastRequest?.headers['Authorization'], isNull);
    });

    test(
      'a mobile number is texted a code: the app is told to ask for it (R1.9)',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        client.dio.httpClientAdapter = _JsonResponseAdapter({
          'message': 'If an account matches, a 6-digit code was texted.',
          'method': 'code',
        });

        final asked = await ApiDonorService(client: client)
            .requestPasswordReset('0912 345 6789');

        expect(asked.usesCode, isTrue);
        expect(asked.message, contains('6-digit code'));
      },
    );

    test('a right code returns the proof, and the new password signs the donor in on this phone (R1.9, R1.13)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.setDeviceId('device-123');
      final codeAdapter = _JsonResponseAdapter({'proof': 'sealed-proof'});
      client.dio.httpClientAdapter = codeAdapter;
      final service = ApiDonorService(client: client);

      final proof = await service.confirmPasswordResetCode(
        contact: ' +639123456789 ',
        code: '482913',
      );

      var sent = codeAdapter.lastRequest!.data;
      var body = sent is String ? jsonDecode(sent) : sent;
      expect(
        codeAdapter.lastRequest?.uri.path,
        '/api/v1/auth/password-reset/code',
      );
      expect(body, {'contact': '+639123456789', 'code': '482913'});
      expect(proof, 'sealed-proof');

      final signInAdapter = _JsonResponseAdapter({
        'access_token': 'new-session-token',
        'token_type': 'Bearer',
        'user': _userJson(),
      });
      client.dio.httpClientAdapter = signInAdapter;

      final result = await service.completePasswordReset(
        proof: proof,
        password: 'N3w-Passw0rd!x',
        confirmation: 'N3w-Passw0rd!x',
      );

      sent = signInAdapter.lastRequest!.data;
      body = sent is String ? jsonDecode(sent) : sent;
      expect(
        signInAdapter.lastRequest?.uri.path,
        '/api/v1/auth/password-reset/password',
      );
      // The device the donor is on is the one the server trusts.
      expect(body['device_id'], 'device-123');
      expect(body['proof'], 'sealed-proof');
      expect(body['password_confirmation'], 'N3w-Passw0rd!x');
      expect(result.token, 'new-session-token');
      expect(client.token, 'new-session-token');
      expect(result.session.donorId, isNotEmpty);
    });

    test('the contacts arrive with which can be removed, the last verified one not (R1.11)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'data': [
          {
            'id': 2,
            'contact': '+639171234567',
            'kind': 'PHONE_NUMBER',
            'verified': false,
            'notify': true,
            'can_remove': true,
          },
          {
            'id': 1,
            'contact': 'donor@example.test',
            'kind': 'EMAIL',
            'verified': true,
            'notify': true,
            'can_remove': false,
          },
        ],
      });

      final contacts = await ApiDonorService(client: client).getContacts();

      expect(contacts.map((c) => c.contact), [
        '+639171234567',
        'donor@example.test',
      ]);
      expect(contacts.map((c) => c.canRemove), [true, false]);
      expect(contacts.last.isEmail, isTrue);
      expect(contacts.last.verified, isTrue);
    });

    test(
      'removing a contact asks for that contact by its id (R1.11)',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        final adapter = _JsonResponseAdapter({'message': 'Contact removed.'});
        client.dio.httpClientAdapter = adapter;

        await ApiDonorService(client: client).removeContact(7);

        expect(adapter.lastRequest?.method, 'DELETE');
        expect(adapter.lastRequest?.uri.path, '/api/v1/donor/contacts/7');
      },
    );

    test('asking for a code sends the contact and the current password, and reads where it went and when it stops (R1.23)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': {
          'contact': '+639171234567',
          'expires_at': '2026-12-02T09:05:00+00:00',
        },
      });
      client.dio.httpClientAdapter = adapter;

      final sent = await ApiDonorService(client: client)
          .sendContactCode('0917 123 4567', 'secret');

      final data = adapter.lastRequest!.data;
      final body = data is String ? jsonDecode(data) : data;
      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/contacts/code');
      expect(body, {'contact': '0917 123 4567', 'password': 'secret'});
      expect(sent.contact, '+639171234567');
      expect(sent.expiresAt.toUtc(), DateTime.utc(2026, 12, 2, 9, 5));
    });

    test('entering the code sends only the code, and reads the contact it added as verified (R1.23)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': {
          'id': 9,
          'contact': 'new@example.test',
          'kind': 'EMAIL',
          'verified': true,
          'notify': true,
          'can_remove': true,
        },
      });
      client.dio.httpClientAdapter = adapter;

      final added = await ApiDonorService(client: client).addContact('482913');

      final data = adapter.lastRequest!.data;
      final body = data is String ? jsonDecode(data) : data;
      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/contacts');
      expect(body, {'code': '482913'});
      expect(added.id, 9);
      expect(added.verified, isTrue);
      expect(added.canRemove, isTrue);
    });

    test('the notification choices arrive with the groups and the break, and no list of lengths (R6.4, B140)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter(
        _choicesJson(breakUntil: '2026-12-01T00:00:00+00:00'),
      );

      final choices = await ApiDonorService(client: client)
          .getNotificationChoices();

      expect(choices.groups.map((g) => g.key), [
        'ELIGIBILITY',
        'BLOOD_REQUESTS',
        'DRIVE_ANNOUNCEMENTS',
        'DRIVE_CHANGES',
      ]);
      expect(choices.groups.first.enabled, isFalse);
      expect(choices.isOnBreak, isTrue);
    });

    test('saving the choices sends the state of every group, so the server sees the whole setting (R6.4)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter(_choicesJson());
      client.dio.httpClientAdapter = adapter;

      await ApiDonorService(client: client).saveNotificationChoices({
        'ELIGIBILITY': false,
        'BLOOD_REQUESTS': true,
        'DRIVE_ANNOUNCEMENTS': true,
        'DRIVE_CHANGES': false,
      });

      final sent = adapter.lastRequest!.data;
      final body = sent is String ? jsonDecode(sent) : sent;
      expect(adapter.lastRequest?.method, 'PUT');
      expect(
        adapter.lastRequest?.uri.path,
        '/api/v1/donor/notification-choices',
      );
      expect(body['groups'], {
        'ELIGIBILITY': false,
        'BLOOD_REQUESTS': true,
        'DRIVE_ANNOUNCEMENTS': true,
        'DRIVE_CHANGES': false,
      });
    });

    test('starting a break sends the number and the unit the donor chose; ending it deletes it (R6.4, B140)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter(_choicesJson());
      client.dio.httpClientAdapter = adapter;
      final service = ApiDonorService(client: client);

      for (final (amount, unit, expectedUnit) in [
        (6, BreakUnit.months, 'months'),
        (2, BreakUnit.weeks, 'weeks'),
        (10, BreakUnit.days, 'days'),
      ]) {
        await service.startNotificationBreak(amount, unit);
        final sent = adapter.lastRequest!.data;
        final body = sent is String ? jsonDecode(sent) : sent;
        expect(body, {'amount': amount, 'unit': expectedUnit});
        expect(
          adapter.lastRequest?.uri.path,
          '/api/v1/donor/notification-break',
        );
      }

      await service.endNotificationBreak();
      expect(adapter.lastRequest?.method, 'DELETE');
    });

    test('switching a contact\'s delivery sends the switch for that contact only (R6.1-EX3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': {
          'id': 5,
          'contact': 'donor@example.test',
          'kind': 'EMAIL',
          'verified': true,
          'notify': false,
          'can_remove': false,
        },
      });
      client.dio.httpClientAdapter = adapter;

      final contact = await ApiDonorService(client: client)
          .setContactNotify(5, false);

      final sent = adapter.lastRequest!.data;
      expect(adapter.lastRequest?.method, 'PATCH');
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/contacts/5');
      expect((sent is String ? jsonDecode(sent) : sent), {'notify': false});
      expect(contact.notify, isFalse);
    });

    test('the help arrives as the questions, the requirements and the steps, with its notice and topics (R6.3)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'notice': 'General information.',
        'categories': ['Eligibility'],
        'faqs': [
          {
            'id': 'faq-1',
            'category': 'Eligibility',
            'question': 'Who can donate?',
            'answer': 'Staff decide at screening.',
          },
        ],
        'requirements': [
          {'title': 'Donation Interval', 'description': '12 weeks (84 days).'},
        ],
        'steps': [
          {
            'step': '01',
            'phase': 'Before you arrive',
            'title': 'Prepare',
            'description': 'Sleep well.',
          },
        ],
      });

      final help = await ApiDonorService(client: client).getHelp();

      expect(help.notice, 'General information.');
      expect(help.categories, ['Eligibility']);
      expect(help.faqs.single.question, 'Who can donate?');
      expect(help.requirements.single.title, 'Donation Interval');
      expect(help.steps.single.phase, 'Before you arrive');
    });

    test('a request found by its reference arrives with its status in words and whether the facility takes donations (R7.4, R3.1)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'data': {
          'reference': 'REQ-1',
          'status': 'PENDING',
          'status_label': 'Pending',
          'facility_name': 'Ormoc Blood Station',
          'blood_group': 'O+',
          'donations_needed': 2,
          'donations_ongoing': 1,
          'units_ready_on_site': 0,
          'accepts_donations': false,
          'is_emergency': true,
          'published_at': '2026-11-05T09:00:00+00:00',
        },
      });

      final request = await ApiDonorService(client: client)
          .getBloodRequest('REQ-1');

      expect(request.status, 'PENDING');
      expect(request.statusLabel, 'Pending');
      expect(request.acceptsDonations, isFalse);
      expect(request.donationsNeeded, 2);
      expect(request.bloodGroup.label, 'O+');
    });

    test('marking a notice unread asks for that notice only (R6.1)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({'id': '9', 'is_read': false});
      client.dio.httpClientAdapter = adapter;

      await ApiDonorService(client: client).markNotificationAsUnread('9');

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.uri.path, '/api/v1/notifications/9/unread');
    });

    test('registering the phone\'s push token sends that token for this device only (R6.1, B176)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'message': 'Push notifications are on for this device.',
      });
      client.dio.httpClientAdapter = adapter;
      client.setDeviceId('device-123');

      await ApiDonorService(client: client).registerPushToken('phone-token');

      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/push-token');
      expect(adapter.lastRequest?.headers['X-Device-Id'], 'device-123');
      expect(adapter.lastRequest?.data, {'token': 'phone-token'});
    });

    test('the facilities arrive as the public pages show them: kind, hours, contacts and the shortage in their words (R5.4, R3.1, R3.7)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _JsonResponseAdapter({
        'data': [
          {
            'slug': 'ormoc-station',
            'name': 'Ormoc Station',
            'logo_url': 'https://example.test/storage/bsf/logos/station.png',
            'initials': 'OS',
            'kind': 'Blood station',
            'accepts_donations': false,
            'address': 'Brgy. Ipil, Ormoc City',
            'maps_query': '11.005900,124.607500',
            'hours_today': '8:00 AM \u2013 4:00 PM',
            'work_days_and_hrs': [
              {
                'day': 'Monday',
                'is_24h': false,
                'open': '08:00',
                'close': '16:00',
              },
              {'day': 'Tuesday', 'is_24h': true, 'open': null, 'close': null},
            ],
            'donation_days_and_hrs': <Map<String, dynamic>>[],
            'contacts': [
              {'kind': 'EMAIL', 'value': 'desk@station.test'},
              {'kind': 'PHONE_NUMBER', 'value': '0917 000 0001'},
            ],
            'scarcity': [
              {
                'label': 'O + \u2014 Whole blood',
                'text': 'Critical low supply \u2014 1 units left',
                'critical': true,
                'alert': true,
              },
              {
                'label': 'A + \u2014 Whole blood',
                'text': 'Donation needed',
                'critical': false,
                'alert': true,
              },
              {
                'label': 'B + \u2014 Whole blood',
                'text': '7 units available',
                'critical': false,
                'alert': false,
              },
            ],
            'scarcity_groups': [
              {
                'blood_type': 'O+',
                'critical': true,
                'components': [
                  {
                    'component': 'Whole blood',
                    'units': 1,
                    'text': 'Critical low supply \u2014 1 unit left',
                    'critical': true,
                    'alert': true,
                  },
                  {
                    'component': 'Plasma',
                    'units': 7,
                    'text': '7 units available',
                    'critical': false,
                    'alert': false,
                  },
                ],
              },
              {
                'blood_type': 'B+',
                'critical': false,
                'components': [
                  {
                    'component': 'Whole blood',
                    'units': 7,
                    'text': '7 units available',
                    'critical': false,
                    'alert': false,
                  },
                ],
              },
            ],
          },
        ],
      });

      final facility = (await ApiDonorService(
        client: client,
      ).getFacilities()).single;

      expect(facility.acceptsDonations, isFalse);
      expect(
        facility.logoUrl,
        'https://example.test/storage/bsf/logos/station.png',
      );
      expect(facility.initials, 'OS');
      expect(facility.kindLabel, 'Blood station');
      expect(facility.operatingHours, '8:00 AM \u2013 4:00 PM');
      expect(facility.workHours.map((h) => h.text), [
        '8:00 AM \u2013 4:00 PM',
        '24 hours',
      ]);
      expect(facility.contactNumber, '0917 000 0001');
      expect(facility.scarcities.map((s) => s.urgency), [
        ScarcityUrgency.critical,
        ScarcityUrgency.low,
        ScarcityUrgency.adequate,
      ]);
      // B188: the supply a card to a blood group, as the server groups it: units are numbers, critical comes first.
      final groups = facility.scarcityGroups;
      expect(groups.map((g) => g.bloodGroup), ['O+', 'B+']);
      expect(groups.map((g) => g.urgency), [
        ScarcityUrgency.critical,
        ScarcityUrgency.adequate,
      ]);
      expect(groups.first.lines.map((l) => (l.component, l.units, l.isCritical)), [
        ('Whole blood', 1, true),
        ('Plasma', 7, false),
      ]);
    });

    test('a request the donor opens arrives with their situation, where to give nearest first, and the share link (R7.4, R3.4, R5.5)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': {
          'reference': 'REQ-1',
          'status': 'PENDING',
          'status_label': 'Pending',
          'facility_name': 'Requester Bank',
          'blood_group': 'A+',
          'donations_needed': 2,
          'donations_ongoing': 0,
          'units_ready_on_site': 1,
          'accepts_donations': true,
          'is_emergency': false,
          'donor_match': 'compatible',
          'published_at': '2026-11-05T09:00:00+00:00',
          'share_url': 'https://www.facebook.com/sharer/sharer.php?u=x',
          'guidance': {
            'state': 'profile',
            'message': 'Waiting. Return for screening from Dec 1, 2026.',
          },
          'donation_locations': [
            {
              'slug': 'requester',
              'name': 'Requester Bank',
              'address': 'Brgy. Ipil',
              'maps_query': '11.005900,124.607500',
              'distance_km': 2.5,
              'is_requesting_facility': true,
              'hours_today': '8:00 AM \u2013 4:00 PM',
              'donation_days_and_hrs': [
                {
                  'day': 'Monday',
                  'is_24h': false,
                  'open': '08:00',
                  'close': '16:00',
                },
              ],
              'contacts': [
                {'kind': 'PHONE_NUMBER', 'value': '0917 000 0001'},
              ],
            },
          ],
        },
      });
      client.dio.httpClientAdapter = adapter;

      final request = await ApiDonorService(client: client)
          .getDonorBloodRequest('REQ-1');

      expect(
        adapter.lastRequest?.uri.path,
        '/api/v1/donor/blood-requests/REQ-1',
      );
      expect(request.guidanceState, 'profile');
      expect(request.shareUrl, startsWith('https://www.facebook.com/'));
      expect(request.locations.single.isRequestingFacility, isTrue);
      expect(request.locations.single.distanceKm, 2.5);
      expect(
        request.locations.single.donationHours.single.text,
        '8:00 AM \u2013 4:00 PM',
      );
    });

    test('a request the donor\'s blood cannot serve is read from the public page instead, as a donor could open it (R7.4)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      client.dio.httpClientAdapter = _PathAdapter({
        '/api/v1/donor/blood-requests/REQ-9': (
          404,
          {'message': 'Blood request not found.'},
        ),
        '/api/v1/blood-requests/REQ-9': (
          200,
          {
            'data': {
              'reference': 'REQ-9',
              'status': 'PENDING',
              'status_label': 'Pending',
              'facility_name': 'Some Bank',
              'blood_group': 'B-',
              'donations_needed': 1,
              'donations_ongoing': 0,
              'units_ready_on_site': 0,
              'accepts_donations': true,
              'is_emergency': false,
              'published_at': '2026-11-05T09:00:00+00:00',
            },
          },
        ),
      });

      final request = await ApiDonorService(client: client)
          .getDonorBloodRequest('REQ-9');

      expect(request.reference, 'REQ-9');
      expect(request.guidanceState, 'none');
      expect(request.locations, isEmpty);
    });

    test('the donor\'s request feed parses the page, the badge and the total (R7.4, B89)', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': [
          {
            'reference': 'REQ-1',
            'status': 'PENDING',
            'status_label': 'Pending',
            'facility_name': 'Requester Bank',
            'facility_logo_url': null,
            'facility_initials': null,
            'blood_group': 'A+',
            'donations_needed': 2,
            'donations_ongoing': 1,
            'units_ready_on_site': 0,
            'accepts_donations': null,
            'is_emergency': true,
          },
          {
            'reference': 'REQ-2',
            'status': 'PENDING',
            'status_label': 'Pending',
            'facility_name': 'Other Bank',
            'facility_logo_url': 'https://example.test/storage/bsf/logos/other.png',
            'facility_initials': 'OB',
            'blood_group': 'O-',
            'donations_needed': 1,
            'donations_ongoing': 0,
            'units_ready_on_site': 0,
            'accepts_donations': true,
            'is_emergency': false,
          },
        ],
        'links': {'first': null, 'last': null, 'prev': null, 'next': null},
        'meta': {
          'current_page': 2,
          'from': 11,
          'last_page': 3,
          'links': <Map<String, dynamic>>[],
          'path': 'https://example.test/api/v1/donor/blood-requests',
          'per_page': 10,
          'to': 12,
          'total': 22,
        },
      });
      client.dio.httpClientAdapter = adapter;

      final feed = await ApiDonorService(client: client)
          .getBloodRequestFeed(page: 2);

      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/blood-requests');
      expect(adapter.lastRequest?.uri.queryParameters['page'], '2');
      expect(feed.requests.map((r) => r.reference), ['REQ-1', 'REQ-2']);
      // B99: the requesting facility's mark comes with its name, and a withheld facility has neither.
      expect(feed.requests[0].facilityLogoUrl, isNull);
      expect(feed.requests[0].facilityInitials, '');
      expect(
        feed.requests[1].facilityLogoUrl,
        'https://example.test/storage/bsf/logos/other.png',
      );
      expect(feed.requests[1].facilityInitials, 'OB');
      expect(feed.requests.first.isEmergency, isTrue);
      expect(feed.page, 2);
      expect(feed.hasMore, isTrue);
      expect(feed.total, 22);
    });

    test('all requests are read from the separate endpoint and parsed as a page', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api/v1');
      final adapter = _JsonResponseAdapter({
        'data': [
          {
            'reference': 'REQ-9',
            'status': 'DONE',
            'status_label': 'Done',
            'facility_name': 'Other Bank',
            'blood_group': 'B-',
            'donations_needed': 0,
            'donations_ongoing': 0,
            'units_ready_on_site': 1,
            'accepts_donations': true,
            'is_emergency': false,
          },
        ],
        'links': {'first': null, 'last': null, 'prev': null, 'next': null},
        'meta': {
          'current_page': 2,
          'from': 11,
          'last_page': 3,
          'links': <Map<String, dynamic>>[],
          'path': 'https://example.test/api/v1/donor/blood-requests/all',
          'per_page': 10,
          'to': 11,
          'total': 21,
        },
      });
      client.dio.httpClientAdapter = adapter;

      final feed = await ApiDonorService(client: client)
          .getAllBloodRequests(page: 2);

      expect(adapter.lastRequest?.uri.path, '/api/v1/donor/blood-requests/all');
      expect(adapter.lastRequest?.uri.queryParameters['page'], '2');
      expect(feed.requests.single.reference, 'REQ-9');
      expect(feed.requests.single.status, 'DONE');
      expect(feed.total, 21);
    });

    test(
      'notification timestamps and fields deserialize from the contract',
      () async {
        final client = ApiClient(baseUrl: 'https://example.test/api/v1');
        client.dio.httpClientAdapter = _JsonResponseAdapter({
          'data': [
            {
              'id': 'notification-1',
              'title': 'Drive reminder',
              'body': 'A drive is coming up.',
              'category': 'drive',
              'is_read': false,
              'target_reference': 'DRIVE-1',
              'created_at': '2026-05-01T10:30:00Z',
            },
          ],
        });

        final notifications = await ApiDonorService(client: client)
            .getNotifications();

        expect(notifications, hasLength(1));
        expect(notifications.single.title, 'Drive reminder');
        expect(notifications.single.targetReference, 'DRIVE-1');
        expect(
          notifications.single.createdAt.toUtc(),
          DateTime.utc(2026, 5, 1, 10, 30),
        );
      },
    );
  });
}

class _JsonResponseAdapter implements HttpClientAdapter {
  _JsonResponseAdapter(this.response);

  final Map<String, dynamic> response;
  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromString(
      jsonEncode(response),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _userJson({
  String activeStatus = 'ACTIVE',
  int version = 1,
}) => {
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
  'active_status': activeStatus,
  'donor_access_version': version,
  'eligibility_status': 'waiting',
  'termsconditions_consented': true,
  'require_pw_change': false,
};

Map<String, dynamic> _termsSpan(String text, {bool bold = false}) => {
  'text': text,
  'bold': bold,
  'italic': false,
  'href': null,
};

Map<String, dynamic> _termsBlock(
  String type, {
  int level = 0,
  bool ordered = false,
  int? number,
  String? text,
}) => {
  'type': type,
  'level': level,
  'ordered': ordered,
  'number': number,
  'spans': [if (text != null) _termsSpan(text)],
  'rows': <Map<String, dynamic>>[],
};

Map<String, dynamic> _visit(String id, {String? bloodGroup = 'O+'}) => {
  'id': id,
  'facility_name': 'Ormoc Blood Bank',
  'donation_date': '2026-10-01T10:15:00+00:00',
  'started_at': '2026-10-01T09:00:00+00:00',
  'ended_at': '2026-10-01T10:15:00+00:00',
  'status': 'DONATED',
  'status_label': 'Donated',
  'outcome': 'donated',
  'source': 'Facility visit',
  'blood_group': bloodGroup,
  'stages': [
    {
      'stage_name': 'Donated',
      'description': 'Donated',
      'occurred_at': '2026-10-01T10:15:00+00:00',
    },
  ],
};

Map<String, dynamic> _historyPage({
  required int page,
  required int lastPage,
  required List<Map<String, dynamic>> visits,
}) => {
  'data': visits,
  'links': {'first': null, 'last': null, 'prev': null, 'next': null},
  'meta': {
    'current_page': page,
    'from': 1,
    'last_page': lastPage,
    'links': <Map<String, dynamic>>[],
    'path': 'https://example.test/api/v1/donor/history',
    'per_page': 10,
    'to': 1,
    'total': lastPage,
  },
};

/// Answers each history page with its own body, and remembers which were asked for.
class _PagedJsonAdapter implements HttpClientAdapter {
  _PagedJsonAdapter(this.pages);

  final Map<int, Map<String, dynamic>> pages;
  final List<int> pagesRequested = [];
  Map<String, String> lastQuery = {};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final page = int.parse(options.uri.queryParameters['page'] ?? '1');
    pagesRequested.add(page);
    lastQuery = options.uri.queryParameters;
    return ResponseBody.fromString(
      jsonEncode(pages[page]),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Answers every call with 204 No Content.
class _NoContentAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString('', 204);

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _choicesJson({String? breakUntil}) => {
  'groups': [
    for (final entry in {
      'ELIGIBILITY': false,
      'BLOOD_REQUESTS': true,
      'DRIVE_ANNOUNCEMENTS': true,
      'DRIVE_CHANGES': true,
    }.entries)
      {
        'key': entry.key,
        'label': entry.key,
        'description': 'About ${entry.key}',
        'enabled': entry.value,
      },
  ],
  'break_until': breakUntil,
};

/// Answers each path with its own status and body.
class _PathAdapter implements HttpClientAdapter {
  _PathAdapter(this.routes);

  final Map<String, (int, Map<String, dynamic>)> routes;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final route = routes[options.uri.path] ?? (404, {'message': 'not found'});
    return ResponseBody.fromString(
      jsonEncode(route.$2),
      route.$1,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
