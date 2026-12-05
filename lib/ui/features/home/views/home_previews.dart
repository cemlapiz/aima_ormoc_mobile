import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/request_feed.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/home_requests_notifier.dart';
import '../view_models/home_facilities_notifier.dart';
import 'home_requests_feedback.dart';
import 'directory_feedback.dart';
import '../../drives/views/blood_drive_preview_card.dart';
import '../../drives/views/drive_details_page.dart';
import '../../requests/views/request_card_list.dart';
import '../../requests/views/request_empty_state.dart';

import 'package:material_symbols_icons/symbols.dart';

/// The web Home's "Open blood requests": the first three of the donor's feed with the total (B121), and a way to the
/// whole list. It reads the same feed as the Requests tab, so the two cannot disagree.
class HomeRequestsPreview extends StatelessWidget {
  const HomeRequestsPreview({
    super.key,
    required this.repository,
    required this.donorBloodType,
    required this.refresh,
    required this.onViewAll,
    this.isDarkMode = false,
  });

  final DonorRepository repository;
  final String donorBloodType;

  /// Changes when the Home is opened or pulled down.
  final ValueListenable<int> refresh;
  final VoidCallback onViewAll;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) => ProviderScope(
    child: _HomeRequestsRegion(
      repository: repository,
      donorBloodType: donorBloodType,
      refresh: refresh,
      onViewAll: onViewAll,
      isDarkMode: isDarkMode,
    ),
  );
}

class _HomeRequestsRegion extends ConsumerStatefulWidget {
  const _HomeRequestsRegion({
    required this.repository,
    required this.donorBloodType,
    required this.refresh,
    required this.onViewAll,
    required this.isDarkMode,
  });

  final DonorRepository repository;
  final String donorBloodType;
  final ValueListenable<int> refresh;
  final VoidCallback onViewAll;
  final bool isDarkMode;

  @override
  ConsumerState<_HomeRequestsRegion> createState() =>
      _HomeRequestsRegionState();
}

class _HomeRequestsRegionState extends ConsumerState<_HomeRequestsRegion> {
  @override
  void initState() {
    super.initState();
    widget.refresh.addListener(_read);
  }

  @override
  void didUpdateWidget(covariant _HomeRequestsRegion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refresh != widget.refresh) {
      oldWidget.refresh.removeListener(_read);
      widget.refresh.addListener(_read);
    }
  }

  @override
  void dispose() {
    widget.refresh.removeListener(_read);
    super.dispose();
  }

  Future<void> _read() =>
      ref.read(homeRequestsProvider(widget.repository).notifier).refresh();

  @override
  Widget build(BuildContext context) {
    final feed = ref.watch(homeRequestsProvider(widget.repository));
    final l10n = AppLocalizations.of(context)!;
    final isEmpty = feed.value?.requests.isEmpty == true;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PreviewHeader(
          title: l10n.homeRequestsTitle,
          actionLabel: l10n.homeRequestsViewAll,
          count: isEmpty ? null : feed.value?.total,
          onAction: isEmpty ? null : widget.onViewAll,
          isDarkMode: widget.isDarkMode,
        ),
        const SizedBox(height: 12),
        if (feed.hasError && feed.hasValue) ...[
          HomeRequestsFeedback(
            message: l10n.homeRequestsRefreshError,
            actionLabel: l10n.retry,
            onAction: _read,
          ),
          const SizedBox(height: 8),
        ],
        feed.when(
          skipLoadingOnRefresh: feed.hasValue,
          skipError: true,
          loading: () => const SizedBox.shrink(),
          error: (_, _) => HomeRequestsFeedback(
            message: l10n.homeRequestsLoadError,
            actionLabel: l10n.retry,
            onAction: _read,
          ),
          data: (page) => page.requests.isEmpty
              ? RequestEmptyState(
                  message: l10n.requestsEmpty,
                  action: (
                    label: l10n.homeRequestsViewAll,
                    onPressed: widget.onViewAll,
                  ),
                )
              : _HomeRequestRows(
                  requests: page.requests,
                  repository: widget.repository,
                  donorBloodType: widget.donorBloodType,
                  onGone: _read,
                ),
        ),
      ],
    );
  }
}

class _HomeRequestRows extends ConsumerWidget {
  const _HomeRequestRows({
    required this.requests,
    required this.repository,
    required this.donorBloodType,
    required this.onGone,
  });

  final List<RequestSummary> requests;
  final DonorRepository repository;
  final String donorBloodType;
  final Future<void> Function() onGone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(homeFacilitiesProvider(repository));
    final facilities = ref.read(homeFacilitiesProvider(repository).notifier);
    return RequestCardList(
      requests: requests.take(3).toList(),
      repository: repository,
      donorBloodType: donorBloodType,
      onGone: onGone,
      facilityIdForName: facilities.idForName,
    );
  }
}

/// The web Home's "Blood drives": the first four with the total (B121), each with the donor's own willingness.
class HomeDrivesPreview extends StatelessWidget {
  const HomeDrivesPreview({
    super.key,
    required this.repository,
    required this.onViewAll,
    this.isDarkMode = false,
  });

  final DonorRepository repository;
  final VoidCallback onViewAll;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) => ProviderScope(
    child: _HomeDrivesRegion(
      repository: repository,
      onViewAll: onViewAll,
      isDarkMode: isDarkMode,
    ),
  );
}

class _HomeDrivesRegion extends ConsumerWidget {
  const _HomeDrivesRegion({
    required this.repository,
    required this.onViewAll,
    required this.isDarkMode,
  });

  final DonorRepository repository;
  final VoidCallback onViewAll;
  final bool isDarkMode;
  static const _shown = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drives = repository.getBloodDrives();
    ref.watch(homeFacilitiesProvider(repository));
    final facilities = ref.read(homeFacilitiesProvider(repository).notifier);
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PreviewHeader(
          title: 'Blood drives',
          actionLabel: 'Browse all drives',
          count: drives.length,
          onAction: onViewAll,
          isDarkMode: isDarkMode,
        ),
        const SizedBox(height: 12),
        if (drives.isEmpty)
          DirectoryFeedback(
            status: repository.drivesStatus,
            loadingLabel: l10n.homeDrivesLoading,
            errorLabel: l10n.homeDrivesError,
            emptyLabel: l10n.homeDrivesEmpty,
            onRetry: repository.refresh,
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth < 560
                  ? constraints.maxWidth * .92
                  : (constraints.maxWidth - 12) / 2;
              // At most four previews; a Row lets their height follow the text.
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                primary: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    for (final drive in drives.take(_shown))
                      SizedBox(
                        key: ValueKey(drive.id),
                        width: width,
                        child: BloodDrivePreviewCard(
                          drive: drive,
                          repository: repository,
                          facilityId: facilities.idForName(drive.organizer),
                          onPressed: () => DriveDetailsPage.show(
                            context,
                            drive: drive,
                            repository: repository,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}

class _PreviewHeader extends StatelessWidget {
  const _PreviewHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
    required this.isDarkMode,
    this.count,
  });

  final String title;
  final String actionLabel;
  final int? count;
  final VoidCallback? onAction;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: M3ETheme.of(context).textTheme.titleLarge),
        ),
        const SizedBox(width: 8),
        if (count != null)
          Text(
            '$count',
            style: M3ETheme.of(context).textTheme.bodyMedium?.copyWith(
              color: M3ETheme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        if (onAction != null)
          M3EIconButton(
            variant: M3EIconButtonVariant.standard,
            onPressed: onAction,
            tooltip: count == null ? actionLabel : '$actionLabel ($count)',
            icon: const Icon(Symbols.arrow_forward_rounded),
          ),
      ],
    );
  }
}
