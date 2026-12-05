import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_contact.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/view_models/add_contact_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records what the model asked of the server and lets a test choose how it answers.
class _Server {
  ApiActionException? sendFails;
  ApiActionException? confirmFails;

  final sent = <({String contact, String password})>[];
  final codes = <String>[];

  AddContactViewModel model() => AddContactViewModel(
    sendCode: (contact, password) async {
      sent.add((contact: contact, password: password));
      final failure = sendFails;
      if (failure != null) throw failure;
      return ContactCodeSent(
        contact: contact,
        expiresAt: DateTime.utc(2026, 12, 2, 9, 5),
      );
    },
    confirm: (code) async {
      codes.add(code);
      final failure = confirmFails;
      if (failure != null) throw failure;
      return const DonorContact(
        id: 9,
        contact: 'new@example.test',
        kind: 'EMAIL',
        verified: true,
        notify: true,
        canRemove: true,
      );
    },
  );
}

void main() {
  group('Adding a contact (R1.23)', () {
    test('asks for a code with the contact trimmed and the password as typed, then waits for it', () async {
      final server = _Server();
      final model = server.model();

      await model.submitContact('  new@example.test ', ' p@ss ');

      expect(server.sent, [(contact: 'new@example.test', password: ' p@ss ')]);
      expect(model.step, AddContactStep.code);
      expect(model.sentTo, 'new@example.test');
      expect(model.error, isNull);
    });

    test('says what is missing without asking the server when the contact or the password is empty', () async {
      final server = _Server();
      final model = server.model();

      await model.submitContact('   ', 'secret');
      expect(model.fieldErrors.keys, ['contact']);

      await model.submitContact('new@example.test', '');
      expect(model.fieldErrors.keys, ['password']);

      expect(server.sent, isEmpty);
      expect(model.step, AddContactStep.contact);
    });

    test('keeps the donor on the first step with the server\'s reason, by field, when it refuses (R1.8, R1.23)', () async {
      final server = _Server()
        ..sendFails = const ApiActionException(
          'The password is incorrect.',
          fields: {'password': 'The password is incorrect.'},
        );
      final model = server.model();

      await model.submitContact('new@example.test', 'wrong');

      expect(model.step, AddContactStep.contact);
      expect(model.fieldErrors, {'password': 'The password is incorrect.'});
      expect(model.error, isNull);
    });

    test('shows a refusal that names no field as one message, and a failure that is not the server\'s as the fallback', () async {
      final server = _Server()
        ..sendFails = const ApiActionException('Too many attempts.');
      final model = server.model();

      await model.submitContact('new@example.test', 'secret');
      expect(model.error, 'Too many attempts.');

      final broken = AddContactViewModel(
        sendCode: (_, _) async => throw StateError('no network'),
        confirm: (_) async => throw StateError('no network'),
      );
      await broken.submitContact('new@example.test', 'secret');
      expect(broken.error, 'The code could not be sent. Please try again.');
      expect(broken.step, AddContactStep.contact);
    });

    test('sends the six digits the donor typed, however they were spaced, and returns the contact that was added', () async {
      final server = _Server();
      final model = server.model();
      await model.submitContact('new@example.test', 'secret');

      final added = await model.submitCode('482 913');

      expect(server.codes, ['482913']);
      expect(added?.contact, 'new@example.test');
      expect(added?.verified, isTrue);
    });

    test('does not ask the server until all six digits are there', () async {
      final server = _Server();
      final model = server.model();
      await model.submitContact('new@example.test', 'secret');

      final added = await model.submitCode('4829');

      expect(added, isNull);
      expect(server.codes, isEmpty);
      expect(model.error, 'Enter the 6-digit code.');
    });

    test('stays on the code step with the reason when the code is wrong, so the donor can try again or ask for a new one', () async {
      final server = _Server()
        ..confirmFails = const ApiActionException(
          'The code is incorrect.',
          fields: {'code': 'The code is incorrect.'},
        );
      final model = server.model();
      await model.submitContact('new@example.test', 'secret');

      final added = await model.submitCode('123456');

      expect(added, isNull);
      expect(model.step, AddContactStep.code);
      expect(model.fieldErrors, {'code': 'The code is incorrect.'});
    });

    test('goes back to the first step with nothing left over to send a new code or use another contact', () async {
      final server = _Server()
        ..confirmFails = const ApiActionException('The code is incorrect.');
      final model = server.model();
      await model.submitContact('new@example.test', 'secret');
      await model.submitCode('123456');

      model.startOver();

      expect(model.step, AddContactStep.contact);
      expect(model.sentTo, isNull);
      expect(model.error, isNull);
      expect(model.fieldErrors, isEmpty);
    });

    test('does not send twice while one is under way', () async {
      final server = _Server();
      final model = server.model();

      final first = model.submitContact('new@example.test', 'secret');
      final second = model.submitContact('new@example.test', 'secret');
      await Future.wait([first, second]);

      expect(server.sent, hasLength(1));
    });
  });
}
