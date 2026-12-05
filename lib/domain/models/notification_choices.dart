/// One group of operational notices the donor can switch off (R6.4), in the server's words.
class NotificationGroupChoice {
  const NotificationGroupChoice({
    required this.key,
    required this.label,
    required this.description,
    required this.enabled,
  });

  final String key;
  final String label;
  final String description;
  final bool enabled;

  NotificationGroupChoice copyWith({bool? enabled}) => NotificationGroupChoice(
    key: key,
    label: label,
    description: description,
    enabled: enabled ?? this.enabled,
  );
}

/// The unit a break is counted in (R6.4): the donor chooses a number and one of these, as the web's dialog offers. The
/// server holds the rules about length (at least 1, up to a year); the words and the suggestion are the app's own.
enum BreakUnit {
  days('Days', 'days'),
  weeks('Weeks', 'weeks'),
  months('Months', 'months');

  const BreakUnit(this.label, this.wireName);

  /// What the donor reads.
  final String label;

  /// What the server is sent.
  final String wireName;
}

/// What a break sheet suggests: six months (owner, 2026-11-15), the same as the web's dialog.
const defaultBreakAmount = 6;
const defaultBreakUnit = BreakUnit.months;

/// What the donor hears about (R6.4): the groups they can switch off, and the break if one is running. The same choices
/// as the web's Account, Notifications page.
class NotificationChoices {
  const NotificationChoices({required this.groups, required this.breakUntil});

  final List<NotificationGroupChoice> groups;

  /// When the running break ends; null when there is none.
  final DateTime? breakUntil;

  /// A break pauses every reminder and update, and the group choices cannot be changed until it ends.
  bool get isOnBreak => breakUntil != null;

  /// These choices with one group switched.
  NotificationChoices withGroup(String key, bool enabled) =>
      NotificationChoices(
        groups: [
          for (final group in groups)
            group.key == key ? group.copyWith(enabled: enabled) : group,
        ],
        breakUntil: breakUntil,
      );

  /// Every group's state by key: what the app sends, so the server sees the whole setting.
  Map<String, bool> get groupStates => {
    for (final group in groups) group.key: group.enabled,
  };
}
