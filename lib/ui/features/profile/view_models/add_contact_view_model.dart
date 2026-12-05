import 'package:flutter/foundation.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../domain/models/donor_contact.dart';

enum AddContactStep {
  /// The email address or mobile number, and the donor's current password.
  contact,

  /// The 6-digit code that was sent to the contact.
  code,
}

/// R1.23: adding a contact, or verifying one the donor holds, in the two steps the web's page has: the contact and the
/// current password, then the code in six boxes. The server holds every rule (who may hold a contact, the code's life
/// and guesses, the limits) and answers every contact alike; this only moves between the steps and shows what it was
/// told. Nothing here is kept after the page closes: the server keeps the code and the contact it was sent for.
class AddContactViewModel extends ChangeNotifier {
  AddContactViewModel({required this.sendCode, required this.confirm});

  /// Asks for a code to be sent; throws [ApiActionException], by field when the server gives one.
  final Future<ContactCodeSent> Function(String contact, String password)
  sendCode;

  /// Sends the code the donor typed; returns the contact that was added, or throws [ApiActionException].
  final Future<DonorContact> Function(String code) confirm;

  AddContactStep _step = AddContactStep.contact;
  String? _sentTo;
  String? _error;
  Map<String, String> _fieldErrors = const {};
  bool _isBusy = false;

  AddContactStep get step => _step;

  /// Where the server said the code went, for the second step to name.
  String? get sentTo => _sentTo;
  String? get error => _error;
  Map<String, String> get fieldErrors => _fieldErrors;
  bool get isBusy => _isBusy;

  void clearErrors() {
    if (_error == null && _fieldErrors.isEmpty) return;
    _error = null;
    _fieldErrors = const {};
    notifyListeners();
  }

  /// Back to the first step, to send a new code or use another contact.
  void startOver() {
    _step = AddContactStep.contact;
    _sentTo = null;
    _error = null;
    _fieldErrors = const {};
    notifyListeners();
  }

  Future<void> submitContact(String contactInput, String password) async {
    if (_isBusy) return;
    final contact = contactInput.trim();
    final missing = <String, String>{
      if (contact.isEmpty)
        'contact': 'Enter an email address or mobile number.',
      if (password.isEmpty) 'password': 'Enter your current password.',
    };
    if (missing.isNotEmpty) {
      _fieldErrors = missing;
      _error = null;
      notifyListeners();
      return;
    }
    await _run(() async {
      final sent = await sendCode(contact, password);
      _sentTo = sent.contact;
      _step = AddContactStep.code;
    }, fallback: 'The code could not be sent. Please try again.');
  }

  /// Returns the contact that was added, or null when the code was not accepted.
  Future<DonorContact?> submitCode(String input) async {
    if (_isBusy) return null;
    // A code is read with the spaces a person may type in it ("482 913").
    final code = input.replaceAll(RegExp(r'\D'), '');
    if (code.length != 6) {
      _error = 'Enter the 6-digit code.';
      _fieldErrors = const {};
      notifyListeners();
      return null;
    }
    DonorContact? added;
    await _run(() async {
      added = await confirm(code);
    }, fallback: 'The contact could not be added. Please try again.');
    return added;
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
      _fieldErrors = error.fields;
      _error = error.fields.isEmpty ? error.message : null;
    } on Object {
      _error = fallback;
    }
    _isBusy = false;
    notifyListeners();
  }
}
