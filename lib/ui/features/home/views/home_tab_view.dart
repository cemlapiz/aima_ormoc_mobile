import 'package:intl/intl.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_session.dart';
import '../../../../domain/models/eligibility_display.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/app_theme.dart';
import '../../eligibility/views/eligibility_view.dart';
import '../../profile/views/history_view.dart';
import 'current_visit_card.dart';
import 'home_deferral_status.dart';
import 'home_donation_recovery.dart';
import 'home_previews.dart';
import 'home_facilities.dart';
import 'home_eligibility_card.dart';
import 'home_header_background.dart';

class HomeTabView extends StatelessWidget {
  const HomeTabView({
    super.key,
    required this.header,
    required this.session,
    required this.repository,
    required this.onNavigateTab,
    required this.visitRefresh,
    required this.onRefreshAccountVerification,
    this.isDarkMode = false,
    this.isVisible = true,
    this.scrollController,
    this.onViewAllRequests,
  });

  final Widget header;
  final DonorSession session;
  final DonorRepository repository;
  final ValueChanged<int> onNavigateTab;
  final ValueNotifier<int> visitRefresh;
  final VoidCallback onRefreshAccountVerification;
  final bool isDarkMode;
  final bool isVisible;

  /// Connects the tab's scroll position to the shell navigation bar.
  final ScrollController? scrollController;

  /// Home's "View all requests" opens the All list, not the empty scoped one.
  final VoidCallback? onViewAllRequests;

  void _openEligibility(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EligibilityView(
          repository: repository,
          session: session,
          onNavigateTab: onNavigateTab,
          isDarkMode: isDarkMode,
        ),
      ),
    );
  }

  void _openHistory(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            HistoryView(repository: repository, isDarkMode: isDarkMode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    final isDeferred = session.eligibilityStatus == 'deferred';
    final deferralTheme = isDeferred
        ? theme.copyWith(
            colorScheme: colors.copyWith(
              primary: colors.secondary,
              onPrimary: colors.onSecondary,
              primaryContainer: colors.secondaryContainer,
              onPrimaryContainer: colors.onSecondaryContainer,
            ),
          )
        : null;
    final headerColors = HomeHeaderColors.fromTheme(deferralTheme ?? theme);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emblem = isDeferred ? colors.secondary : colors.tertiary;
    final onEmblem = isDeferred ? colors.onSecondary : colors.tertiaryContainer;
    final emblemContainer = isDeferred
        ? colors.secondaryContainer
        : colors.tertiaryContainer;
    final onEmblemContainer = isDeferred
        ? colors.onSecondaryContainer
        : colors.onTertiaryContainer;
    final eligibility = EligibilityDisplay.of(
      session,
      now: DateTime.now(),
      formatDate: (date) => DateFormat.yMMMd().format(date),
    );
    final upcomingDrives = repository
        .getBloodDrives()
        .where((drive) => drive.phase == 'Upcoming')
        .length;

    return ColoredBox(
      color: headerColors.background,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: M3ERefreshIndicator(
            elevation: 0,
            displacement: 20,
            onRefresh: () async {
              await repository.refresh();
              visitRefresh.value++;
              onRefreshAccountVerification();
            },
            child: ListView(
              controller: scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: [
                HomeHeaderBackground(
                  theme: deferralTheme,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      header,
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: CurrentVisitBuilder(
                          repository: repository,
                          refresh: visitRefresh,
                          builder: (context, visit) => Column(
                            children: [
                              if (visit == null) ...[
                                const SizedBox(height: 8),
                                if (eligibility.recovery case final recovery?)
                                  TickerMode(
                                    enabled: isVisible,
                                    child: HomeDonationRecovery(
                                      firstName: session.firstName,
                                      daysLeft: recovery.daysLeft,
                                      progress: recovery.progress,
                                      eligibleDate: recovery.eligibleDate,
                                      lastDonation: session.lastDonationOn,
                                    ),
                                  )
                                else
                                  HomeDeferralStatus(
                                    isDeferred: isDeferred,
                                    repository: repository,
                                    refresh: visitRefresh,
                                    fallback: Column(
                                      children: [
                                        Semantics(
                                          label:
                                              'Your blood type: ${session.bloodType}',
                                          child: ExcludeSemantics(
                                            child: M3EShapeContainer(
                                              kind: M3EShapeKind.flower,
                                              width: 184,
                                              height: 184,
                                              color: isDark
                                                  ? emblem
                                                  : emblemContainer,
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  36,
                                                ),
                                                child: Center(
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      session.bloodType,
                                                      style: text.displayMedium
                                                          ?.copyWith(
                                                            color: isDark
                                                                ? onEmblem
                                                                : onEmblemContainer,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 24),
                                        Semantics(
                                          header: true,
                                          child: Text(
                                            eligibility.isEligible
                                                ? 'You are eligible to donate!'
                                                : eligibility.headline,
                                            textAlign: TextAlign.center,
                                            style: text.headlineSmall?.copyWith(
                                              color:
                                                  headerColors.lightForeground,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          eligibility.detail,
                                          textAlign: TextAlign.center,
                                          style: text.bodyMedium?.copyWith(
                                            color: headerColors.supportingText,
                                          ),
                                        ),
                                        if (session.lastDonationOn
                                            case final lastDonation?) ...[
                                          const SizedBox(height: 8),
                                          Text(
                                            'Last donated ${DateFormat.yMMMd().format(lastDonation)}',
                                            style: text.bodyMedium?.copyWith(
                                              color:
                                                  headerColors.supportingText,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                const SizedBox(height: 20),
                                HomeEligibilityCard(
                                  onPressed: () => _openEligibility(context),
                                ),
                              ] else
                                VisitInProgressPanel(visit: visit),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLowest,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final tokens = HomeCardTheme.of(context);
                          final fontSize =
                              theme.textTheme.labelMedium!.fontSize!;
                          final labelScale =
                              MediaQuery.textScalerOf(context).scale(fontSize) /
                              fontSize;
                          final pairMinWidth =
                              tokens.statCardMinWidth * labelScale * 2 +
                              tokens.statCardsGap;
                          final width = constraints.maxWidth < pairMinWidth
                              ? constraints.maxWidth
                              : (constraints.maxWidth - tokens.statCardsGap) /
                                    2;
                          return Wrap(
                            spacing: tokens.statCardsGap,
                            runSpacing: tokens.statCardsGap,
                            children: [
                              SizedBox(
                                width: width,
                                child: _HomeStatCard(
                                  label: 'Total donations',
                                  value: '${session.totalDonations}',
                                  onPressed: () => _openHistory(context),
                                ),
                              ),
                              SizedBox(
                                width: width,
                                child: _HomeStatCard(
                                  label: 'Upcoming drives',
                                  value:
                                      repository.drivesStatus ==
                                              DirectoryStatus.ready ||
                                          repository.getBloodDrives().isNotEmpty
                                      ? '$upcomingDrives'
                                      : '—',
                                  onPressed: () => onNavigateTab(2),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      HomeRequestsPreview(
                        repository: repository,
                        donorBloodType: session.bloodType,
                        refresh: visitRefresh,
                        isDarkMode: isDarkMode,
                        onViewAll: onViewAllRequests ?? () => onNavigateTab(1),
                      ),
                      const SizedBox(height: 24),
                      HomeDrivesPreview(
                        repository: repository,
                        isDarkMode: isDarkMode,
                        onViewAll: () => onNavigateTab(2),
                      ),
                      const SizedBox(height: 24),
                      HomeFacilities(repository: repository),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeStatCard extends StatelessWidget {
  const _HomeStatCard({
    required this.label,
    required this.value,
    required this.onPressed,
  });

  final String label;
  final String value;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final tokens = HomeCardTheme.of(context);
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: theme.colorScheme.surface,
      borderRadius: M3EShapes.radiusLargeIncreased,
      padding: tokens.statCardPadding,
      onPressed: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: tokens.statLabelValueGap),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
