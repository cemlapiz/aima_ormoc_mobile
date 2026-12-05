import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_session.dart';
import 'package:aima_ormoc_mobile/domain/models/eligibility_details.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/eligibility/views/eligibility_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

final class _Repository extends Fake implements DonorRepository {
  @override
  Future<EligibilityDetails> loadEligibility() async =>
      const EligibilityDetails(
        status: 'deferred',
        summary: 'Currently deferred',
        deferral: 'Permanent',
        deferralStatus: 'PERMANENT',
        deferralFacility: 'PRC Ormoc City',
        showDonationLocations: true,
      );
}

void main() {
  testWidgets(
    'Shows the deferral details without a donation locations button',
    (tester) async {
      await tester.pumpWidget(
        M3EMaterialApp(
          data: buildAppTheme(),
          theme: buildMaterialTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          dynamicColoring: false,
          home: EligibilityView(
            repository: _Repository(),
            session: const DonorSession(
              displayName: 'Arnold Hernandez',
              email: 'arnold.hernandez@example.com',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Currently deferred'), findsOneWidget);
      expect(find.text('Permanent'), findsOneWidget);
      expect(find.text('PRC Ormoc City'), findsOneWidget);
      expect(find.text('Donation locations'), findsNothing);
    },
  );
}
