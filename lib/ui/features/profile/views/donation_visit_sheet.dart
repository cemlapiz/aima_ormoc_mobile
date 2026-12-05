import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../theme/request_detail_theme.dart';

IconData? _outcomeIcon(String? outcome, String? statusLabel) =>
    switch ((outcome ?? statusLabel ?? '').toLowerCase()) {
      'donated' => Symbols.check_rounded,
      'deferred' => Symbols.pause_rounded,
      'cancelled' => Symbols.close_rounded,
      _ => null,
    };

/// The recorded details and procedural timeline for one completed donation visit.
class DonationVisitSheet extends StatelessWidget {
  const DonationVisitSheet({super.key, required this.record});

  final DonationHistoryRecord record;

  static void show(
    BuildContext context, {
    required DonationHistoryRecord record,
  }) {
    M3EBottomSheet.show<void>(
      context,
      showDragHandle: true,
      builder: (context) => DonationVisitSheet(record: record),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final dateFormat = DateFormat('MMM d, yyyy');
    final timeFormat = DateFormat('h:mm a');
    final isDonation = record.outcome == 'donated';
    final outcome =
        record.statusLabel ??
        (isDonation ? 'Donated' : 'This visit did not result in a donation.');

    return M3ECard(
      color: colors.surface,
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _VisitHero(
                record: record,
                isDonation: isDonation,
                outcome: outcome,
                dateLabel: dateFormat.formatOrmoc(record.donationDate),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  theme.spacing.xl,
                  theme.spacing.lg,
                  theme.spacing.xl,
                  theme.spacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Visit timeline',
                      textAlign: TextAlign.start,
                      style: theme.textTheme.titleMedium,
                    ),
                    Gap(theme.spacing.sm),
                    FixedTimeline.tileBuilder(
                      theme: TimelineThemeData(
                        color: colors.outlineVariant,
                        nodePosition: 0,
                        indicatorTheme: const IndicatorThemeData(size: 24),
                        connectorTheme: const ConnectorThemeData(space: 24),
                      ),
                      builder: TimelineTileBuilder.connected(
                        itemCount: record.stages.length,
                        indicatorBuilder: (_, _) => Indicator.widget(
                          child: ExcludeSemantics(
                            child: Icon(
                              Symbols.check_circle_rounded,
                              fill: 1,
                              size: 24,
                              color: colors.tertiary,
                            ),
                          ),
                        ),
                        firstConnectorBuilder: (_) => Connector.transparent(),
                        lastConnectorBuilder: (_) => Connector.transparent(),
                        connectorBuilder: (_, _, _) =>
                            Connector.solidLine(color: colors.outlineVariant),
                        contentsBuilder: (_, index) {
                          final stage = record.stages[index];
                          return Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: theme.spacing.sm,
                              bottom: theme.spacing.md,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  stage.stageName,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                if (stage.description != stage.stageName) ...[
                                  Gap(theme.spacing.xs),
                                  Text(
                                    stage.description,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                                Gap(theme.spacing.xs),
                                Text(
                                  timeFormat.formatOrmoc(stage.occurredAt),
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Decorative shapes sit behind the hero content and never take a tap.
final class _HeroPattern extends StatelessWidget {
  const _HeroPattern();

  @override
  Widget build(BuildContext context) {
    final color = RequestDetailTheme.of(context).pattern;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final extent = constraints.maxWidth * .36;
            return Stack(
              children: [
                PositionedDirectional(
                  top: -extent * .56,
                  end: -extent * .65,
                  child: M3EShapeContainer.clover4Leaf(
                    width: extent * 1.8,
                    height: extent * 1.8,
                    color: color,
                  ),
                ),
                PositionedDirectional(
                  bottom: -extent * .50,
                  start: -extent * .22,
                  child: M3EShapeContainer.circle(
                    width: extent,
                    height: extent,
                    color: color,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

final class _VisitHero extends StatelessWidget {
  const _VisitHero({
    required this.record,
    required this.isDonation,
    required this.outcome,
    required this.dateLabel,
  });

  final DonationHistoryRecord record;
  final bool isDonation;
  final String outcome;
  final String dateLabel;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final hero = RequestDetailTheme.of(context);
    final outcomeIcon = _outcomeIcon(record.outcome, record.statusLabel);
    final metaStyle = theme.textTheme.labelSmall?.copyWith(
      color: hero.foreground,
    );

    return Material(
      color: hero.background,
      child: Stack(
        children: [
          const Positioned.fill(child: _HeroPattern()),
          Padding(
            padding: hero.heroPadding,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('ID ${record.id}', style: metaStyle),
                    Text(dateLabel, style: metaStyle),
                  ],
                ),
                if (isDonation) ...[
                  Gap(theme.spacing.md),
                  Semantics(
                    label:
                        'Blood group '
                        '${record.bloodGroup?.label ?? 'not recorded'}',
                    child: ExcludeSemantics(
                      child: M3EShapeContainer.cookie4Sided(
                        width: hero.bloodGroupExtent,
                        height: hero.bloodGroupExtent,
                        color: hero.bloodGroupSurface,
                        child: Center(
                          child: Text(
                            record.bloodGroup?.label ?? '?',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: hero.onBloodGroupSurface,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                Gap(theme.spacing.xl),
                Semantics(
                  header: true,
                  child: Text.rich(
                    TextSpan(
                      style: hero
                          .emphasizedTitle(theme)
                          ?.copyWith(color: hero.foreground),
                      children: [
                        if (outcomeIcon != null) ...[
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: ExcludeSemantics(
                              child: M3EShapeContainer.flower(
                                width: theme.spacing.xl,
                                height: theme.spacing.xl,
                                color: theme.colorScheme.tertiaryContainer,
                                child: Center(
                                  child: Icon(
                                    outcomeIcon,
                                    fill: 1,
                                    size: 14,
                                    color:
                                        theme.colorScheme.onTertiaryContainer,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const TextSpan(text: ' '),
                        ],
                        TextSpan(text: outcome),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Gap(theme.spacing.xs),
                Text(
                  record.facilityName,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: hero.foreground,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
