import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/app_theme.dart';
import '../view_models/visit_presentation.dart';
import 'visit_card_action.dart';
import 'visit_status_content.dart';
import 'visit_updates_sheet.dart';

import 'package:material_symbols_icons/symbols.dart';

/// The active visit: reference shape, API title/description, and one updates action.
class VisitInProgressPanel extends StatelessWidget {
  const VisitInProgressPanel({super.key, required this.visit});

  final VisitPresentation visit;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _VisitEmblem(),
        SizedBox(height: theme.spacing.xl),
        VisitStatusContent(visit: visit),
        SizedBox(height: theme.spacing.xxl),
        VisitCardAction(
          label: l10n.visitUpdatesTitle,
          supporting: l10n.visitUpdatesCount(visit.stages.length),
          onPressed: () async {
            await M3EBottomSheet.show<void>(
              context,
              showDragHandle: true,
              builder: (_) => VisitUpdatesSheet(visit: visit),
            );
          },
        ),
      ],
    );
  }
}

class _VisitEmblem extends StatefulWidget {
  const _VisitEmblem();

  @override
  State<_VisitEmblem> createState() => _VisitEmblemState();
}

class _VisitEmblemState extends State<_VisitEmblem>
    with SingleTickerProviderStateMixin {
  static const _original = M3EShapeKind.puffyDiamond;

  late final AnimationController _progress;
  M3EShapeKind _shape = _original;
  Morph _morph = Morph(_original.polygon, _original.polygon);

  @override
  void initState() {
    super.initState();
    _progress = AnimationController.unbounded(vsync: this, value: 1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _progress.value = 1;
  }

  void _changeShape() {
    final shapes = M3EShapeKind.values;
    _animateTo(shapes[(_shape.index + 1) % shapes.length]);
  }

  void _resetShape() => _animateTo(_original);

  void _animateTo(M3EShapeKind next) {
    // Finish an interrupted morph before starting the next catalog shape.
    _progress.value = 1;
    if (next == _shape) return;
    setState(() {
      _morph = Morph(_shape.polygon, next.polygon);
      _shape = next;
    });
    if (MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    _progress.value = 0;
    unawaited(
      _progress.animateWith(
        SpringSimulation(
          M3EMotion.expressiveSpatialDefault.toDescription(),
          0,
          1,
          0,
          snapToEnd: true,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dimensions = HomeCardTheme.of(context);
    final colors = HomeHeaderColors.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(label: l10n.visitResetShape): _resetShape,
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.escape): _resetShape,
        },
        child: GestureDetector(
          onDoubleTap: _resetShape,
          excludeFromSemantics: true,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final extent = math.min(
                constraints.maxWidth,
                dimensions.visitGraphicExtent,
              );
              return Center(
                child: Tooltip(
                  message: l10n.visitShapeHint,
                  excludeFromSemantics: true,
                  child: M3ETappable(
                    semanticLabel: l10n.visitChangeShape,
                    excludeSemantics: true,
                    onTap: _changeShape,
                    builder: (context, state) => M3EFocusRing(
                      focused: state.focused,
                      radius: dimensions.cardRadius,
                      color: colors.foreground,
                      child: RepaintBoundary(
                        child: ClipPath(
                          clipper: _VisitEmblemClipper(_morph, _progress),
                          child: ColoredBox(
                            color: Color.alphaBlend(
                              colors.background.withValues(
                                alpha: state.opacity,
                              ),
                              colors.foreground,
                            ),
                            child: SizedBox.square(
                              dimension: extent,
                              child: Icon(
                                Symbols.emoji_emotions_rounded,
                                size: dimensions.visitIconExtent,
                                color: colors.background,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _VisitEmblemClipper extends CustomClipper<Path> {
  _VisitEmblemClipper(this.morph, this.progress) : super(reclip: progress);

  final Morph morph;
  final Animation<double> progress;

  @override
  Path getClip(Size size) {
    if (size.isEmpty) return Path();
    final path = morph.toPath(progress: progress.value);
    final bounds = path.getBounds();
    if (bounds.isEmpty) return Path();
    final scale = math.min(
      size.width / bounds.width,
      size.height / bounds.height,
    );
    final transform = Matrix4.identity()
      ..translateByDouble(size.width / 2, size.height / 2, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1)
      ..translateByDouble(-bounds.center.dx, -bounds.center.dy, 0, 1);
    return path.transform(transform.storage);
  }

  @override
  bool shouldReclip(_VisitEmblemClipper oldClipper) =>
      oldClipper.morph != morph || oldClipper.progress != progress;
}
