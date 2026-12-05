import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// Shows an empty request list with one optional action.
class RequestEmptyState extends StatelessWidget {
  const RequestEmptyState({
    super.key,
    required this.message,
    this.icon = Symbols.inbox_rounded,
    this.action,
  });

  final String message;
  final IconData icon;
  final ({String label, VoidCallback onPressed})? action;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Padding(
      padding: EdgeInsets.all(theme.spacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: Icon(
              icon,
              size: theme.spacing.xxl,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: theme.spacing.md),
          Semantics(
            liveRegion: true,
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          if (action case final action?) ...[
            SizedBox(height: theme.spacing.sm),
            M3EButton(
              style: M3EButtonStyle.text,
              onPressed: action.onPressed,
              child: Text(action.label, textAlign: TextAlign.center),
            ),
          ],
        ],
      ),
    );
  }
}
