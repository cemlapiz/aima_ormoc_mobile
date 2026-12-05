import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a drive fact with a decorative leading icon.
final class DriveInfoRow extends StatelessWidget {
  const DriveInfoRow({
    super.key,
    required this.icon,
    required this.title,
    this.emphasized = false,
    this.foregroundColor,
    this.action,
  });

  final IconData icon;
  final String title;
  final bool emphasized;

  /// Overrides the colors of the label and leading icon.
  final Color? foregroundColor;

  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final label = Text(
      title,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.fade,
      style:
          (emphasized
                  ? theme.typography.emphasized.bodyMedium
                  : theme.typography.baseline.bodyMedium)
              .copyWith(color: foregroundColor ?? theme.colorScheme.onSurface),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Icon(
            icon,
            color: foregroundColor ?? theme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(width: theme.spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [label, ?action],
          ),
        ),
      ],
    );
  }
}
