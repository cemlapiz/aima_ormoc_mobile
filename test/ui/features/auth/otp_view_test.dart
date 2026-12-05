import 'package:aima_ormoc_mobile/ui/core/app_localization.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/auth/views/otp_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

/// The code screen as the app builds it, on a phone-sized screen. [sent] collects the codes the donor submits.
Future<void> _pump(WidgetTester tester, {List<String>? sent}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.625;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    M3EMaterialApp(
      data: buildAppTheme(isDark: false),
      theme: buildMaterialTheme(isDark: false),
      localizationsDelegates: appLocalizationsDelegates,
      dynamicColoring: false,
      home: OtpView(onVerify: (code) => sent?.add(code), onCancel: () {}),
    ),
  );
  await tester.pump();
}

/// What the six boxes hold, left to right.
List<String> _boxes(WidgetTester tester) => [
  for (final field in tester.widgetList<TextField>(find.byType(TextField)))
    field.controller!.text,
];

void main() {
  testWidgets(
    'the six verification code boxes build under the app\'s own localization setup (R1.13)',
    (tester) async {
      // The boxes once built as grey bars the height of the screen, because a plain Flutter text field found no
      // localizations under the expressive wrapper and failed (a release build hides the error).
      await _pump(tester);

      expect(tester.takeException(), isNull);
      final boxes = find.byType(TextField);
      expect(boxes, findsNWidgets(6));
      for (final box in boxes.evaluate()) {
        final size = tester.getSize(find.byWidget(box.widget));
        expect(size.width, 45);
        expect(size.height, lessThan(100));
      }
    },
  );

  testWidgets(
    'each box leaves room for its digit, so none is cut off at the side (R1.13)',
    (tester) async {
      await _pump(tester);

      // A large digit is about 14 logical pixels wide. The field's usual side padding once left 13 in a box this size,
      // so the digit scrolled sideways and showed cut off.
      for (final editable in tester.widgetList(find.byType(EditableText))) {
        expect(
          tester.getSize(find.byWidget(editable)).width,
          greaterThanOrEqualTo(30),
        );
      }
    },
  );

  testWidgets(
    'a code pasted into a box fills all six and is sent once, without tapping the button (R1.13)',
    (tester) async {
      final sent = <String>[];
      await _pump(tester, sent: sent);

      // Pasted into the third box, with the space it was copied with.
      await tester.enterText(find.byType(TextField).at(2), '482 913');
      await tester.pump();

      expect(_boxes(tester), ['4', '8', '2', '9', '1', '3']);
      expect(sent, ['482913']);
    },
  );

  testWidgets(
    'typing a digit moves on to the next box, and typing over a digit replaces it (R1.13)',
    (tester) async {
      await _pump(tester);
      final first = find.byType(TextField).at(0);

      await tester.enterText(first, '4');
      await tester.pump();
      await tester.enterText(first, '47');
      await tester.pump();

      expect(_boxes(tester).first, '7');
      expect(_boxes(tester).skip(1), everyElement(''));

      // Only digits are accepted.
      await tester.enterText(find.byType(TextField).at(1), 'x');
      await tester.pump();
      expect(_boxes(tester)[1], '');
    },
  );

  testWidgets(
    'the last digit typed sends the code at once, and an unfinished code sends nothing (R1.13)',
    (tester) async {
      final sent = <String>[];
      await _pump(tester, sent: sent);
      final boxes = find.byType(TextField);

      for (final (index, digit) in ['4', '8', '2', '9', '1'].indexed) {
        await tester.enterText(boxes.at(index), digit);
        await tester.pump();
      }
      expect(sent, isEmpty);

      await tester.enterText(boxes.at(5), '3');
      await tester.pump();

      expect(sent, ['482913']);
    },
  );

  testWidgets(
    'part of a code pasted fills from its box and sends nothing (R1.13)',
    (tester) async {
      final sent = <String>[];
      await _pump(tester, sent: sent);

      await tester.enterText(find.byType(TextField).at(0), '4829');
      await tester.pump();

      expect(_boxes(tester), ['4', '8', '2', '9', '', '']);
      expect(sent, isEmpty);
    },
  );
}
