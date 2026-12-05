import 'dart:ui' show Size;

import 'package:aima_ormoc_mobile/domain/models/donor_session.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/core/donor_qr_widget.dart';
import 'package:aima_ormoc_mobile/ui/features/home/views/donor_id_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart' show BackButtonIcon, SizedBox;

void main() {
  testWidgets('Donor ID page shows a real QR of the donor id', (tester) async {
    const session = DonorSession(
      displayName: 'Maria Santos',
      email: 'maria@example.test',
      donorId: 'a142f85e-7306-4df2-b315-018c93998842',
      bloodType: 'O+',
    );

    await tester.pumpWidget(
      M3EMaterialApp(
        data: buildAppTheme(),
        theme: buildMaterialTheme(),
        dynamicColoring: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SizedBox.shrink(),
        initialRoute: '/donor-id',
        routes: {'/donor-id': (_) => const DonorIdPage(session: session)},
      ),
    );

    // A real encoder, not a decorative pattern: staff scan this.
    final qr = tester.widget<DonorQrWidget>(find.byType(DonorQrWidget));
    expect(qr.label, contains('Donor ID'));
    expect(qr.donorId, session.donorId);

    expect(find.text('Maria Santos'), findsOneWidget);
    expect(find.text('maria@example.test'), findsOneWidget);
    expect(find.text('a142••••-••••-••••-••••-••••••••8842'), findsOneWidget);
    expect(find.text(session.donorId), findsNothing);
    expect(find.text('Download QR'), findsOneWidget);
    expect(find.text('Share QR'), findsOneWidget);
    for (final button in tester.widgetList<M3EButton>(find.byType(M3EButton))) {
      expect(button.style, M3EButtonStyle.outlined);
    }

    final title = find.text('My Donor ID');
    final titleStart = tester.getTopLeft(title).dx;
    expect(
      titleStart,
      greaterThan(tester.getTopRight(find.byType(BackButtonIcon)).dx),
    );

    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    for (final (width, cardWidth) in [
      (320.0, 288.0),
      (391.0, 359.0),
      (800.0, 400.0),
    ]) {
      tester.view.physicalSize = Size(width, 720);
      await tester.pump();

      final card = tester.getRect(find.byType(M3ECard));
      expect(card.width, cardWidth, reason: 'Viewport width $width');
      expect(card.center.dx, closeTo(width / 2, 1));
      expect(tester.getTopLeft(title).dx, closeTo(titleStart, 1));
      expect(tester.takeException(), isNull);
    }
  });
}
