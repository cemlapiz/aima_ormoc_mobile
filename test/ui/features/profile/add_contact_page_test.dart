import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_contact.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/views/add_contact_page.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/views/contacts_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

const _held = DonorContact(
  id: 1,
  contact: 'me@example.test',
  kind: 'EMAIL',
  verified: true,
  notify: true,
  canRemove: true,
);
const _pending = DonorContact(
  id: 2,
  contact: 'pending@example.test',
  kind: 'EMAIL',
  verified: false,
  notify: true,
  canRemove: true,
);

final class _Repository extends Fake implements DonorRepository {
  final asked = <({String contact, String password})>[];
  final codes = <String>[];
  bool refuseCode = false;

  @override
  Future<List<DonorContact>> loadContacts() async => [_held, _pending];

  @override
  Future<ContactCodeSent> sendContactCode(
    String contact,
    String password,
  ) async {
    asked.add((contact: contact, password: password));
    return ContactCodeSent(
      contact: contact,
      expiresAt: DateTime.now().add(const Duration(minutes: 5)),
    );
  }

  @override
  Future<DonorContact> addContact(String code) async {
    codes.add(code);
    if (refuseCode) {
      throw const ApiActionException(
        'The code is incorrect.',
        fields: {'code': 'The code is incorrect.'},
      );
    }
    return const DonorContact(
      id: 9,
      contact: 'new@example.test',
      kind: 'EMAIL',
      verified: true,
      notify: true,
      canRemove: true,
    );
  }
}

Future<void> _pump(WidgetTester tester, Widget home) async {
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
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

/// Opens the page from a button and records what it closed with.
Widget _opener(_Repository repository, {DonorContact? verifying}) => Builder(
  builder: (context) => Scaffold(
    body: Center(
      child: ElevatedButton(
        onPressed: () => Navigator.of(context).push<DonorContact>(
          MaterialPageRoute(
            builder: (_) =>
                AddContactPage(repository: repository, verifying: verifying),
          ),
        ),
        child: const Text('Open'),
      ),
    ),
  ),
);

Future<void> _enterCode(WidgetTester tester, String code) async {
  for (var i = 0; i < code.length; i++) {
    await tester.enterText(find.byType(TextField).at(i), code[i]);
  }
  await tester.pumpAndSettle();
}

void main() {
  group('The contacts screen (R1.23)', () {
    testWidgets(
      'offers Add a contact, and Verify only beside a contact that is not verified',
      (tester) async {
        await _pump(tester, ContactsView(repository: _Repository()));

        expect(find.text('Add a contact'), findsOneWidget);
        expect(find.text('Verify'), findsOneWidget);
      },
    );
  });

  group('Adding a contact (R1.23)', () {
    testWidgets(
      'asks for the contact and password, then takes the code in six boxes and closes with the contact it added',
      (tester) async {
        final repository = _Repository();
        await _pump(tester, _opener(repository));
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byType(TextField).at(0),
          'new@example.test',
        );
        await tester.enterText(find.byType(TextField).at(1), 'secret');
        await tester.tap(find.text('Send code'));
        await tester.pumpAndSettle();

        expect(repository.asked, [
          (contact: 'new@example.test', password: 'secret'),
        ]);
        expect(
          find.textContaining('A code was sent to new@example.test'),
          findsOneWidget,
        );
        expect(find.byType(TextField), findsNWidgets(6));

        await _enterCode(tester, '482913');

        // Entering the last digit sends the code at once, and the page closes.
        expect(repository.codes, ['482913']);
        expect(find.byType(AddContactPage), findsNothing);
      },
    );

    testWidgets(
      'keeps the page open with the reason and empty boxes when the code is refused',
      (tester) async {
        final repository = _Repository()..refuseCode = true;
        await _pump(tester, _opener(repository));
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byType(TextField).at(0),
          'new@example.test',
        );
        await tester.enterText(find.byType(TextField).at(1), 'secret');
        await tester.tap(find.text('Send code'));
        await tester.pumpAndSettle();

        await _enterCode(tester, '111111');

        expect(find.text('The code is incorrect.'), findsOneWidget);
        expect(find.byType(AddContactPage), findsOneWidget);
        final boxes = tester.widgetList<TextField>(find.byType(TextField));
        expect(boxes.every((box) => box.controller!.text.isEmpty), isTrue);
      },
    );

    testWidgets(
      'verifying a contact the donor holds shows it and does not let it be changed',
      (tester) async {
        await _pump(tester, _opener(_Repository(), verifying: _pending));
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        final contact = tester.widget<TextField>(find.byType(TextField).at(0));
        expect(contact.controller!.text, 'pending@example.test');
        expect(contact.enabled, isFalse);
        expect(find.text('Verify your contact'), findsOneWidget);
      },
    );
  });
}
