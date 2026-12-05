import 'dart:async';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

/// Keeps recoverable errors and retry actions in the affected region.
class HomeRequestsFeedback extends StatelessWidget {
  const HomeRequestsFeedback({
    super.key,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Semantics(
      liveRegion: true,
      child: M3ECard(
        variant: M3ECardVariant.filled,
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            M3EButton(
              style: M3EButtonStyle.text,
              onPressed: onAction,
              child: Text(actionLabel),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reserves the request rows immediately and reveals placeholders after a delay.
class HomeRequestsSkeleton extends StatefulWidget {
  const HomeRequestsSkeleton({super.key, this.label});

  final String? label;

  @override
  State<HomeRequestsSkeleton> createState() => _HomeRequestsSkeletonState();
}

class _HomeRequestsSkeletonState extends State<HomeRequestsSkeleton> {
  Timer? _delay;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _delay = Timer(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  void dispose() {
    _delay?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: widget.label ?? AppLocalizations.of(context)!.homeRequestsLoading,
    liveRegion: true,
    child: ExcludeSemantics(
      child: Opacity(
        opacity: _visible ? 1 : 0,
        child: const Column(
          children: [
            _RequestPlaceholder(),
            SizedBox(height: 4),
            _RequestPlaceholder(),
            SizedBox(height: 4),
            _RequestPlaceholder(),
          ],
        ),
      ),
    ),
  );
}

class _RequestPlaceholder extends StatelessWidget {
  const _RequestPlaceholder();

  @override
  Widget build(BuildContext context) => M3ECard(
    variant: M3ECardVariant.filled,
    padding: const EdgeInsetsDirectional.all(16),
    child: Row(
      children: [
        const _PlaceholderBlock(width: 48, height: 48),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PlaceholderBlock(height: 16),
              const SizedBox(height: 8),
              const FractionallySizedBox(
                widthFactor: .65,
                child: _PlaceholderBlock(height: 12),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PlaceholderBlock extends StatelessWidget {
  const _PlaceholderBlock({this.width, required this.height});

  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width ?? double.infinity,
    height: height,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: M3ETheme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );
}
