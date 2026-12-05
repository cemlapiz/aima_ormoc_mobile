import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_session.dart';
import '../../../../domain/models/eligibility_details.dart';
import '../../../../domain/models/eligibility_display.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/eligibility_status_label.dart';
import '../../../core/app_theme.dart';

import 'package:material_symbols_icons/symbols.dart';

/// The donor's Eligibility view (R4.3, R6.3): the details the home does not show. It follows the web's Eligibility
/// page: the state, when it clears, and any deferral with the blood bank that recorded it. Staff screening, not this
/// view, decides whether a donation goes ahead.
class EligibilityView extends StatefulWidget {
  const EligibilityView({
    super.key,
    required this.repository,
    required this.session,
    this.onNavigateTab,
    this.isDarkMode = false,
  });

  final DonorRepository repository;
  final DonorSession session;

  /// Opens the Requests or Drives tab after closing this screen.
  final ValueChanged<int>? onNavigateTab;
  final bool isDarkMode;

  @override
  State<EligibilityView> createState() => _EligibilityViewState();
}

class _EligibilityViewState extends State<EligibilityView> {
  late Future<EligibilityDetails> _details;

  @override
  void initState() {
    super.initState();
    _details = widget.repository.loadEligibility();
  }

  void _retry() {
    setState(() => _details = widget.repository.loadEligibility());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
        title: Text(l10n.profileEligibility),
        actions: [
          FutureBuilder<EligibilityDetails>(
            future: _details,
            builder: (context, snapshot) {
              final help = snapshot.data?.help ?? const [];
              if (help.isEmpty) return const SizedBox.shrink();
              return M3EIconButton(
                variant: M3EIconButtonVariant.standard,
                tooltip: 'About eligibility',
                semanticLabel: 'About eligibility',
                icon: const Icon(Symbols.info_rounded),
                onPressed: () => _showHelp(help),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<EligibilityDetails>(
          future: _details,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: M3ELoadingIndicator(size: 32));
            }
            if (snapshot.hasError || !snapshot.hasData) {
              return _failure(isDark);
            }
            return _content(snapshot.data!, isDark);
          },
        ),
      ),
    );
  }

  Widget _failure(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.profileEligibilityUnknown,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary(isDark),
              ),
            ),
            const Gap(16),
            M3EButton(
              onPressed: _retry,
              style: M3EButtonStyle.outlined,
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  void _goToTab(int tab) {
    Navigator.of(context).pop();
    widget.onNavigateTab?.call(tab);
  }

  Future<void> _showHelp(List<EligibilityHelpEntry> help) async {
    final isDark = widget.isDarkMode;
    final theme = M3ETheme.of(context);
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (context) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                header: true,
                child: Text(
                  'About eligibility',
                  style: theme.typography.emphasized.titleLarge.copyWith(
                    color: AppColors.text(isDark),
                  ),
                ),
              ),
              for (final entry in help) ...[
                const Gap(16),
                Text(
                  entry.title,
                  style: theme.typography.emphasized.titleMedium,
                ),
                const Gap(4),
                Text(
                  entry.text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                    color: AppColors.textSecondary(isDark),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _date(DateTime date) => DateFormat('MMM d, yyyy').format(date);

  Widget _content(EligibilityDetails details, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final statusLabel = eligibilityStatusLabel(l10n, details.status);
    final statusColor = switch (details) {
      EligibilityDetails(status: 'deferred') => theme.colorScheme.secondary,
      EligibilityDetails(isEligible: true) => theme.colorScheme.onSurface,
      _ => theme.colorScheme.primary,
    };
    final now = DateTime.now();
    final date = details.eligibleDate;
    final daysLeft = (details.status == 'waiting' && date != null)
        ? donationCalendarDaysBetween(now, date)
        : null;

    final rows = <(String, String)>[
      ('Your status', details.summary),
      if (daysLeft != null && daysLeft > 0)
        ('Days left', daysLeft == 1 ? '1 day' : '$daysLeft days'),
      (
        'Deferral status',
        details.deferralEnded
            ? 'Temporary deferral period ended'
            : details.deferral,
      ),
      if (details.deferralStatus == 'TEMPORARY' &&
          details.deferredUntil != null)
        (
          details.deferralEnded ? 'Deferral ended' : 'Deferral ends',
          _date(details.deferredUntil!),
        ),
      if (details.deferralFacility != null)
        ('Deferred by', details.deferralFacility!),
      if (details.daysSinceDonation != null)
        ('Last donation', '${details.daysSinceDonation} days ago'),
    ];

    final note = switch (details.deferralStatus) {
      'INDEFINITE' => 'Contact a blood bank about your deferral.',
      'PERMANENT' =>
        'Contact a blood bank if you have questions about this restriction.',
      _ => null,
    };

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (details.visit case final visit?) ...[
          _callout(
            icon: Symbols.schedule_rounded,
            title: visit.title,
            message: visit.message,
            isDark: isDark,
          ),
          const Gap(16),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Semantics(
                header: true,
                child: Text(
                  statusLabel ?? l10n.profileEligibilityUnknown,
                  style: theme.typography.emphasized.headlineSmall.copyWith(
                    color: statusColor,
                  ),
                ),
              ),
            ),
            if (statusLabel != null) ...[
              Gap(theme.spacing.sm),
              ExcludeSemantics(
                child: Icon(
                  details.isEligible
                      ? Symbols.check_circle_rounded
                      : Symbols.cancel_rounded,
                  fill: 1,
                  size: theme.spacing.xl,
                  color: statusColor,
                ),
              ),
            ],
          ],
        ),
        const Gap(4),
        Text(
          'Staff will check that you can donate when you arrive.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary(isDark),
          ),
        ),
        if (note != null) ...[
          const Gap(12),
          Text(
            note,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary(isDark),
            ),
          ),
        ],
        const Gap(20),
        M3ECard(
          variant: M3ECardVariant.filled,
          elevation: 0,
          color: theme.colorScheme.surface,
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) const M3EDivider(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          rows[i].$1,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary(isDark),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          rows[i].$2,
                          textAlign: TextAlign.end,
                          style: theme.typography.emphasized.labelLarge
                              .copyWith(color: AppColors.text(isDark)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        if (details.suggestions case final suggestions?) ...[
          const Gap(20),
          _callout(
            icon: Symbols.volunteer_activism_rounded,
            title: suggestions.title,
            message: suggestions.message,
            isDark: isDark,
            actions: [
              if (suggestions.requests > 0)
                M3EButton(
                  onPressed: () => _goToTab(1),
                  label: const Text('View requests'),
                  style: M3EButtonStyle.outlined,
                ),
              if (suggestions.drives > 0)
                M3EButton(
                  onPressed: () => _goToTab(2),
                  label: const Text('View drives'),
                  style: M3EButtonStyle.outlined,
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _callout({
    required IconData icon,
    required String title,
    required String message,
    required bool isDark,
    List<Widget> actions = const [],
  }) {
    final theme = M3ETheme.of(context);
    return M3ECard(
      variant: M3ECardVariant.filled,
      elevation: 0,
      color: theme.colorScheme.surface,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Icon(icon, color: AppColors.primaryRed, size: 22),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.typography.emphasized.titleMedium),
                    const Gap(4),
                    Text(
                      message,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (actions.isNotEmpty) ...[
            const Gap(12),
            Wrap(spacing: 8, runSpacing: 8, children: actions),
          ],
        ],
      ),
    );
  }
}
