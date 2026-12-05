import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/home/view_models/visit_presentation.dart';
import 'package:aima_ormoc_mobile/ui/features/home/views/visit_updates_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timelines_plus/timelines_plus.dart';

void main() {
  testWidgets('Visit updates renders recorded stages on a timeline', (
    tester,
  ) async {
    const visit = VisitPresentation(
      status: 'In progress',
      waitingFor: null,
      facility: 'PRC Ormoc',
      source: 'Walk-in',
      instruction: '',
      checkedInDate: 'Nov 16, 2026',
      stages: [
        VisitStagePresentation(
          description: 'Applied',
          recordedAt: 'Nov 16, 2026 7:00 PM',
        ),
        VisitStagePresentation(
          description: 'Passed interview',
          recordedAt: 'Nov 16, 2026 7:12 PM',
        ),
      ],
    );

    await tester.pumpWidget(
      M3EMaterialApp(
        data: buildAppTheme(),
        theme: buildMaterialTheme(),
        dynamicColoring: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: VisitUpdatesSheet(visit: visit)),
      ),
    );

    expect(find.byType(TimelineTile), findsNWidgets(2));
    expect(find.text('Applied'), findsOneWidget);
    expect(find.text('Nov 16, 2026 7:12 PM'), findsOneWidget);
    // The timeline hugs the start edge instead of being pushed to the middle.
    expect(tester.getTopLeft(find.text('Applied')).dx, lessThan(100));
  });
}
