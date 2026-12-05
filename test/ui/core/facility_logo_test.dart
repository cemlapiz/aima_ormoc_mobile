import 'package:aima_ormoc_mobile/domain/models/request_feed.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/core/facility_logo.dart';
import 'package:aima_ormoc_mobile/ui/features/requests/views/request_list_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    M3EMaterialApp(
      data: buildAppTheme(),
      theme: buildMaterialTheme(),
      dynamicColoring: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Center(child: child)),
    ),
  );
  await tester.pumpAndSettle();
}

FacilityLogo _logo({String? url, String initials = ''}) => FacilityLogo(
  shape: M3EShapeKind.circle,
  extent: 60,
  logoUrl: url,
  initials: initials,
);

void main() {
  test('a facility has a mark to draw only with a logo or initials (B99)', () {
    expect(FacilityLogoFill.hasMark(), isFalse);
    expect(FacilityLogoFill.hasMark(logoUrl: ''), isFalse);
    expect(FacilityLogoFill.hasMark(initials: 'OB'), isTrue);
    expect(
      FacilityLogoFill.hasMark(logoUrl: 'https://example.test/l.png'),
      isTrue,
    );
  });

  group('A facility as its mark (R3.1, B99)', () {
    testWidgets('with no logo shows the server\'s initials', (tester) async {
      await _pump(tester, _logo(initials: 'OB'));

      expect(find.text('OB'), findsOneWidget);
      expect(find.byIcon(Symbols.local_hospital_rounded), findsNothing);
    });

    testWidgets(
      'with a logo that cannot load falls back to the initials, never a broken image',
      (tester) async {
        await _pump(
          tester,
          _logo(url: 'https://example.test/missing.png', initials: 'OB'),
        );

        expect(find.text('OB'), findsOneWidget);
      },
    );

    testWidgets(
      'with neither keeps the hospital icon the demo has always had',
      (tester) async {
        await _pump(tester, _logo());

        expect(find.byIcon(Symbols.local_hospital_rounded), findsOneWidget);
      },
    );
  });

  group('The request list (R7.4, B99)', () {
    RequestSummary request({String? logo, String initials = ''}) =>
        RequestSummary(
          reference: 'r1',
          facilityName: 'Ormoc Blood Bank',
          facilityLogoUrl: logo,
          facilityInitials: initials,
          bloodGroup: BloodGroup.oPositive,
          donationsNeeded: 1,
          donationsOngoing: 0,
          unitsReadyOnSite: 0,
          status: 'PENDING',
          isEmergency: false,
        );

    testWidgets('shows the requesting facility\'s mark beside the row', (
      tester,
    ) async {
      await _pump(
        tester,
        RequestListItem(
          request: request(initials: 'OB'),
          onPressed: () {},
        ),
      );

      expect(find.text('OB'), findsOneWidget);
    });

    testWidgets(
      'shows no mark for a facility that has none to draw (a withheld facility)',
      (tester) async {
        await _pump(
          tester,
          RequestListItem(request: request(), onPressed: () {}),
        );

        expect(find.byType(FacilityLogo), findsNothing);
      },
    );
  });
}
