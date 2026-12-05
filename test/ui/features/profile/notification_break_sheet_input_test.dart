import 'package:aima_ormoc_mobile/domain/models/notification_choices.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/views/notification_break_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

/// What the sheet sent, as (amount, unit), in order.
typedef _Sent = List<(int, BreakUnit)>;

/// The sheet as the settings page opens it, answering every start as accepted (R6.4, B140).
Future<_Sent> _open(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 700);
  addTearDown(tester.view.reset);

  final sent = <(int, BreakUnit)>[];
  await tester.pumpWidget(
    M3EMaterialApp(
      data: buildAppTheme(),
      theme: buildMaterialTheme(),
      dynamicColoring: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: ElevatedButton(
              onPressed: () => showModalBottomSheet<bool>(
                context: context,
                isScrollControlled: true,
                builder: (_) => NotificationBreakSheet(
                  onStart: (amount, unit) async {
                    sent.add((amount, unit));
                    return null;
                  },
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
  return sent;
}

void main() {
  group('The break sheet\'s number (R6.4, B140)', () {
    testWidgets(
      'suggests six months, and starts that when the donor just confirms',
      (tester) async {
        final sent = await _open(tester);

        await tester.tap(find.text('Start break'));
        await tester.pumpAndSettle();

        expect(sent, [(defaultBreakAmount, defaultBreakUnit)]);
        // The sheet closes once the break has started.
        expect(find.text('Start break'), findsNothing);
      },
    );

    testWidgets('takes only digits, so a number cannot be anything else', (
      tester,
    ) async {
      final sent = await _open(tester);
      final field = find.byType(EditableText);
      String typed() => tester.widget<EditableText>(field).controller.text;

      // Typed one key at a time, as a donor would: a dot or a letter is refused and the digits stay.
      await tester.enterText(field, '1');
      await tester.enterText(field, '1.');
      expect(typed(), '1');
      await tester.enterText(field, '1x');
      expect(typed(), '1');
      await tester.enterText(field, '15');
      await tester.tap(find.text('Start break'));
      await tester.pumpAndSettle();

      expect(sent, [(15, BreakUnit.months)]);
    });

    testWidgets('sends nothing for an empty number, and says what is missing', (
      tester,
    ) async {
      final sent = await _open(tester);

      await tester.enterText(find.byType(EditableText), '');
      await tester.tap(find.text('Start break'));
      await tester.pumpAndSettle();

      expect(sent, isEmpty);
      expect(find.text('Enter a whole number of 1 or more.'), findsOneWidget);
    });
  });
}
