import 'package:aima_ormoc_mobile/core/push/push_tap_inbox.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PushTapInbox (R6.1, B176)', () {
    test('a tap that arrives before the home screen is open is held for it, and taken once', () {
      final inbox = PushTapInbox()..add();

      expect(inbox.take(), isTrue);
      expect(inbox.take(), isFalse);
    });

    test('several taps before the screen takes them are one, and a tap with the screen open tells it', () {
      final inbox = PushTapInbox()
        ..add()
        ..add();
      var told = 0;
      inbox.addListener(() => told++);

      expect(inbox.take(), isTrue);
      expect(inbox.take(), isFalse);

      inbox.add();
      expect(told, 1);
      expect(inbox.take(), isTrue);
    });
  });
}
