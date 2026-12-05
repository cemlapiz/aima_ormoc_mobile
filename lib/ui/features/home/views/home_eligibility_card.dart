import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';

import 'package:material_symbols_icons/symbols.dart';

/// Opens screening guidance using the header's paired theme colors.
class HomeEligibilityCard extends StatelessWidget {
  const HomeEligibilityCard({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final headerColors = HomeHeaderColors.of(context);
    final text = M3ETheme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return M3ECard(
      variant: M3ECardVariant.filled,
      color: headerColors.bannerBackground,
      borderRadius: M3EShapes.radiusLargeIncreased,
      onPressed: onPressed,
      padding: const EdgeInsetsDirectional.all(16),
      child: Row(
        children: [
          ExcludeSemantics(
            child: Icon(
              Symbols.health_and_safety_rounded,
              color: headerColors.foreground,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeEligibilityTitle,
                  style: text.bodyLarge?.copyWith(
                    color: headerColors.lightForeground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.homeEligibilityDescription,
                  style: text.bodyMedium?.copyWith(
                    color: headerColors.supportingText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ExcludeSemantics(
            child: Icon(
              Symbols.chevron_right_rounded,
              color: headerColors.foreground,
            ),
          ),
        ],
      ),
    );
  }
}
