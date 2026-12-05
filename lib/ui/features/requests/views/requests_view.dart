import 'dart:async';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/request_list_selection.dart';
import '../view_models/requests_feed_view_model.dart';
import '../view_models/requests_mode.dart';
import 'request_list_controls.dart';
import 'request_card_list.dart';
import 'request_empty_state.dart';
import 'request_results_sliver.dart';
import 'request_search_sliver.dart';

/// The donor's live or demo request feed with local search, filters, and sorting.
class RequestsView extends StatefulWidget {
  const RequestsView({
    super.key,
    required this.repository,
    required this.donorBloodType,
    this.isDarkMode = false,
    required this.searchController,
    required this.allSearchController,
    this.scrollController,
    this.modeNotifier,
    this.initialMode = RequestsMode.forYou,
  });

  final DonorRepository repository;
  final bool isDarkMode;
  final String donorBloodType;
  final M3ESearchController searchController;
  final M3ESearchController allSearchController;

  /// Shared with Home so "View all requests" opens the All list rather than the empty scoped one.
  final ValueNotifier<RequestsMode>? modeNotifier;
  final RequestsMode initialMode;

  /// Connects the feed's scroll position to the shell navigation bar.
  final ScrollController? scrollController;

  @override
  State<RequestsView> createState() => _RequestsViewState();
}

class _RequestsViewState extends State<RequestsView> {
  late final RequestsFeedViewModel _forYouFeed;
  late final RequestsFeedViewModel _allFeed;
  late final ValueNotifier<RequestsMode> _mode;
  late final bool _ownsMode;

  RequestsFeedViewModel get _feed =>
      _mode.value == RequestsMode.all ? _allFeed : _forYouFeed;

  /// Each list keeps its own query; Home owns the For you controller.
  M3ESearchController get _searchController => _mode.value == RequestsMode.all
      ? widget.allSearchController
      : widget.searchController;

  @override
  void initState() {
    super.initState();
    _forYouFeed = RequestsFeedViewModel(
      loadPage: widget.repository.loadBloodRequestFeed,
    );
    _allFeed = RequestsFeedViewModel(
      loadPage: widget.repository.loadAllBloodRequests,
    );
    _ownsMode = widget.modeNotifier == null;
    _mode = widget.modeNotifier ?? ValueNotifier(widget.initialMode);
    unawaited(_forYouFeed.load());
    unawaited(_allFeed.load());
  }

  @override
  void dispose() {
    _forYouFeed.dispose();
    _allFeed.dispose();
    if (_ownsMode) _mode.dispose();
    super.dispose();
  }

  Future<void> _openFilters() async {
    final filter = await showModalBottomSheet<RequestListFilter>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (context) => RequestFilterSheet(
        filter: _feed.selection.filter,
        facilities: _feed.facilityNames,
      ),
    );
    if (!mounted || filter == null) return;
    _feed.setFilter(filter);
  }

  Future<void> _openSort() async {
    final order = await showModalBottomSheet<RequestSortOrder>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (context) => RequestSortSheet(order: _feed.selection.sortOrder),
    );
    if (!mounted || order == null) return;
    _feed.setSortOrder(order);
  }

  void _clearSelection() {
    _searchController.clear();
    _feed.clearSelection();
  }

  Iterable<Widget> _suggestions(
    BuildContext context,
    M3ESearchController controller,
  ) => [
    ListenableBuilder(
      listenable: _feed,
      builder: (context, _) {
        final matches = _feed.suggestionsFor(controller.text);
        if (matches.isNotEmpty) {
          return RequestCardList(
            requests: matches,
            repository: widget.repository,
            donorBloodType: widget.donorBloodType,
            onGone: _feed.load,
          );
        }
        final l10n = AppLocalizations.of(context)!;
        return switch (_feed.status) {
          RequestFeedStatus.loading => const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: M3ELoadingIndicator(size: 32)),
          ),
          RequestFeedStatus.failed => RequestEmptyState(
            message: l10n.requestsLoadError,
            icon: Symbols.error_outline_rounded,
            action: (label: l10n.retry, onPressed: _feed.load),
          ),
          RequestFeedStatus.empty => RequestEmptyState(
            message: _mode.value == RequestsMode.all
                ? l10n.requestsAllEmpty
                : l10n.requestsEmpty,
          ),
          RequestFeedStatus.noMatches ||
          RequestFeedStatus.content => RequestEmptyState(
            message: l10n.requestsNoMatches,
            icon: Symbols.search_off_rounded,
            action: (
              label: l10n.requestsClearSelection,
              onPressed: _clearSelection,
            ),
          ),
        };
      },
    ),
  ];

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<RequestsMode>(
    valueListenable: _mode,
    builder: (context, mode, _) => ListenableBuilder(
      listenable: _feed,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context)!;
        return Scaffold(
          backgroundColor: M3ETheme.of(context)
              .colorScheme
              .surfaceContainerLowest,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: M3ERefreshIndicator(
                  onRefresh: _feed.load,
                  elevation: 0,
                  displacement: 20,
                  child: CustomScrollView(
                    controller: widget.scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: M3EButtonGroup(
                            type: M3EButtonGroupType.connected,
                            direction: Axis.horizontal,
                            shape: M3EButtonShape.round,
                            size: M3EButtonSize.sm,
                            style: M3EButtonStyle.filled,
                            density: M3EButtonGroupDensity.regular,
                            neighborSquish: true,
                            expandedRatio: 0.15,
                            overflow: M3EButtonGroupOverflow.scroll,
                            selectionRequired: true,
                            selectedIndex: mode.index,
                            onSelectedIndexChanged: (index) {
                              if (index != null) {
                                _mode.value = RequestsMode.values[index];
                              }
                            },
                            actions: [
                              M3EButtonGroupAction(
                                selectedIcon: const Icon(M3EIcons.check),
                                label: Text(l10n.requestsForYouTab),
                              ),
                              M3EButtonGroupAction(
                                selectedIcon: const Icon(M3EIcons.check),
                                label: Text(l10n.requestsAllTab),
                              ),
                            ],
                          ),
                        ),
                      ),
                      RequestSearchSliver(
                        controller: _searchController,
                        onChanged: _feed.setQuery,
                        suggestionsBuilder: _suggestions,
                        onFilter: _openFilters,
                        onSort: _openSort,
                        hasFilters: _feed.selection.filter.isActive,
                        hasSort:
                            _feed.selection.sortOrder !=
                            RequestSortOrder.recommended,
                      ),
                      RequestResultsSliver(
                        feed: _feed,
                        mode: mode,
                        repository: widget.repository,
                        donorBloodType: widget.donorBloodType,
                        onClear: _clearSelection,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
