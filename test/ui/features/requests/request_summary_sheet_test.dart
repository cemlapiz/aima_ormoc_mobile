import 'dart:async';

import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/domain/models/request_feed.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/requests/views/request_summary_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

/// Never resolves, so the sheet stays in its loading state.
final class _PendingRepository extends Fake implements DonorRepository {
  @override
  Future<DonorBloodRequest?> findBloodRequest(String reference) =>
      Completer<DonorBloodRequest?>().future;
}

const _summary = RequestSummary(
  reference: 'REF-1',
  facilityName: 'OSPA - FMC',
  bloodGroup: BloodGroup.oPositive,
  donationsNeeded: 1,
  donationsOngoing: 0,
  unitsReadyOnSite: 0,
  status: 'PENDING',
  isEmergency: false,
);

void main() {
  testWidgets(
    'Request details reserve the layout instead of printing a label',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: M3EMaterialApp(
            data: buildAppTheme(),
            theme: buildMaterialTheme(),
            dynamicColoring: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: RequestSummarySheet(
                repository: _PendingRepository(),
                summary: _summary,
                donorBloodType: 'O+',
              ),
            ),
          ),
        ),
      );
      // Past the skeleton's 200 ms delay.
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.text('Loading request details…'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
