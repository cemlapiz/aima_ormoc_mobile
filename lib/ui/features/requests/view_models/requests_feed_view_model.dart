import 'package:flutter/foundation.dart';

import '../../../../domain/models/request_feed.dart';
import 'request_list_selection.dart';

typedef LoadRequestFeedPage = Future<RequestFeedPage> Function({int page});

/// Mutually exclusive feedback for the request list.
enum RequestFeedStatus { loading, failed, empty, noMatches, content }

/// The donor's feed of open requests (R7.4, B89), the list the donor panel's Requests page shows: ten to a page, in the
/// server's order (emergencies first, then the oldest). Local search, filters,
/// and sorting project the loaded pages without changing the API contract.
///
/// "Load more" asks for the next page and appends only references not already shown, so a request that moved while the
/// donor scrolled cannot appear twice. A refresh starts again from the first page; an answer that arrives after a
/// newer refresh began is dropped, so a slow page cannot overwrite a fresher list.
class RequestsFeedViewModel extends ChangeNotifier {
  RequestsFeedViewModel({required this._loadPage});

  final LoadRequestFeedPage _loadPage;

  RequestListSelection _selection = const RequestListSelection();

  RequestListSelection get selection => _selection;

  /// The displayed rows; their count is derived from the same projection.
  List<RequestSummary> get visibleRequests => suggestionsFor(_selection.query);

  RequestFeedStatus get status {
    if (_isLoading && _requests.isEmpty) return RequestFeedStatus.loading;
    if (_failed) return RequestFeedStatus.failed;
    if (_requests.isEmpty) return RequestFeedStatus.empty;
    if (visibleRequests.isEmpty) return RequestFeedStatus.noMatches;
    return RequestFeedStatus.content;
  }

  /// Facility choices stay available even when another filter hides their rows.
  List<String> get facilityNames =>
      _requests.map((request) => request.facilityName).toSet().toList()..sort();

  /// Uses the same filtering and ordering for the search overlay and main list.
  List<RequestSummary> suggestionsFor(String query) => sortRequests(
    filterRequests(_requests, _selection.copyWith(query: query)),
    _selection.sortOrder,
  );

  void setQuery(String query) => _select(_selection.copyWith(query: query));

  void setFilter(RequestListFilter filter) =>
      _select(_selection.copyWith(filter: filter));

  void setSortOrder(RequestSortOrder order) =>
      _select(_selection.copyWith(sortOrder: order));

  void clearSelection() => _select(const RequestListSelection());

  void _select(RequestListSelection selection) {
    if (_selection == selection) return;
    _selection = selection;
    notifyListeners();
  }

  List<RequestSummary> _requests = const [];
  int _page = 0;
  int _total = 0;
  bool _hasMore = false;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _failed = false;
  bool _loadMoreFailed = false;

  /// Counts the refreshes; an answer carrying an older number is stale.
  int _generation = 0;

  List<RequestSummary> get requests => _requests;

  /// How many open requests there are in all, not only the pages read.
  int get total => _total;
  bool get hasMore => _hasMore;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;

  /// The first page could not be read.
  bool get failed => _failed;

  /// A further page could not be read; the requests already shown stay.
  bool get loadMoreFailed => _loadMoreFailed;

  /// Reads the first page; also what pull-to-refresh and "Try again" call.
  Future<void> load() async {
    final generation = ++_generation;
    _isLoading = true;
    _isLoadingMore = false;
    _failed = false;
    _loadMoreFailed = false;
    notifyListeners();

    try {
      final first = await _loadPage(page: 1);
      if (generation != _generation) return;
      _requests = first.requests;
      _page = first.page;
      _total = first.total;
      _hasMore = first.hasMore;
    } on Object {
      if (generation != _generation) return;
      // A refresh that fails keeps what the donor already had; only an empty screen reports the failure.
      _failed = _requests.isEmpty;
      _loadMoreFailed = false;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoading || _isLoadingMore) return;
    final generation = _generation;
    _isLoadingMore = true;
    _loadMoreFailed = false;
    notifyListeners();

    try {
      final next = await _loadPage(page: _page + 1);
      if (generation != _generation) return;
      final shown = _requests.map((request) => request.reference).toSet();
      _requests = [
        ..._requests,
        ...next.requests.where((request) => !shown.contains(request.reference)),
      ];
      _page = next.page;
      _total = next.total;
      _hasMore = next.hasMore;
    } on Object {
      if (generation != _generation) return;
      _loadMoreFailed = true;
    }
    _isLoadingMore = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _generation++;
    super.dispose();
  }
}
