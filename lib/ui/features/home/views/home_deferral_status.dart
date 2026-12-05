import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import '../view_models/home_deferral_provider.dart';

/// Shows a Home panel for a deferral type confirmed by the eligibility API.
class HomeDeferralStatus extends ConsumerStatefulWidget {
  const HomeDeferralStatus({
    super.key,
    required this.isDeferred,
    required this.repository,
    required this.refresh,
    required this.fallback,
  });

  final bool isDeferred;
  final DonorRepository repository;
  final ValueListenable<int> refresh;
  final Widget fallback;

  @override
  ConsumerState<HomeDeferralStatus> createState() => _HomeDeferralStatusState();
}

class _HomeDeferralStatusState extends ConsumerState<HomeDeferralStatus> {
  @override
  void initState() {
    super.initState();
    widget.refresh.addListener(_reload);
  }

  @override
  void didUpdateWidget(covariant HomeDeferralStatus oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refresh != widget.refresh) {
      oldWidget.refresh.removeListener(_reload);
      widget.refresh.addListener(_reload);
    }
  }

  @override
  void dispose() {
    widget.refresh.removeListener(_reload);
    super.dispose();
  }

  // Invalidating keeps the last confirmed panel on screen while the API is read again.
  void _reload() {
    if (widget.isDeferred) {
      ref.invalidate(homeDeferralTypeProvider(widget.repository));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isDeferred) return widget.fallback;

    final confirmed = ref.watch(homeDeferralTypeProvider(widget.repository));
    final l10n = AppLocalizations.of(context)!;
    return switch (confirmed.value) {
      'INDEFINITE' => _DeferralPanel(
        shape: M3EShapeKind.bun,
        icon: Symbols.pause_circle_rounded,
        title: l10n.homeIndefiniteDeferralTitle,
        description: l10n.homeIndefiniteDeferralDescription,
      ),
      'PERMANENT' => _DeferralPanel(
        shape: M3EShapeKind.puffyDiamond,
        icon: Symbols.heart_smile_rounded,
        title: l10n.homePermanentDeferralTitle,
        description: l10n.homePermanentDeferralDescription,
      ),
      _ => widget.fallback,
    };
  }
}

class _DeferralPanel extends StatelessWidget {
  const _DeferralPanel({
    required this.shape,
    required this.icon,
    required this.title,
    required this.description,
  });

  final M3EShapeKind shape;
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final header = HomeHeaderColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        ExcludeSemantics(
          child: M3EShapeContainer(
            kind: shape,
            width: 184,
            height: 184,
            color: isDark ? colors.primary : colors.primaryContainer,
            child: Center(
              child: Icon(
                icon,
                fill: 1,
                size: 32,
                color: isDark ? colors.onPrimary : colors.onPrimaryContainer,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: header.lightForeground,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: header.supportingText,
          ),
        ),
      ],
    );
  }
}
