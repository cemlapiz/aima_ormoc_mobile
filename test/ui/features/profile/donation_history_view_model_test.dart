import 'dart:async';

import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/domain/models/visit_history.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/view_models/donation_history_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

DonationHistoryRecord _record(String id) => DonationHistoryRecord(
  id: id,
  facilityName: 'Facility',
  donationDate: DateTime(2026, 1, 1),
  bloodGroup: null,
  stages: const [],
);

/// Remembers what was asked for, and answers from [answer].
class _Server {
  final asked = <({HistoryOutcome outcome, int? year, int page})>[];
  Future<HistoryPage> Function(HistoryOutcome outcome, int? year, int page)
  answer = (outcome, year, page) async =>
      HistoryPage(records: [_record('p$page')], page: page, lastPage: 2);

  Future<HistoryPage> call({
    HistoryOutcome outcome = HistoryOutcome.all,
    int? year,
    int page = 1,
  }) {
    asked.add((outcome: outcome, year: year, page: page));
    return answer(outcome, year, page);
  }
}

DonationHistoryViewModel _model(_Server server) => DonationHistoryViewModel(
  loadPage: server.call,
  loadYears: () async => [2026, 2025],
);

void main() {
  group('DonationHistoryViewModel (R4.3)', () {
    test('choosing an outcome or a year starts again from the first page, with both sent to the server', () async {
      final server = _Server();
      final model = _model(server);
      await model.load();
      await model.loadMore();
      expect(model.records.map((r) => r.id), ['p1', 'p2']);

      await model.selectOutcome(HistoryOutcome.deferred);
      await model.selectYear(2025);

      expect(server.asked.last, (
        outcome: HistoryOutcome.deferred,
        year: 2025,
        page: 1,
      ));
      expect(model.records.map((r) => r.id), ['p1']);
      expect(model.years, [2026, 2025]);
    });

    test(
      'load more adds the next page and stops asking at the last one',
      () async {
        final server = _Server();
        final model = _model(server);
        await model.load();
        expect(model.hasMore, isTrue);

        await model.loadMore();
        await model.loadMore();

        expect(model.records.map((r) => r.id), ['p1', 'p2']);
        expect(model.hasMore, isFalse);
        expect(server.asked.map((a) => a.page), [1, 2]);
      },
    );

    test('a page that answers late for a filter the donor has since changed is dropped', () async {
      final server = _Server();
      final slow = Completer<HistoryPage>();
      server.answer = (outcome, year, page) {
        if (outcome == HistoryOutcome.donated) return slow.future;
        return Future.value(
          HistoryPage(records: [_record('cancelled')], page: 1, lastPage: 1),
        );
      };
      final model = _model(server);

      final donated = model.selectOutcome(HistoryOutcome.donated);
      await model.selectOutcome(HistoryOutcome.cancelled);
      slow.complete(
        HistoryPage(records: [_record('donated')], page: 1, lastPage: 1),
      );
      await donated;

      expect(model.outcome, HistoryOutcome.cancelled);
      expect(model.records.map((r) => r.id), ['cancelled']);
    });

    test('a further page that fails keeps the visits already shown and can be tried again', () async {
      final server = _Server();
      final model = _model(server);
      await model.load();
      server.answer = (outcome, year, page) =>
          Future.error(Exception('offline'));

      await model.loadMore();

      expect(model.loadMoreFailed, isTrue);
      expect(model.records.map((r) => r.id), ['p1']);
      expect(model.hasMore, isTrue);
    });

    test('clearing the filters returns to every visit; with the years unreadable the outcome filter still works', () async {
      final server = _Server();
      final model = DonationHistoryViewModel(
        loadPage: server.call,
        loadYears: () => Future.error(Exception('offline')),
      );
      await model.load();
      await model.selectOutcome(HistoryOutcome.donated);
      expect(model.isFiltered, isTrue);
      expect(model.years, isEmpty);

      await model.clearFilters();

      expect(model.isFiltered, isFalse);
      expect(server.asked.last, (
        outcome: HistoryOutcome.all,
        year: null,
        page: 1,
      ));
    });
  });
}
