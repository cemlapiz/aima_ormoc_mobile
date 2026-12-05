import 'package:flutter/foundation.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../domain/models/password_reset.dart';

enum ForgotPasswordStep {
  /// The email address or mobile number of the account.
  contact,

  /// The 6-digit code texted to a mobile number or emailed to an email address.
  code,

  /// The new password, once the code was right.
  password,

  /// The server sent a link, not a code (it does not for this app now): nothing more to do here.
  linkSent,
}

/// R1.9: Forgot password, in the steps the web's pages have. A mobile number is texted a code and an email address is
/// emailed one (B177), typed here, then the new password, which signs the donor in on this device. The server holds
/// every rule (the code's life and guesses, the password's strength); this only moves between the steps and shows what
/// it was told.
class ForgotPasswordViewModel extends ChangeNotifier {
  ForgotPasswordViewModel({
    required this.request,
    required this.confirmCode,
    required this.complete,
  });

  /// Asks for the reset; throws [ApiActionException] when the request itself failed.
  final Future<PasswordResetAsked> Function(String contact) request;

  /// Sends the code the donor typed; returns the proof to set the password with, or throws [ApiActionException].
  final Future<String> Function({required String contact, required String code})
  confirmCode;

  /// Sets the new password and signs the donor in; throws [ApiActionException], by field when the server gives one.
  final Future<void> Function({
    required String proof,
    required String password,
    required String confirmation,
  })
  complete;

  ForgotPasswordStep _step = ForgotPasswordStep.contact;
  String _contact = '';
  String? _proof;
  String? _message;
  String? _error;
  Map<String, String> _fieldErrors = const {};
  bool _isBusy = false;

  ForgotPasswordStep get step => _step;
  String get contact => _contact;

  /// The sentence the server gave for the step the donor is on, when it gave one.
  String? get message => _message;
  String? get error => _error;
  Map<String, String> get fieldErrors => _fieldErrors;
  bool get isBusy => _isBusy;

  void clearErrors() {
    if (_error == null && _fieldErrors.isEmpty) return;
    _error = null;
    _fieldErrors = const {};
    notifyListeners();
  }

  /// Back to the first step, to ask for a new code or try another number.
  void startOver() {
    _step = ForgotPasswordStep.contact;
    _proof = null;
    _message = null;
    _error = null;
    _fieldErrors = const {};
    notifyListeners();
  }

  Future<void> submitContact(String input) async {
    if (_isBusy) return;
    final contact = input.trim();
    if (contact.isEmpty) {
      _fail('Enter your email address or mobile number.');
      return;
    }
    await _run(() async {
      final asked = await request(contact);
      _contact = contact;
      _message = asked.message;
      _step = asked.usesCode
          ? ForgotPasswordStep.code
          : ForgotPasswordStep.linkSent;
    }, fallback: 'The request could not be sent. Please try again.');
  }

  Future<void> submitCode(String input) async {
    if (_isBusy) return;
    // A code is read with the spaces a person may type in it ("482 913").
    final code = input.replaceAll(RegExp(r'\D'), '');
    if (code.length != 6) {
      _fail('Enter the 6-digit code.');
      return;
    }
    await _run(() async {
      _proof = await confirmCode(contact: _contact, code: code);
      _step = ForgotPasswordStep.password;
    }, fallback: 'The code could not be checked. Please try again.');
  }

  /// Returns true when the password was set and the donor is signed in.
  Future<bool> submitPassword(String password, String confirmation) async {
    if (_isBusy) return false;
    if (password.isEmpty) {
      _fieldErrors = const {'password': 'Enter a new password.'};
      _error = null;
      notifyListeners();
      return false;
    }
    var done = false;
    await _run(() async {
      await complete(
        proof: _proof ?? '',
        password: password,
        confirmation: confirmation,
      );
      done = true;
    }, fallback: 'Your password could not be set. Please try again.');
    return done;
  }

  Future<void> _run(
    Future<void> Function() action, {
    required String fallback,
  }) async {
    _isBusy = true;
    _error = null;
    _fieldErrors = const {};
    notifyListeners();
    try {
      await action();
    } on ApiActionException catch (error) {
      // A refused code means the proof is gone too (expired, used, replaced): back to the start with the reason.
      if (_step == ForgotPasswordStep.password &&
          error.fields.containsKey('code')) {
        _step = ForgotPasswordStep.contact;
        _proof = null;
        _error = error.message;
      } else {
        _fieldErrors = error.fields;
        _error = error.fields.isEmpty ? error.message : null;
      }
    } on Object {
      _error = fallback;
    }
    _isBusy = false;
    notifyListeners();
  }

  void _fail(String message) {
    _error = message;
    _fieldErrors = const {};
    notifyListeners();
  }
}
