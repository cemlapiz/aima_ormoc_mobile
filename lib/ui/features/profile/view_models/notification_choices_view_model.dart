import 'package:flutter/foundation.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../domain/models/notification_choices.dart';

/// What the donor hears about (R6.4): switch groups of operational notices on or off, or take a break from all of them.
///
/// A switch shows its new state at once and is put back, with the reason, if the server refuses it. During a break the
/// groups are paused and cannot be changed (the web disables them the same way). One change at a time: while one is on
/// its way, another is ignored, so two quick taps cannot send the groups in an order the donor did not mean.
class NotificationChoicesViewModel extends ChangeNotifier {
  NotificationChoicesViewModel({
    required this.loadChoices,
    required this.saveGroups,
    required this.startBreak,
    required this.endBreak,
  });

  final Future<NotificationChoices> Function() loadChoices;
  final Future<NotificationChoices> Function(Map<String, bool> groups)
  saveGroups;
  final Future<NotificationChoices> Function(int amount, BreakUnit unit)
  startBreak;
  final Future<NotificationChoices> Function() endBreak;

  NotificationChoices? _choices;
  bool _isLoading = false;
  bool _failed = false;
  bool _isBusy = false;

  NotificationChoices? get choices => _choices;
  bool get isLoading => _isLoading;
  bool get failed => _failed;

  /// A change is on its way.
  bool get isBusy => _isBusy;

  Future<void> load() async {
    _isLoading = true;
    _failed = false;
    notifyListeners();
    try {
      _choices = await loadChoices();
    } on Object {
      _failed = true;
    }
    _isLoading = false;
    notifyListeners();
  }

  /// Switches one group. Returns the reason when it was refused, otherwise null.
  Future<String?> setGroup(String key, bool enabled) async {
    final current = _choices;
    if (current == null || current.isOnBreak || _isBusy) return null;

    final next = current.withGroup(key, enabled);
    _choices = next;
    return _change(
      current,
      () => saveGroups(next.groupStates),
      'Your choices could not be saved. Please try again.',
    );
  }

  /// Pauses every reminder and update for [amount] of [unit]. Returns the reason when it was refused (a number below 1,
  /// a break over a year), otherwise null.
  Future<String?> startBreakFor(int amount, BreakUnit unit) {
    final current = _choices;
    if (current == null || current.isOnBreak || _isBusy) {
      return Future.value(null);
    }
    return _change(
      current,
      () => startBreak(amount, unit),
      'The break could not be started. Please try again.',
    );
  }

  /// Ends the break early. Returns the reason when it was refused, otherwise null.
  Future<String?> endBreakNow() {
    final current = _choices;
    if (current == null || !current.isOnBreak || _isBusy) {
      return Future.value(null);
    }
    return _change(
      current,
      endBreak,
      'The break could not be ended. Please try again.',
    );
  }

  Future<String?> _change(
    NotificationChoices before,
    Future<NotificationChoices> Function() send,
    String fallback,
  ) async {
    _isBusy = true;
    notifyListeners();
    String? refusal;
    try {
      _choices = await send();
    } on ApiActionException catch (error) {
      _choices = before;
      refusal = error.message;
    } on Object {
      _choices = before;
      refusal = fallback;
    }
    _isBusy = false;
    notifyListeners();
    return refusal;
  }
}
