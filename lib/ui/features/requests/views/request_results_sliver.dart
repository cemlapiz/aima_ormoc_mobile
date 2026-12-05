import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/requests_feed_view_model.dart';
import '../view_models/requests_mode.dart';
import 'request_card_list.dart';
import 'request_empty_state.dart';

/// Counts the displayed results and keeps pagination reachable after filtering.
class RequestResultsSliver extends StatelessWidget {
  const RequestResultsSliver({
    super.key,
    required this.feed,
    required this.repository,
    required this.donorBloodType,
    required this.onClear,
    this.mode = RequestsMode.forYou,
  });

  final RequestsFeedViewModel feed;
  final RequestsMode mode;
  final DonorRepository repository;
  final String donorBloodType;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final requests = feed.visibleRequests;
    final status = feed.status;
    return SliverPadding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 16, 32),
      sliver: SliverMainAxisGroup(
        slivers: [
          if (status == RequestFeedStatus.content)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.requestsCount(requests.length),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
          switch (status) {
            RequestFeedStatus.loading => const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: M3ELoadingIndicator(size: 32)),
              ),
            ),
            RequestFeedStatus.failed => _RequestMessageSliver(
              message: l10n.requestsLoadError,
              actionLabel: l10n.retry,
              onAction: feed.load,
            ),
            RequestFeedStatus.empty => SliverToBoxAdapter(
              child: RequestEmptyState(
                message: mode == RequestsMode.all
                    ? l10n.requestsAllEmpty
                    : l10n.requestsEmpty,
              ),
            ),
            RequestFeedStatus.noMatches => SliverToBoxAdapter(
              child: RequestEmptyState(
                message: l10n.requestsNoMatches,
                icon: Symbols.search_off_rounded,
                action: (
                  label: l10n.requestsClearSelection,
                  onPressed: onClear,
                ),
              ),
            ),
            RequestFeedStatus.content => RequestCardList(
              requests: requests,
              repository: repository,
              donorBloodType: donorBloodType,
              onGone: feed.load,
              sliver: true,
            ),
          },
          if (feed.hasMore)
            SliverToBoxAdapter(child: _RequestPagination(feed: feed)),
        ],
      ),
    );
  }
}

class _RequestMessageSliver extends StatelessWidget {
  const _RequestMessageSliver({
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: M3ECard(
      variant: M3ECardVariant.filled,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(message),
          if (actionLabel case final label?) ...[
            const SizedBox(height: 12),
            M3EButton(
              onPressed: onAction,
              style: M3EButtonStyle.outlined,
              child: Text(label),
            ),
          ],
        ],
      ),
    ),
  );
}

class _RequestPagination extends StatelessWidget {
  const _RequestPagination({required this.feed});

  final RequestsFeedViewModel feed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        children: [
          if (feed.loadMoreFailed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(l10n.requestsLoadMoreError),
            ),
          M3EButton(
            onPressed: feed.isLoading || feed.isLoadingMore
                ? null
                : feed.loadMore,
            icon: feed.isLoadingMore
                ? const M3ELoadingIndicator(size: 24)
                : const ExcludeSemantics(
                    child: Icon(Symbols.expand_more_rounded),
                  ),
            label: Text(
              feed.isLoadingMore
                  ? l10n.requestsLoadingMore
                  : l10n.requestsLoadMore,
            ),
            style: M3EButtonStyle.outlined,
          ),
        ],
      ),
    );
  }
}
