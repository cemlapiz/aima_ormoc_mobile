import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import 'drive_info_row.dart';

/// Displays the drive's phase with an icon and label.
final class DriveStatusLabel extends StatelessWidget {
  const DriveStatusLabel({
    super.key,
    required this.isOngoing,
    this.compact = true,
    this.foregroundColor,
  });

  final bool isOngoing;
  final bool compact;

  /// Overrides the label color on a surface that inverts the primary pair.
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final foreground = foregroundColor ?? (isOngoing ? colors.primary : null);
    final label = isOngoing
        ? l10n.driveStatusOngoing
        : l10n.driveStatusUpcoming;
    if (!compact) {
      return DriveInfoRow(
        icon: isOngoing
            ? Symbols.event_available_rounded
            : Symbols.event_upcoming_rounded,
        title: label,
        foregroundColor: foreground,
      );
    }

    final compactColor = foreground ?? colors.onSurfaceVariant;
    final text = Text(
      label,
      style: theme.textTheme.labelLarge?.copyWith(color: compactColor),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: Icon(
            isOngoing
                ? Symbols.event_available_rounded
                : Symbols.schedule_rounded,
            size: 16,
            color: compactColor,
          ),
        ),
        SizedBox(width: theme.spacing.xs),
        Flexible(child: text),
      ],
    );
  }
}
