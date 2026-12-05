import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../home/views/directory_feedback.dart';
import 'blood_drive_preview_card.dart';
import 'drive_details_page.dart';

/// Blood Drives View (R5.3 Donor half): browse drives, search/filter locally,
/// and open their details, where willingness is recorded.
class DrivesView extends StatefulWidget {
  const DrivesView({
    super.key,
    required this.repository,
    required this.searchController,
    this.scrollController,
  });

  final DonorRepository repository;
  final M3ESearchController searchController;

  /// Connects the tab's scroll position to the shell navigation bar.
  final ScrollController? scrollController;

  @override
  State<DrivesView> createState() => _DrivesViewState();
}

enum _DriveFilter { all, willing }

class _DrivesViewState extends State<DrivesView> {
  static const _pageSize = 5;

  String _query = '';
  _DriveFilter _filter = _DriveFilter.all;
  int _shown = _pageSize;

  List<BloodDrive> get _allDrives => widget.repository.getBloodDrives();

  List<BloodDrive> get _matchingDrives {
    final query = _query.trim().toLowerCase();
    return _allDrives.where((drive) {
      if (_filter == _DriveFilter.willing && !drive.isWilling) return false;
      if (query.isEmpty) return true;
      return drive.venue.toLowerCase().contains(query) ||
          drive.organizer.toLowerCase().contains(query) ||
          drive.address.toLowerCase().contains(query);
    }).toList();
  }

  void _setQuery(String query) {
    if (query == _query) return;
    setState(() {
      _query = query;
      _shown = _pageSize;
    });
  }

  void _clear() {
    widget.searchController.clear();
    setState(() {
      _query = '';
      _filter = _DriveFilter.all;
      _shown = _pageSize;
    });
  }

  Future<void> _openFilter() async {
    final filter = await M3EBottomSheet.show<_DriveFilter>(
      context,
      builder: (context) => _DriveFilterSheet(filter: _filter),
    );
    if (!mounted || filter == null || filter == _filter) return;
    setState(() {
      _filter = filter;
      _shown = _pageSize;
    });
  }

  void _openDriveDetails(BloodDrive drive) => DriveDetailsPage.show(
    context,
    drive: drive,
    repository: widget.repository,
  );

  Iterable<Widget> _suggestions(
    BuildContext context,
    M3ESearchController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final matches = _matchingDrives;
    if (matches.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l10n.drivesNoMatches),
        ),
      ];
    }
    return [
      for (final drive in matches.take(_pageSize))
        M3EListItem(
          headline: drive.venue,
          supportingText: drive.organizer,
          leading: const Icon(Symbols.calendar_month_rounded),
          onTap: () {
            controller.closeView(drive.venue);
            _openDriveDetails(drive);
          },
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final all = _allDrives;
    final matches = _matchingDrives;
    final visible = matches.take(_shown).toList();

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: M3ERefreshIndicator(
              onRefresh: widget.repository.refresh,
              elevation: 0,
              displacement: 20,
              child: CustomScrollView(
                controller: widget.scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  _DrivesSearchSliver(
                    controller: widget.searchController,
                    onChanged: _setQuery,
                    suggestionsBuilder: _suggestions,
                    onFilter: _openFilter,
                    hasFilter: _filter != _DriveFilter.all,
                  ),
                  SliverPadding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      16,
                      8,
                      16,
                      32,
                    ),
                    sliver: SliverMainAxisGroup(
                      slivers: [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 12,
                            ),
                            child: Semantics(
                              liveRegion: true,
                              child: Text(
                                l10n.drivesCount(matches.length),
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (all.isEmpty)
                          SliverToBoxAdapter(
                            child: DirectoryFeedback(
                              status: widget.repository.drivesStatus,
                              loadingLabel: l10n.homeDrivesLoading,
                              errorLabel: l10n.homeDrivesError,
                              emptyLabel: l10n.homeDrivesEmpty,
                              onRetry: widget.repository.refresh,
                            ),
                          )
                        else if (matches.isEmpty)
                          SliverToBoxAdapter(
                            child: _DriveMessage(
                              message: l10n.drivesNoMatches,
                              actionLabel: l10n.drivesClearFilters,
                              onAction: _clear,
                            ),
                          )
                        else
                          SliverList.builder(
                            itemCount: visible.length,
                            itemBuilder: (context, index) {
                              final drive = visible[index];
                              return Padding(
                                key: ValueKey(drive.id),
                                padding: const EdgeInsetsDirectional.only(
                                  bottom: 16,
                                ),
                                child: BloodDrivePreviewCard(
                                  drive: drive,
                                  repository: widget.repository,
                                  onPressed: () => _openDriveDetails(drive),
                                ),
                              );
                            },
                          ),
                        if (matches.length > _shown)
                          SliverToBoxAdapter(
                            child: Center(
                              child: M3EButton.outlined(
                                onPressed: () =>
                                    setState(() => _shown += _pageSize),
                                child: Text(l10n.drivesLoadMore),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _DrivesSearchSliver extends StatelessWidget {
  const _DrivesSearchSliver({
    required this.controller,
    required this.onChanged,
    required this.suggestionsBuilder,
    required this.onFilter,
    required this.hasFilter,
  });

  final M3ESearchController controller;
  final ValueChanged<String> onChanged;
  final M3ESearchSuggestionsBuilder suggestionsBuilder;
  final VoidCallback onFilter;
  final bool hasFilter;

  @override
  Widget build(BuildContext context) {
    final colors = M3ETheme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: M3ESearchAnchor(
          searchController: controller,
          viewHintText: l10n.drivesSearchHint,
          viewOnChanged: onChanged,
          viewStyle: M3ESearchViewStyle.contained,
          suggestionsBuilder: suggestionsBuilder,
          builder: (context, controller) => M3ESearchBar(
            controller: controller,
            hintText: l10n.drivesSearchHint,
            readOnly: true,
            onTap: controller.openView,
            margin: 0,
            focusedMargin: 0,
            expandOnFocus: false,
            constraints: const BoxConstraints(minHeight: 56),
            backgroundColor: WidgetStatePropertyAll(colors.surfaceContainerLow),
            trailing: [
              Semantics(
                selected: hasFilter,
                child: M3EIconButton(
                  tooltip: l10n.drivesFilterTitle,
                  semanticLabel: l10n.drivesFilterTitle,
                  variant: M3EIconButtonVariant.standard,
                  icon: Icon(
                    Symbols.filter_alt_rounded,
                    fill: hasFilter ? 1 : 0,
                    color: hasFilter ? colors.primary : null,
                  ),
                  onPressed: onFilter,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _DriveFilterSheet extends StatelessWidget {
  const _DriveFilterSheet({required this.filter});

  final _DriveFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.drivesFilterTitle,
            style: theme.typography.emphasized.headlineSmall,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final choice in _DriveFilter.values)
                M3EChip(
                  type: M3EChipType.filter,
                  label: switch (choice) {
                    _DriveFilter.all => l10n.drivesFilterAll,
                    _DriveFilter.willing => l10n.drivesFilterWilling,
                  },
                  selected: filter == choice,
                  onPressed: () => Navigator.of(context).pop(choice),
                ),
            ],
          ),
          const SizedBox(height: 24),
          M3EButton.text(
            onPressed: () => Navigator.of(context).pop(_DriveFilter.all),
            child: Text(l10n.requestsResetFilters),
          ),
        ],
      ),
    );
  }
}

final class _DriveMessage extends StatelessWidget {
  const _DriveMessage({required this.message, this.actionLabel, this.onAction});

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => M3ECard(
    variant: M3ECardVariant.filled,
    padding: const EdgeInsets.all(24),
    child: Column(
      children: [
        Text(message),
        if (actionLabel case final label?) ...[
          const SizedBox(height: 12),
          M3EButton.outlined(onPressed: onAction, child: Text(label)),
        ],
      ],
    ),
  );
}
