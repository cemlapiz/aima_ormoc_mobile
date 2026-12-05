import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/data/services/api_donor_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _drive({
  bool willing = false,
  bool canVote = true,
  String? logo,
  String? banner,
}) => {
  'id': 7,
  'venue_name': 'Ormoc City Hall',
  'complete_address': 'Rizal St, Ormoc City',
  'maps_query': '11.0059,124.6075',
  'starts_at': '2026-12-01T08:00:00+08:00',
  'ends_at': '2026-12-01T16:00:00+08:00',
  'posted_at': '2026-11-01T08:00:00+08:00',
  'host_name': 'City Health',
  'host_logo_url': logo,
  'host_initials': 'CH',
  'banner_url': banner,
  'partners': <String>[],
  'organization_partners': <String>[],
  'phase': 'Upcoming',
  'willing': willing,
  'can_vote': canVote,
  'vote_blocked_reason': willing ? 'You are on the list for this drive.' : null,
};

/// Lists one drive the donor has not answered, and answers the willingness call only when the test lets it, so a second
/// tap can arrive while the first is still on its way. [refuse] makes the call a 422 with the web's sentence.
class _DriveAdapter implements HttpClientAdapter {
  final release = Completer<void>();
  int willingnessCalls = 0;
  bool refuse = false;
  Object? lastBody;

  ResponseBody _json(Object body, [int status = 200]) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    if (path.endsWith('/blood-drives')) {
      return _json({
        'data': [
          _drive(
            logo: 'https://example.test/host-logo.png',
            banner: 'https://example.test/cover.webp',
          ),
        ],
      });
    }
    if (path.endsWith('/willingness')) {
      willingnessCalls++;
      lastBody = options.data;
      await release.future;
      if (refuse) {
        return _json({
          'message': 'You are not eligible to donate on this drive\'s date.',
          'errors': {
            'blood_drive_id': [
              'You are not eligible to donate on this drive\'s date.',
            ],
          },
        }, 422);
      }
      return _json({'data': _drive(willing: true, canVote: false)});
    }
    return _json({'message': 'not found'}, 404);
  }

  @override
  void close({bool force = false}) {}
}

Future<(ApiDonorRepository, _DriveAdapter)> _repository() async {
  final client = ApiClient(baseUrl: 'https://example.test/api/v1');
  final server = _DriveAdapter();
  client.dio.httpClientAdapter = server;
  final repository = ApiDonorRepository(
    apiService: ApiDonorService(client: client),
  );
  await repository.refresh();
  return (repository, server);
}

void main() {
  test('the drives arrive with the donor\'s own willingness and whether they can vote (R5.3)', () async {
    final (repository, _) = await _repository();

    final drive = repository.getBloodDrives().single;

    expect(drive.venue, 'Ormoc City Hall');
    expect(drive.isWilling, isFalse);
    expect(drive.canVote, isTrue);
  });

  test('two quick taps on a drive send one call, and the answer replaces the drive: on the list, and no longer votable (R5.3-EX14)', () async {
    final (repository, server) = await _repository();

    final first = repository.setDriveWillingness('7', willing: true);
    final second = repository.setDriveWillingness('7', willing: true);
    server.release.complete();

    expect(await first, isTrue);
    expect(await second, isTrue);
    expect(server.willingnessCalls, 1);
    final drive = repository.getBloodDrives().single;
    expect(drive.isWilling, isTrue);
    expect(drive.canVote, isFalse);
    expect(drive.voteBlockedReason, 'You are on the list for this drive.');
  });

  test(
    'joining keeps the host logo even when the answer omits it (R5.3-EX14)',
    () async {
      final (repository, server) = await _repository();
      server.release.complete();

      await repository.setDriveWillingness('7', willing: true);

      final drive = repository.getBloodDrives().single;
      expect(drive.organizerLogoUrl, 'https://example.test/host-logo.png');
      expect(drive.organizerInitials, 'CH');
      expect(drive.isWilling, isTrue);
      expect(drive.voteBlockedReason, 'You are on the list for this drive.');
    },
  );

  test('a drive carries its cover photo from the API, and joining keeps it when the answer has none (R5.3, B187)', () async {
    final (repository, server) = await _repository();
    expect(
      repository.getBloodDrives().single.bannerUrl,
      'https://example.test/cover.webp',
    );
    server.release.complete();

    await repository.setDriveWillingness('7', willing: true);

    final drive = repository.getBloodDrives().single;
    expect(drive.bannerUrl, 'https://example.test/cover.webp');
    expect(drive.hasCover, isTrue);
  });

  test('the call says the state wanted, not "toggle", so repeating it cannot undo it (R5.3-EX14)', () async {
    final (repository, server) = await _repository();
    server.release.complete();

    await repository.setDriveWillingness('7', willing: true);

    final sent = server.lastBody;
    expect((sent is String ? jsonDecode(sent) : sent)['willing'], isTrue);
  });

  test('a refusal reaches the donor in the web\'s words and leaves the drive as it was (R5.3-EX14)', () async {
    final (repository, server) = await _repository();
    server
      ..refuse = true
      ..release.complete();

    await expectLater(
      repository.setDriveWillingness('7', willing: true),
      throwsA(
        isA<ApiActionException>().having(
          (e) => e.message,
          'message',
          'You are not eligible to donate on this drive\'s date.',
        ),
      ),
    );
    expect(repository.getBloodDrives().single.isWilling, isFalse);
  });
}
