import 'package:flutter/foundation.dart';

/// Holds a tap on a push until the home screen can act on it (R6.1, B176). A tap can arrive before anyone is signed in
/// (the app was closed), so it waits here; the home screen takes it when it opens, or is told when it is already open.
/// Several taps count as one: all they ask for is the notifications list.
class PushTapInbox extends ChangeNotifier {
  bool _pending = false;

  /// A push was tapped.
  void add() {
    _pending = true;
    notifyListeners();
  }

  /// Whether a tap is waiting; taking it clears it.
  bool take() {
    final wasPending = _pending;
    _pending = false;
    return wasPending;
  }
}
