import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../../../../theme/home_card_theme.dart';
import '../../../core/app_theme.dart';

/// Reserves a card's natural layout and delays its decorative placeholders.
class HomeCardSkeleton extends StatefulWidget {
  const HomeCardSkeleton.facility({super.key, required this.label})
    : _visit = false;
  const HomeCardSkeleton.visit({super.key, required this.label})
    : _visit = true;

  final String label;
  final bool _visit;

  @override
  State<HomeCardSkeleton> createState() => _HomeCardSkeletonState();
}

class _HomeCardSkeletonState extends State<HomeCardSkeleton> {
  Timer? _delay;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _delay ??= Timer(HomeCardTheme.of(context).skeletonDelay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  void dispose() {
    _delay?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    final header = HomeHeaderColors.of(context);
    final surface = widget._visit ? header.background : tokens.facilitySurface;
    final placeholder = widget._visit
        ? header.foreground
        : tokens.facilityIllustration;
    return Semantics(
      label: widget.label,
      liveRegion: true,
      child: ExcludeSemantics(
        child: Opacity(
          opacity: _visible ? 1 : 0,
          child: M3ECard(
            variant: M3ECardVariant.filled,
            color: surface,
            borderRadius: tokens.cardRadius,
            padding: tokens.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: tokens.spaceLarge),
                LayoutBuilder(
                  builder: (_, constraints) => Center(
                    child: M3EShapeContainer(
                      kind: widget._visit
                          ? M3EShapeKind.puffyDiamond
                          : M3EShapeKind.circle,
                      width: math.min(
                        constraints.maxWidth,
                        widget._visit
                            ? tokens.visitGraphicExtent
                            : tokens.graphicExtent,
                      ),
                      height: math.min(
                        constraints.maxWidth,
                        widget._visit
                            ? tokens.visitGraphicExtent
                            : tokens.graphicExtent,
                      ),
                      color: placeholder,
                    ),
                  ),
                ),
                SizedBox(height: tokens.spaceLarge),
                _PlaceholderLine(color: placeholder),
                SizedBox(height: tokens.spaceMedium),
                FractionallySizedBox(
                  widthFactor: .8,
                  child: _PlaceholderLine(color: placeholder),
                ),
                SizedBox(height: tokens.spaceMedium),
                FractionallySizedBox(
                  widthFactor: .6,
                  child: _PlaceholderLine(color: placeholder),
                ),
                SizedBox(height: tokens.spaceLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceholderLine extends StatelessWidget {
  const _PlaceholderLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    return SizedBox(
      height: tokens.spaceLarge,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: tokens.cardRadius,
        ),
      ),
    );
  }
}
