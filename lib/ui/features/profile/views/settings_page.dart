import 'dart:math' as math;

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

/// Gives Settings destinations a shared app bar, surface, and readable width.
final class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.body,
    this.actions = const [],
    this.canGoBack = true,
  });

  final String title;

  /// A short description of what the donor can do on this page.
  final String subtitle;
  final Widget body;

  /// Controls shown at the trailing edge of the app bar.
  final List<Widget> actions;
  final bool canGoBack;

  /// Announces a result without covering the Settings app bar.
  static void showFeedback(BuildContext context, String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  double _textHeight(
    BuildContext context,
    String text,
    TextStyle style,
    double maxWidth,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: MediaQuery.boldTextOf(context)
            ? style.copyWith(fontWeight: FontWeight.bold)
            : style,
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.localeOf(context),
    )..layout(maxWidth: maxWidth);
    final height = painter.height;
    painter.dispose();
    return height;
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final background = theme.colorScheme.surfaceContainerLowest;
    final backLabel = MaterialLocalizations.of(context).backButtonTooltip;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final titleStyle = theme.typography.emphasized.titleLarge;
    final subtitleStyle = theme.typography.baseline.bodySmall.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    const headingSpacing = 2.0;
    final heading = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: headingSpacing,
      children: [
        Text(title, style: titleStyle),
        Text(subtitle, style: subtitleStyle),
      ],
    );
    final backButton = M3EIconButton(
      variant: M3EIconButtonVariant.standard,
      semanticLabel: backLabel,
      tooltip: backLabel,
      icon: ExcludeSemantics(child: Icon(Icons.adaptive.arrow_back)),
      onPressed: canGoBack
          ? () async => Navigator.of(context).maybePop()
          : null,
    );
    return PopScope<Object?>(
      canPop: canGoBack,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) messenger?.removeCurrentSnackBar();
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final defaultHeight = const M3EAppBar.top().preferredSize.height;
          final headingWidth = math.max(
            0.0,
            constraints.maxWidth -
                MediaQuery.paddingOf(context).horizontal -
                defaultHeight -
                48 * actions.length,
          );
          final toolbarHeight =
              _textHeight(context, title, titleStyle, headingWidth) +
              _textHeight(context, subtitle, subtitleStyle, headingWidth) +
              headingSpacing +
              8;
          return Scaffold(
            backgroundColor: background,
            appBar: toolbarHeight <= defaultHeight
                ? M3EAppBar.top(
                    backgroundColor: background,
                    elevation: 0,
                    leading: backButton,
                    title: heading,
                    actions: actions,
                  )
                : AppBar(
                    backgroundColor: background,
                    elevation: 0,
                    scrolledUnderElevation: 0,
                    toolbarHeight: toolbarHeight,
                    titleSpacing: 0,
                    centerTitle: false,
                    leading: Center(child: backButton),
                    title: heading,
                    actions: actions,
                  ),
            body: SafeArea(
              top: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: body,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
