import 'dart:async';

import 'package:gap/gap.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Top Alert modal banner that drops down from the top with a green background,
/// displays a success checkmark and message, and automatically disappears within 2-3 seconds.
class TopAlert {
  static OverlayEntry? _currentEntry;
  static Timer? _dismissTimer;

  static void show(
    BuildContext context,
    String message, {
    Duration duration = const Duration(milliseconds: 2500),
    bool isSuccess = true,
  }) {
    _dismissTimer?.cancel();
    _currentEntry?.remove();
    _currentEntry = null;

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _TopAlertWidget(
        message: message,
        isSuccess: isSuccess,
        onDismiss: () {
          if (_currentEntry == entry) {
            _currentEntry?.remove();
            _currentEntry = null;
          }
        },
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);

    _dismissTimer = Timer(duration, () {
      if (_currentEntry == entry) {
        _currentEntry?.remove();
        _currentEntry = null;
      }
    });
  }
}

class _TopAlertWidget extends StatefulWidget {
  const _TopAlertWidget({
    required this.message,
    required this.isSuccess,
    required this.onDismiss,
  });

  final String message;
  final bool isSuccess;
  final VoidCallback onDismiss;

  @override
  State<_TopAlertWidget> createState() => _TopAlertWidgetState();
}

class _TopAlertWidgetState extends State<_TopAlertWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnimation;
  late final Animation<double> _fadeAnimation;
  Offset _dragOffset = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, -0.6),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final topPadding = MediaQuery.of(context).padding.top;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PositionedDirectional(
      top: topPadding + 12,
      start: 16,
      end: 16,
      child: SlideTransition(
        position: _offsetAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: GestureDetector(
            onPanUpdate: (details) =>
                setState(() => _dragOffset += details.delta),
            onPanEnd: (details) {
              final threshold = (context.size?.width ?? 320) / 3;
              if (_dragOffset.distance > threshold ||
                  details.velocity.pixelsPerSecond.distance > 800) {
                widget.onDismiss();
                return;
              }
              setState(() => _dragOffset = Offset.zero);
            },
            child: Transform.translate(
              offset: _dragOffset,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: widget.isSuccess
                      ? (isDark
                            ? const Color(0xFF0F3A1E)
                            : const Color(0xFF16A34A))
                      : const Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 18,
                      offset: Offset(0, 6),
                    ),
                  ],
                  border: Border.all(
                    color: widget.isSuccess
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFEF4444),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        widget.isSuccess
                            ? Symbols.check_circle_rounded
                            : Symbols.info_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    Gap(12),
                    Expanded(
                      child: Text(
                        widget.message,
                        style: theme.typography.emphasized.labelLarge.copyWith(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                    ),
                    Gap(8),
                    M3EIconButton(
                      variant: M3EIconButtonVariant.standard,
                      semanticLabel: 'Dismiss',
                      icon: const Icon(
                        Symbols.close_rounded,
                        color: Colors.white70,
                        size: 18,
                      ),
                      onPressed: widget.onDismiss,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
