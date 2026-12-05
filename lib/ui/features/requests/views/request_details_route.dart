import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

/// Slides request details in from the trailing edge and reverses on Back.
class RequestDetailsRoute extends PageRouteBuilder<void> {
  factory RequestDetailsRoute({
    required BuildContext context,
    required Widget page,
  }) => RequestDetailsRoute._(
    page: page,
    reducedMotion:
        MediaQuery.disableAnimationsOf(context) ||
        View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion,
    begin: Directionality.of(context) == TextDirection.rtl
        ? const Offset(-1, 0)
        : const Offset(1, 0),
  );

  RequestDetailsRoute._({
    required Widget page,
    required bool reducedMotion,
    required Offset begin,
  }) : super(
         transitionDuration: reducedMotion ? Duration.zero : M3EMotion.medium2,
         reverseTransitionDuration: reducedMotion
             ? Duration.zero
             : M3EMotion.medium1,
         pageBuilder: (context, animation, secondaryAnimation) =>
             ProviderScope(child: page),
         transitionsBuilder: (context, animation, secondaryAnimation, child) =>
             reducedMotion
             ? child
             : SlideTransition(
                 position: animation.drive(
                   Tween<Offset>(
                     begin: begin,
                     end: Offset.zero,
                   ).chain(CurveTween(curve: M3EMotion.standard)),
                 ),
                 child: child,
               ),
       );
}
