import 'package:flutter/semantics.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../theme/home_card_theme.dart';
import '../../../core/app_theme.dart';

import 'package:material_symbols_icons/symbols.dart';

/// The single, focusable visit banner, using the seed-generated theme roles.
class VisitCardAction extends StatelessWidget {
  const VisitCardAction({
    super.key,
    required this.label,
    required this.supporting,
    required this.onPressed,
  });

  final String label;
  final String supporting;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = HomeHeaderColors.of(context);
    return Semantics(
      button: true,
      sortKey: const OrdinalSortKey(1),
      child: M3ECard(
        onPressed: onPressed,
        semanticLabel: label,
        variant: M3ECardVariant.filled,
        color: colors.bannerBackground,
        borderRadius: M3EShapes.radiusLargeIncreased,
        padding: HomeCardTheme.of(context).actionPadding,
        animationDuration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : null,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: HomeCardTheme.of(context).actionExtent,
          ),
          child: Row(
            children: [
              ExcludeSemantics(
                child: M3EShapeContainer(
                  kind: M3EShapeKind.puffyDiamond,
                  width: theme.spacing.xl,
                  height: theme.spacing.xl,
                  color: colors.bannerForeground,
                ),
              ),
              SizedBox(width: theme.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.lightForeground,
                      ),
                    ),
                    Text(
                      supporting,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.supportingText,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: theme.spacing.sm),
              ExcludeSemantics(
                child: Icon(
                  Symbols.chevron_right_rounded,
                  color: colors.bannerForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
