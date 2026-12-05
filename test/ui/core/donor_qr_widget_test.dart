import 'package:aima_ormoc_mobile/ui/core/donor_qr_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'the donor QR widget draws the code with the logo in it and shows the id beside the copy button (R8.1)',
    (tester) async {
      const id = '9b2f6c1e-3d4a-4f5b-8a7c-1e2d3c4b5a69';

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: DonorQrWidget(donorId: id, size: 210)),
          ),
        ),
      );
      await tester.pump();

      // The logo asset is declared and loads (a missing asset throws here), and the id can be read and copied.
      expect(tester.takeException(), isNull);
      expect(find.byType(Image), findsOneWidget);
      expect(find.text(id), findsOneWidget);
      expect(find.byIcon(Icons.copy_rounded), findsOneWidget);
    },
  );
}
