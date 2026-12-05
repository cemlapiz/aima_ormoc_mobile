import 'dart:async';

import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/eligibility_details.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/home/views/home_deferral_status.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

const _permanent = EligibilityDetails(
  status: 'deferred',
  summary: 'Currently deferred',
  deferral: 'Permanent',
  deferralStatus: 'PERMANENT',
);

final class _Repository extends Fake implements DonorRepository {
  int calls = 0;
  final reload = Completer<EligibilityDetails>();

  @override
  Future<EligibilityDetails> loadEligibility() {
    calls++;
    return calls == 1 ? Future.value(_permanent) : reload.future;
  }
}

void main() {
  test('Home supporting text meets 4.5:1 on each header and card surface', () {
    for (final isDark in [false, true]) {
      final theme = buildAppTheme(isDark: isDark);
      final scheme = theme.colorScheme;
      final deferralTheme = theme.copyWith(
        colorScheme: scheme.copyWith(
          primary: scheme.secondary,
          onPrimary: scheme.onSecondary,
          primaryContainer: scheme.secondaryContainer,
          onPrimaryContainer: scheme.onSecondaryContainer,
        ),
      );
      for (final palette in [theme, deferralTheme]) {
        final header = HomeHeaderColors.fromTheme(palette);
        final textLuminance = header.supportingText.computeLuminance();
        expect(header.supportingText.a, 1.0);
        expect(
          textLuminance,
          lessThan(header.lightForeground.computeLuminance()),
        );
        for (final background in [
          header.background,
          Color.alphaBlend(header.pattern, header.background),
          header.bannerBackground,
        ]) {
          final contrast =
              (textLuminance + .05) / (background.computeLuminance() + .05);
          expect(contrast, greaterThanOrEqualTo(4.5));
        }
      }
    }
  });

  testWidgets(
    'keeps the confirmed deferral panel while the eligibility API is read again',
    (tester) async {
      final repository = _Repository();
      final refresh = ValueNotifier<int>(0);
      addTearDown(refresh.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: M3EMaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            data: buildAppTheme(),
            theme: buildMaterialTheme(),
            dynamicColoring: false,
            home: Scaffold(
              body: HomeDeferralStatus(
                isDeferred: true,
                repository: repository,
                refresh: refresh,
                fallback: const Text('Not eligible'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Thank you for caring'), findsOneWidget);

      // Opening Home again re-reads eligibility; the confirmed panel must stay.
      refresh.value++;
      await tester.pump();
      expect(find.text('Thank you for caring'), findsOneWidget);
      expect(find.text('Not eligible'), findsNothing);

      repository.reload.complete(_permanent);
      await tester.pumpAndSettle();
      expect(find.text('Thank you for caring'), findsOneWidget);
    },
  );
}
