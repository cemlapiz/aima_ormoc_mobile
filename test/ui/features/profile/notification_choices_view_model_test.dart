import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/domain/models/notification_choices.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/view_models/notification_choices_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

NotificationChoices _choices({bool onBreak = false, bool eligibility = true}) =>
    NotificationChoices(
      groups: [
        NotificationGroupChoice(
          key: 'ELIGIBILITY',
          label: 'Eligibility reminders',
          description: '',
          enabled: eligibility,
        ),
        const NotificationGroupChoice(
          key: 'BLOOD_REQUESTS',
          label: 'Blood requests',
          description: '',
          enabled: true,
        ),
      ],
      breakUntil: onBreak ? DateTime(2026, 12, 1) : null,
    );

/// Holds the server's side: what it keeps, and what the app last sent.
class _Server {
  NotificationChoices held = _choices();
  Map<String, bool>? lastSaved;
  int saves = 0;
  Object? failWith;

  NotificationChoicesViewModel model() => NotificationChoicesViewModel(
    loadChoices: () async => held,
    saveGroups: (groups) async {
      saves++;
      lastSaved = groups;
      final failure = failWith;
      if (failure != null) throw failure;
      held = groups.entries.fold(
        held,
        (choices, entry) => choices.withGroup(entry.key, entry.value),
      );
      return held;
    },
    startBreak: (amount, unit) async => held = _choices(onBreak: true),
    endBreak: () async => held = _choices(),
  );
}

void main() {
  group('NotificationChoicesViewModel (R6.4)', () {
    test('switching a group sends the state of every group, and keeps what the server answers', () async {
      final server = _Server();
      final model = server.model();
      await model.load();

      final refusal = await model.setGroup('ELIGIBILITY', false);

      expect(refusal, isNull);
      expect(server.lastSaved, {'ELIGIBILITY': false, 'BLOOD_REQUESTS': true});
      expect(model.choices?.groups.first.enabled, isFalse);
    });

    test('a switch the server refuses is put back, with the reason', () async {
      final server = _Server();
      final model = server.model();
      await model.load();
      server.failWith = const ApiActionException('Please try later.');

      final refusal = await model.setGroup('ELIGIBILITY', false);

      expect(refusal, 'Please try later.');
      expect(model.choices?.groups.first.enabled, isTrue);
    });

    test(
      'during a break the groups cannot be changed, and nothing is sent',
      () async {
        final server = _Server()..held = _choices(onBreak: true);
        final model = server.model();
        await model.load();

        await model.setGroup('ELIGIBILITY', false);

        expect(server.saves, 0);
        expect(model.choices?.groups.first.enabled, isTrue);
      },
    );

    test(
      'a break starts and ends, and each answer replaces what is shown',
      () async {
        final server = _Server();
        final model = server.model();
        await model.load();

        await model.startBreakFor(1, BreakUnit.weeks);
        expect(model.choices?.isOnBreak, isTrue);

        await model.endBreakNow();
        expect(model.choices?.isOnBreak, isFalse);
      },
    );
  });
}
