import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/domain/models/request_feed.dart';
import 'package:aima_ormoc_mobile/ui/features/requests/view_models/requests_feed_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

RequestSummary _request(String reference) => RequestSummary(
  reference: reference,
  facilityName: 'Bank',
  bloodGroup: BloodGroup.oPositive,
  donationsNeeded: 1,
  donationsOngoing: 0,
  unitsReadyOnSite: 0,
  status: 'PENDING',
  isEmergency: false,
);

RequestFeedPage _page(List<String> references, {int page = 1, int last = 2}) =>
    RequestFeedPage(
      requests: references.map(_request).toList(),
      page: page,
      lastPage: last,
      total: 4,
    );

void main() {
  group('RequestsFeedViewModel (R7.4, B89)', () {
    test('load more adds the next page in the server\'s order and stops at the last page', () async {
      final asked = <int>[];
      final model = RequestsFeedViewModel(
        loadPage: ({int page = 1}) async {
          asked.add(page);
          return page == 1 ? _page(['A', 'B']) : _page(['C', 'D'], page: 2);
        },
      );

      await model.load();
      expect(model.hasMore, isTrue);
      expect(model.total, 4);
      await model.loadMore();
      await model.loadMore();

      expect(model.requests.map((r) => r.reference), ['A', 'B', 'C', 'D']);
      expect(model.hasMore, isFalse);
      expect(asked, [1, 2]);
    });

    test('a request that moved onto the next page while the donor scrolled is not shown twice', () async {
      final model = RequestsFeedViewModel(
        loadPage: ({int page = 1}) async =>
            page == 1 ? _page(['A', 'B']) : _page(['B', 'C'], page: 2),
      );

      await model.load();
      await model.loadMore();

      expect(model.requests.map((r) => r.reference), ['A', 'B', 'C']);
    });

    test('a failed further page keeps the requests already shown and can be tried again', () async {
      var fail = true;
      final model = RequestsFeedViewModel(
        loadPage: ({int page = 1}) async {
          if (page == 2 && fail) throw Exception('offline');
          return page == 1 ? _page(['A']) : _page(['B'], page: 2);
        },
      );

      await model.load();
      await model.loadMore();
      expect(model.loadMoreFailed, isTrue);
      expect(model.requests.map((r) => r.reference), ['A']);

      fail = false;
      await model.loadMore();

      expect(model.loadMoreFailed, isFalse);
      expect(model.requests.map((r) => r.reference), ['A', 'B']);
    });

    test('a refresh starts again from the first page, and one that fails keeps what the donor had', () async {
      var round = 0;
      final model = RequestsFeedViewModel(
        loadPage: ({int page = 1}) async {
          round++;
          if (round == 3) throw Exception('offline');
          return page == 1
              ? _page(round == 1 ? ['A', 'B'] : ['Z'], last: 1)
              : _page(['C'], page: 2);
        },
      );

      await model.load();
      await model.load();
      expect(model.requests.map((r) => r.reference), ['Z']);

      await model.load();

      expect(model.failed, isFalse);
      expect(model.requests.map((r) => r.reference), ['Z']);
    });

    test('the first page failing on an empty screen says so, and trying again recovers', () async {
      var fail = true;
      final model = RequestsFeedViewModel(
        loadPage: ({int page = 1}) async {
          if (fail) throw Exception('offline');
          return _page(['A'], last: 1);
        },
      );

      await model.load();
      expect(model.failed, isTrue);

      fail = false;
      await model.load();

      expect(model.failed, isFalse);
      expect(model.requests.map((r) => r.reference), ['A']);
    });
  });
}
