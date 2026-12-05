import 'package:gap/gap.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/visit_history.dart';
import '../../../core/app_theme.dart';
import '../view_models/donation_history_view_model.dart';
import 'donation_history_tile.dart';

/// R4.3: the donor's finished visits with the web's filters: by outcome and by year, ten to a page, newest first. A
/// visit still in progress is not here; it is on the Home.
class HistoryView extends StatefulWidget {
  const HistoryView({
    super.key,
    required this.repository,
    this.isDarkMode = false,
  });

  final DonorRepository repository;
  final bool isDarkMode;

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  late final DonationHistoryViewModel _model;

  @override
  void initState() {
    super.initState();
    _model = DonationHistoryViewModel(
      loadPage: widget.repository.loadHistoryPage,
      loadYears: widget.repository.loadHistoryYears,
    )..load();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final theme = M3ETheme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      appBar: M3EAppBar.top(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        leading: M3EIconButton(
          variant: M3EIconButtonVariant.standard,
          semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.adaptive.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Donation history',
          style: theme.typography.emphasized.titleLarge,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListenableBuilder(
              listenable: _model,
              builder: (context, _) => ListView(
                padding: const EdgeInsets.all(24),
                children: [_filters(), const Gap(16), ..._body(isDark)],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _filters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (_model.years.isNotEmpty) ...[
              M3EMenu.entries(
                position: M3EMenuAnchorPosition.bottomEnd,
                entries: [
                  M3EMenuEntry(
                    label: 'All years',
                    onPressed: () => _model.selectYear(null),
                  ),
                  for (final year in _model.years)
                    M3EMenuEntry(
                      label: '$year',
                      onPressed: () => _model.selectYear(year),
                    ),
                ],
                anchorBuilder: (context, open) => M3EButton(
                  onPressed: open,
                  style: M3EButtonStyle.outlined,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_model.year == null ? 'Year' : '${_model.year}'),
                      const Gap(4),
                      const ExcludeSemantics(
                        child: Icon(
                          Symbols.keyboard_arrow_down_rounded,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(8),
            ],
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final outcome in HistoryOutcome.values) ...[
                      M3EChip(
                        label: outcome.label,
                        type: M3EChipType.filter,
                        selected: _model.outcome == outcome,
                        onPressed: () => _model.selectOutcome(outcome),
                      ),
                      const Gap(8),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
        if (_model.isFiltered) ...[
          const Gap(8),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: M3EButton(
              onPressed: _model.clearFilters,
              style: M3EButtonStyle.text,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(
                    child: Icon(Symbols.rotate_left_rounded, size: 18),
                  ),
                  Gap(8),
                  Text('Clear filters'),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  List<Widget> _body(bool isDark) {
    if (_model.isLoading) {
      return const [
        Padding(
          padding: EdgeInsets.all(32),
          child: Center(child: M3ELoadingIndicator(size: 32)),
        ),
      ];
    }
    if (_model.failed) {
      return [
        _message(
          isDark,
          title: 'Your history could not be loaded.',
          action: M3EButton(
            onPressed: _model.retry,
            style: M3EButtonStyle.outlined,
            child: const Text('Try again'),
          ),
        ),
      ];
    }
    if (_model.records.isEmpty) {
      return _model.isFiltered
          ? [
              _message(
                isDark,
                title: 'No visits match these filters',
                action: M3EButton(
                  onPressed: _model.clearFilters,
                  style: M3EButtonStyle.outlined,
                  child: const Text('Clear filters'),
                ),
              ),
            ]
          : [
              _message(
                isDark,
                title: 'No donation visits yet.',
                detail: 'Staff record your visits at the facility.',
              ),
            ];
    }
    return [
      for (final record in _model.records)
        DonationHistoryTile(record: record, isDarkMode: isDark),
      if (_model.loadMoreFailed)
        _message(
          isDark,
          title: 'More visits could not be loaded.',
          action: M3EButton(
            onPressed: _model.loadMore,
            style: M3EButtonStyle.outlined,
            child: const Text('Try again'),
          ),
        )
      else if (_model.hasMore)
        Center(
          child: _model.isLoadingMore
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: M3ELoadingIndicator(size: 32),
                )
              : M3EButton(
                  onPressed: _model.loadMore,
                  style: M3EButtonStyle.outlined,
                  child: const Text('Load more'),
                ),
        ),
    ];
  }

  Widget _message(
    bool isDark, {
    required String title,
    String? detail,
    Widget? action,
  }) {
    final theme = M3ETheme.of(context);
    return M3ECard(
      color: AppColors.card(isDark),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.typography.emphasized.titleMedium.copyWith(
              color: AppColors.text(isDark),
            ),
          ),
          if (detail != null) ...[
            const Gap(6),
            Text(
              detail,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary(isDark),
              ),
            ),
          ],
          if (action != null) ...[const Gap(16), action],
        ],
      ),
    );
  }
}
