import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../view_models/visit_presentation.dart';

import 'package:material_symbols_icons/symbols.dart';

/// Shows only events staff have actually recorded for this visit.
class VisitUpdatesSheet extends StatelessWidget {
  const VisitUpdatesSheet({super.key, required this.visit});

  final VisitPresentation visit;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final text = theme.textTheme;
    final stages = visit.stages;
    final timeline = TimelineTileBuilder(
      itemCount: stages.length,
      // Node at the start edge; the default 0.5 splits the row in half.
      nodePositionBuilder: (_, _) => 0,
      contentsBuilder: (_, index) => Padding(
        padding: EdgeInsetsDirectional.only(
          start: tokens.spaceMedium,
          bottom: tokens.spaceLarge,
        ),
        child: _VisitStage(stage: stages[index]),
      ),
      indicatorBuilder: (_, _) => Indicator.widget(
        size: 24,
        child: ExcludeSemantics(
          child: Icon(
            Symbols.check_circle_rounded,
            fill: 1,
            size: 24,
            color: theme.colorScheme.tertiary,
          ),
        ),
      ),
      startConnectorBuilder: (_, index) => index == 0
          ? null
          : SolidLineConnector(
              color: theme.colorScheme.outlineVariant,
              thickness: 1,
            ),
      endConnectorBuilder: (_, index) => index == stages.length - 1
          ? null
          : SolidLineConnector(
              color: theme.colorScheme.outlineVariant,
              thickness: 1,
            ),
    );
    return SafeArea(
      top: false,
      child: Padding(
        padding: tokens.cardPadding,
        child: CustomScrollView(
          shrinkWrap: true,
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(l10n.visitUpdatesTitle, style: text.titleLarge),
                  ),
                  SizedBox(height: tokens.spaceSmall),
                  Text(l10n.visitUpdatesDescription, style: text.bodyMedium),
                  SizedBox(height: tokens.spaceLarge),
                  if (stages.isEmpty)
                    Text(l10n.visitUpdatesEmpty, style: text.bodyMedium),
                ],
              ),
            ),
            SliverList.builder(
              itemCount: timeline.itemCount,
              itemBuilder: timeline.build,
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitStage extends StatelessWidget {
  const _VisitStage({required this.stage});

  final VisitStagePresentation stage;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(stage.description, style: theme.typography.emphasized.bodyLarge),
        SizedBox(height: HomeCardTheme.of(context).spaceSmall),
        Text(stage.recordedAt, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
