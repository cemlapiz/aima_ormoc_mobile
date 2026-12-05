import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/notification_choices.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/views/notification_choices_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

final class _Repository extends Fake implements DonorRepository {
  final starts = <(int, BreakUnit)>[];

  @override
  Future<NotificationChoices> loadNotificationChoices() async =>
      const NotificationChoices(groups: [], breakUntil: null);

  @override
  Future<NotificationChoices> startNotificationBreak(
    int amount,
    BreakUnit unit,
  ) async {
    starts.add((amount, unit));
    if (amount == 13) {
      throw const ApiActionException('A break can last up to 1 year.');
    }
    return NotificationChoices(groups: [], breakUntil: DateTime(2027, 1, 1));
  }
}

void main() {
  testWidgets('Keeps a refused break open and submits a corrected duration', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 700);
    addTearDown(tester.view.reset);
    final repository = _Repository();
    await tester.pumpWidget(
      M3EMaterialApp(
        data: buildAppTheme(),
        theme: buildMaterialTheme(),
        dynamicColoring: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: NotificationChoicesView(repository: repository),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is M3EIconButton &&
            widget.semanticLabel == 'Pause reminders and updates',
      ),
    );
    await tester.pumpAndSettle();

    final start = find.text('Start break');
    expect(start, findsOneWidget);
    final amount = find.byType(EditableText);
    expect(tester.widget<EditableText>(amount).controller.text, '6');
    expect(
      tester.widget<M3EChip>(find.widgetWithText(M3EChip, 'Months')).selected,
      isTrue,
    );

    await tester.enterText(amount, '');
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(repository.starts, isEmpty);

    await tester.enterText(amount, '13');
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(find.text('A break can last up to 1 year.'), findsOneWidget);
    expect(start, findsOneWidget);

    await tester.enterText(amount, '2');
    await tester.tap(find.text('Weeks'));
    await tester.pump();
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(repository.starts, [(13, BreakUnit.months), (2, BreakUnit.weeks)]);
    expect(start, findsNothing);
    expect(find.textContaining('Paused until'), findsOneWidget);
  });
}
