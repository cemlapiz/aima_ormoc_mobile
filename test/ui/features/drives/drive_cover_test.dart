import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/drives/views/drive_cover.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

BloodDrive _drive({String? banner}) => BloodDrive(
  id: '1',
  venue: 'Ormoc City Hall',
  address: 'Rizal St',
  mapsQuery: '11.0,124.6',
  organizer: 'City Health',
  bannerUrl: banner,
  partners: const [],
  organizationPartners: const [],
  startDate: DateTime(2026, 12, 5, 8),
  endDate: DateTime(2026, 12, 5, 14),
  phase: 'Upcoming',
  isWilling: false,
  canVote: true,
  voteBlockedReason: null,
);

void main() {
  test('a drive has a cover only when the host added a photo (R5.3, B187)', () {
    expect(_drive().hasCover, isFalse);
    expect(_drive(banner: '').hasCover, isFalse);
    expect(_drive(banner: 'https://example.test/c.webp').hasCover, isTrue);
  });

  testWidgets(
    'a cover photo that cannot load leaves a quiet block with an icon, never a broken image (R5.3, B187)',
    (tester) async {
      await tester.pumpWidget(
        M3EMaterialApp(
          data: buildAppTheme(),
          theme: buildMaterialTheme(),
          dynamicColoring: false,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: DriveCover(
              url: 'https://example.test/missing.webp',
              venue: 'Ormoc City Hall',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Symbols.photo_rounded), findsOneWidget);
      expect(find.byIcon(Icons.broken_image), findsNothing);
    },
  );
}
