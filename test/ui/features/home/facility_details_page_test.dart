import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/home/views/facility_details_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// One blood group for each of seven entries, since the supply is a card to a blood group.
const _bloodGroups = ['O+', 'O-', 'A+', 'A-', 'B+', 'B-', 'AB+'];

void main() {
  testWidgets('Facility page previews five entries and opens the full list', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    const logoUrl = 'https://example.test/storage/bsf/logos/prc-ormoc.png';
    final facility = BloodFacility(
      id: 'prc-ormoc-city',
      name: 'PRC Ormoc City',
      logoUrl: logoUrl,
      address: 'San Pablo Street',
      contactNumber: '09171234567',
      operatingHours: '8:00 AM to 5:00 PM',
      distanceKm: null,
      contacts: const [
        FacilityContact(kind: 'PHONE_NUMBER', value: '09171234567'),
      ],
      scarcities: List.generate(
        7,
        (index) => FacilityScarcityItem(
          label: '${_bloodGroups[index]} \u2014 Blood supply entry ${index + 1}',
          text: 'Donation urgently needed \u2014 1 units left',
          urgency: ScarcityUrgency.critical,
        ),
      ),
    );

    await tester.pumpWidget(_app(facility: facility, textScale: 2));

    await tester.tap(find.text('Open facility'));
    await tester.pumpAndSettle();
    expect(find.byType(FacilityDetailsPage), findsOneWidget);
    final images = tester.widgetList<Image>(find.byType(Image));
    expect(
      images.map((image) => image.image),
      contains(
        isA<ResizeImage>().having(
          (image) => image.imageProvider,
          'network image',
          isA<NetworkImage>().having((image) => image.url, 'URL', logoUrl),
        ),
      ),
    );
    expect(find.byTooltip('Call facility'), findsOneWidget);
    expect(find.byTooltip('Get directions'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Accepts donors'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Accepts donors'), findsOneWidget);
    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('8:00 AM to 5:00 PM'), findsOneWidget);
    // B188: a card to a blood group, five in the preview; each component is one row, "name \u2014 units".
    expect(find.text('Blood supply entry 5 \u2014 1 unit'), findsOneWidget);
    expect(find.text('Blood supply entry 6 \u2014 1 unit'), findsNothing);
    expect(find.text('Critical'), findsNWidgets(5));
    expect(find.text('O+'), findsOneWidget);
    expect(find.byIcon(Symbols.warning_rounded), findsNWidgets(5));

    final seeMore = find.text('See more');
    await tester.ensureVisible(seeMore);
    await tester.pumpAndSettle();
    await tester.tap(seeMore);
    await tester.pumpAndSettle();
    final allSupply = find.byType(Scrollable);
    await tester.scrollUntilVisible(
      find.text('Blood supply entry 7 \u2014 1 unit'),
      350,
      scrollable: allSupply,
    );
    expect(find.text('Blood supply entry 7 \u2014 1 unit'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(FacilityDetailsPage), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Open facility'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Full blood supply list pairs cards in two columns', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    final facility = BloodFacility(
      id: 'prc-ormoc-city',
      name: 'PRC Ormoc City',
      address: 'San Pablo Street',
      contactNumber: '09171234567',
      operatingHours: '8:00 AM to 5:00 PM',
      distanceKm: null,
      workHours: const [
        FacilityHours(day: 'Monday', text: '8:00 AM \u2013 5:00 PM'),
        FacilityHours(day: 'Tuesday', text: '8:00 AM \u2013 5:00 PM'),
        FacilityHours(day: 'Wednesday', text: '8:00 AM \u2013 5:00 PM'),
      ],
      scarcities: List.generate(
        7,
        (index) => FacilityScarcityItem(
          label: '${_bloodGroups[index]} \u2014 Blood supply entry ${index + 1}',
          text: 'Donation needed \u2014 4 units available',
          urgency: index.isEven
              ? ScarcityUrgency.critical
              : ScarcityUrgency.low,
        ),
      ),
    );

    await tester.pumpWidget(_app(facility: facility));
    await tester.tap(find.text('Open facility'));
    await tester.pumpAndSettle();

    final summary = find.text('Open Mon\u2013Sun 8:00 AM \u2013 5:00 PM');
    await tester.scrollUntilVisible(
      summary,
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(summary, findsOneWidget);
    expect(find.text('Monday'), findsNothing);
    await tester.tap(find.text('Schedule'));
    await tester.pumpAndSettle();
    expect(find.text('Monday'), findsOneWidget);

    final seeMore = find.text('See more');
    await tester.ensureVisible(seeMore);
    await tester.pumpAndSettle();
    await tester.tap(seeMore);
    await tester.pumpAndSettle();

    final first = tester.getTopLeft(find.text('Blood supply entry 1 \u2014 4 units')).dy;
    final second = tester.getTopLeft(find.text('Blood supply entry 2 \u2014 4 units')).dy;
    final third = tester.getTopLeft(find.text('Blood supply entry 3 \u2014 4 units')).dy;
    expect(first, second);
    expect(third, greaterThan(first));

    expect(find.text('7 shortages'), findsOneWidget);
    expect(find.widgetWithText(M3EChip, 'Adequate'), findsNothing);
    await tester.tap(find.widgetWithText(M3EChip, 'Low'));
    await tester.pumpAndSettle();
    expect(find.text('Blood supply entry 1 \u2014 4 units'), findsNothing);
    expect(find.text('Blood supply entry 2 \u2014 4 units'), findsOneWidget);
    expect(find.text('7 shortages'), findsOneWidget);
  });

  testWidgets('shows the facility distance when opened outside a request', (
    tester,
  ) async {
    final facility = BloodFacility(
      id: 'ospa-fmc',
      name: 'OSPA - FMC',
      address: 'Can-adieng',
      contactNumber: '09171234567',
      operatingHours: '8:00 AM to 5:00 PM',
      distanceKm: 2.14,
      scarcities: const [],
    );

    await tester.pumpWidget(_app(facility: facility));
    await tester.tap(find.text('Open facility'));
    await tester.pumpAndSettle();

    expect(find.text('≈ 2.14 km (approximate, straight-line)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Widget _app({required BloodFacility facility, double textScale = 1}) {
  return M3EMaterialApp(
    data: buildAppTheme(),
    theme: buildMaterialTheme(),
    dynamicColoring: false,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    appBuilder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () =>
              FacilityDetailsPage.show(context, facility: facility),
          child: const Text('Open facility'),
        ),
      ),
    ),
  );
}
