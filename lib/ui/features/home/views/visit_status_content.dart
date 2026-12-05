import 'package:flutter/semantics.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/app_theme.dart';
import '../view_models/visit_presentation.dart';

/// Displays only the title and instructions supplied by the current-visit API.
class VisitStatusContent extends StatelessWidget {
  const VisitStatusContent({super.key, required this.visit});

  final VisitPresentation visit;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = HomeHeaderColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          liveRegion: true,
          sortKey: const OrdinalSortKey(0),
          child: Text(
            visit.status,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colors.lightForeground,
            ),
          ),
        ),
        SizedBox(height: theme.spacing.sm),
        Text(
          visit.instruction,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.supportingText,
          ),
        ),
      ],
    );
  }
}
