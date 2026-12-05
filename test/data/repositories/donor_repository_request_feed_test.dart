import 'dart:async';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/data/services/api_donor_service.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/domain/models/request_feed.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _RequestService extends ApiDonorService {
  _RequestService() : super(client: ApiClient(baseUrl: 'https://example.test'));

  final reads = <Completer<RequestFeedPage>>[];

  @override
  Future<RequestFeedPage> getBloodRequestFeed({int page = 1}) {
    final read = Completer<RequestFeedPage>();
    reads.add(read);
    return read.future;
  }

  @override
  Future<DonorBloodRequest> getDonorBloodRequest(String reference) async {
    final request = RequestOptions(path: reference);
    throw DioException.badResponse(
      statusCode: 404,
      requestOptions: request,
      response: Response<void>(requestOptions: request, statusCode: 404),
    );
  }
}

void main() {
  test('page one shares only a pending read for the same session', () async {
    const page = RequestFeedPage(requests: [], page: 1, lastPage: 1, total: 0);
    final service = _RequestService();
    final repository = ApiDonorRepository(apiService: service);
    addTearDown(repository.dispose);
    service.client.setToken('first-session');

    final home = repository.loadBloodRequestFeed();
    final requests = repository.loadBloodRequestFeed(page: 1);
    expect(requests, same(home));
    expect(service.reads, hasLength(1));

    await expectLater(
      repository.findBloodRequest('gone'),
      throwsA(isA<DioException>()),
    );
    final afterGone = repository.loadBloodRequestFeed();
    expect(service.reads, hasLength(2));
    service.reads[0].complete(page);
    await home;
    expect(repository.loadBloodRequestFeed(), same(afterGone));

    service.client.setToken('second-session');
    final otherSession = repository.loadBloodRequestFeed();
    expect(service.reads, hasLength(3));
    service.reads[1].complete(page);
    service.reads[2].complete(page);
    await Future.wait([afterGone, otherSession]);

    final refresh = repository.loadBloodRequestFeed();
    expect(service.reads, hasLength(4));
    service.reads[3].complete(page);
    await refresh;
  });
}
