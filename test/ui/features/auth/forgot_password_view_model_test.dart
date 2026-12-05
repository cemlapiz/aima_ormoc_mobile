import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/domain/models/password_reset.dart';
import 'package:aima_ormoc_mobile/ui/features/auth/view_models/forgot_password_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records what the model asked of the server and lets a test choose how it answers.
class _Server {
  PasswordResetAsked asked = const PasswordResetAsked(
    message: 'A code was texted.',
    usesCode: true,
  );
  ApiActionException? requestFails;
  ApiActionException? codeFails;
  ApiActionException? completeFails;

  final requested = <String>[];
  final codes = <({String contact, String code})>[];
  final completed = <({String proof, String password, String confirmation})>[];

  ForgotPasswordViewModel model() => ForgotPasswordViewModel(
    request: (contact) async {
      requested.add(contact);
      final failure = requestFails;
      if (failure != null) throw failure;
      return asked;
    },
    confirmCode: ({required contact, required code}) async {
      codes.add((contact: contact, code: code));
      final failure = codeFails;
      if (failure != null) throw failure;
      return 'proof-1';
    },
    complete:
        ({required proof, required password, required confirmation}) async {
          completed.add((
            proof: proof,
            password: password,
            confirmation: confirmation,
          ));
          final failure = completeFails;
          if (failure != null) throw failure;
        },
  );
}

void main() {
  group('Forgot password (R1.9)', () {
    test('a mobile number goes on to the code, and stops at "link sent" only when the server sent a link', () async {
      final server = _Server();
      final byCode = server.model();
      await byCode.submitContact(' 0912 345 6789 ');

      expect(server.requested, ['0912 345 6789']);
      expect(byCode.step, ForgotPasswordStep.code);

      server.asked = const PasswordResetAsked(
        message: 'A link was sent.',
        usesCode: false,
      );
      final byLink = server.model();
      await byLink.submitContact('donor@example.test');

      expect(byLink.step, ForgotPasswordStep.linkSent);
      expect(byLink.message, 'A link was sent.');
    });

    test('an email address the server emails a code to goes on to the code, which is checked with that same address (R1.9, B177)', () async {
      final server = _Server()
        ..asked = const PasswordResetAsked(
          message: 'A code was emailed.',
          usesCode: true,
        );
      final model = server.model();

      await model.submitContact(' donor@example.test ');
      await model.submitCode('482 913');

      expect(model.step, ForgotPasswordStep.password);
      expect(server.codes, [(contact: 'donor@example.test', code: '482913')]);
    });

    test('nothing is asked of the server for an empty contact or a code that is not six digits', () async {
      final server = _Server();
      final model = server.model();

      await model.submitContact('   ');
      expect(model.error, isNotNull);
      expect(server.requested, isEmpty);

      await model.submitContact('0912 345 6789');
      await model.submitCode('12345');
      expect(model.error, isNotNull);
      expect(server.codes, isEmpty);
      expect(model.step, ForgotPasswordStep.code);
    });

    test('a code is sent as the digits typed, spaces dropped, and a right one moves on to the password', () async {
      final server = _Server();
      final model = server.model();
      await model.submitContact('0912 345 6789');

      await model.submitCode('482 913');

      expect(server.codes.single, (contact: '0912 345 6789', code: '482913'));
      expect(model.step, ForgotPasswordStep.password);
    });

    test('a wrong code says why and stays on the code, so the donor can try again or ask for a new one', () async {
      final server = _Server()
        ..codeFails = const ApiActionException(
          'That code is not right, or it has expired. Ask for a new one.',
          fields: {
            'code':
                'That code is not right, or it has expired. Ask for a new one.',
          },
        );
      final model = server.model();
      await model.submitContact('0912 345 6789');

      await model.submitCode('000000');

      expect(model.step, ForgotPasswordStep.code);
      expect(model.fieldErrors['code'], contains('not right'));

      model.startOver();
      expect(model.step, ForgotPasswordStep.contact);
      expect(model.error, isNull);
    });

    test('the proof from the right code is what sets the password, and success says so', () async {
      final server = _Server();
      final model = server.model();
      await model.submitContact('0912 345 6789');
      await model.submitCode('482913');

      final signedIn = await model.submitPassword(
        'N3w-Passw0rd!x',
        'N3w-Passw0rd!x',
      );

      expect(signedIn, isTrue);
      expect(server.completed.single, (
        proof: 'proof-1',
        password: 'N3w-Passw0rd!x',
        confirmation: 'N3w-Passw0rd!x',
      ));
    });

    test('a refused password shows the server\'s reason by field and keeps the donor on the password step', () async {
      final server = _Server()
        ..completeFails = const ApiActionException(
          'The password must be at least 10 characters.',
          fields: {'password': 'The password must be at least 10 characters.'},
        );
      final model = server.model();
      await model.submitContact('0912 345 6789');
      await model.submitCode('482913');

      final signedIn = await model.submitPassword('short', 'short');

      expect(signedIn, isFalse);
      expect(model.step, ForgotPasswordStep.password);
      expect(model.fieldErrors['password'], contains('10 characters'));
    });

    test('a code that has gone cold while the password was typed sends the donor back to ask again', () async {
      final server = _Server()
        ..completeFails = const ApiActionException(
          'That code is not right, or it has expired. Ask for a new one.',
          fields: {
            'code':
                'That code is not right, or it has expired. Ask for a new one.',
          },
        );
      final model = server.model();
      await model.submitContact('0912 345 6789');
      await model.submitCode('482913');

      final signedIn = await model.submitPassword(
        'N3w-Passw0rd!x',
        'N3w-Passw0rd!x',
      );

      expect(signedIn, isFalse);
      expect(model.step, ForgotPasswordStep.contact);
      expect(model.error, contains('expired'));
    });

    test('a failed request says so, and no step is skipped', () async {
      final server = _Server()
        ..requestFails = const ApiActionException(
          'Too many attempts. Please wait a minute and try again.',
        );
      final model = server.model();

      await model.submitContact('0912 345 6789');

      expect(model.step, ForgotPasswordStep.contact);
      expect(model.error, contains('Too many attempts'));
    });
  });
}
