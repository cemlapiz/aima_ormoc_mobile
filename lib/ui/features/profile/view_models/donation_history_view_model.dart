import 'package:flutter/foundation.dart';

import '../../../../domain/models/donor_models.dart';
import '../../../../domain/models/visit_history.dart';

typedef LoadHistoryPage = Future<HistoryPage> Function({
  HistoryOutcome outcome,
  int? year,
  int page,
});

/// The donor's history with the web's filters (R4.3): an outcome and a year, ten visits to a page, newest first.
///
/// The server filters and pages, so a visit near New Year falls in the same year here as on the web. Choosing a filter
/// starts again from the first page; "load more" asks for the next one. An answer for a filter the donor has since
/// changed is dropped, so a slow page cannot land under the wrong filter.
class DonationHistoryViewModel extends ChangeNotifier {
  DonationHistoryViewModel({required this._loadPage, required this._loadYears});

  final LoadHistoryPage _loadPage;
  final Future<List<int>> Function() _loadYears;

  HistoryOutcome _outcome = HistoryOutcome.all;
  int? _year;
  List<int> _years = const [];
  List<DonationHistoryRecord> _records = const [];
  int _page = 0;
  bool _hasMore = false;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _failed = false;
  bool _loadMoreFailed = false;

  /// Counts the filter changes; an answer carrying an older number is stale.
  int _generation = 0;

  HistoryOutcome get outcome => _outcome;
  int? get year => _year;
  List<int> get years => _years;
  List<DonationHistoryRecord> get records => _records;
  bool get hasMore => _hasMore;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;

  /// The first page could not be read.
  bool get failed => _failed;

  /// A further page could not be read; the visits already shown stay.
  bool get loadMoreFailed => _loadMoreFailed;
  bool get isFiltered => _outcome != HistoryOutcome.all || _year != null;

  /// Reads the years the filter offers and the first page. Years are a convenience: if they cannot be read, the
  /// outcome filter still works.
  Future<void> load() async {
    final generation = ++_generation;
    _isLoading = true;
    _failed = false;
    notifyListeners();

    try {
      _years = await _loadYears();
    } on Object {
      _years = const [];
    }
    if (generation != _generation) return;
    await _readFirstPage(generation);
  }

  Future<void> selectOutcome(HistoryOutcome outcome) async {
    if (outcome == _outcome) return;
    _outcome = outcome;
    await _restart();
  }

  /// A null [year] is "All years".
  Future<void> selectYear(int? year) async {
    if (year == _year) return;
    _year = year;
    await _restart();
  }

  Future<void> clearFilters() async {
    _outcome = HistoryOutcome.all;
    _year = null;
    await _restart();
  }

  Future<void> retry() => _restart();

  Future<void> loadMore() async {
    if (!_hasMore || _isLoading || _isLoadingMore) return;
    final generation = _generation;
    _isLoadingMore = true;
    _loadMoreFailed = false;
    notifyListeners();

    try {
      final next = await _loadPage(
        outcome: _outcome,
        year: _year,
        page: _page + 1,
      );
      if (generation != _generation) return;
      _records = [..._records, ...next.records];
      _page = next.page;
      _hasMore = next.hasMore;
    } on Object {
      if (generation != _generation) return;
      _loadMoreFailed = true;
    }
    _isLoadingMore = false;
    notifyListeners();
  }

  Future<void> _restart() async {
    final generation = ++_generation;
    _isLoading = true;
    _isLoadingMore = false;
    _failed = false;
    _loadMoreFailed = false;
    notifyListeners();
    await _readFirstPage(generation);
  }

  Future<void> _readFirstPage(int generation) async {
    try {
      final first = await _loadPage(outcome: _outcome, year: _year, page: 1);
      if (generation != _generation) return;
      _records = first.records;
      _page = first.page;
      _hasMore = first.hasMore;
    } on Object {
      if (generation != _generation) return;
      _records = const [];
      _hasMore = false;
      _failed = true;
    }
    _isLoading = false;
    notifyListeners();
  }
}
