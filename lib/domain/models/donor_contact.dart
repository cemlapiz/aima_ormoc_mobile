/// One of the donor's own contacts (R1.11), as the web's account page lists it.
class DonorContact {
  const DonorContact({
    required this.id,
    required this.contact,
    required this.kind,
    required this.verified,
    required this.notify,
    required this.canRemove,
  });

  final int id;

  /// The email address or phone number.
  final String contact;

  /// `EMAIL` or `PHONE_NUMBER`.
  final String kind;

  /// True once the donor has proved the contact is theirs.
  final bool verified;

  /// True when operational notices are sent to this contact.
  final bool notify;

  /// False for the donor's last verified contact, which cannot be removed.
  final bool canRemove;

  bool get isEmail => kind == 'EMAIL';
}

/// R1.23: what the server said after a code was sent to a contact the donor wants to add. It is the same for every
/// contact, so it says nothing about whether the contact could be added.
class ContactCodeSent {
  const ContactCodeSent({required this.contact, required this.expiresAt});

  /// The contact as the server tidied it (a mobile number in +63 form).
  final String contact;

  /// When the code stops being good. A new one can be asked for after it.
  final DateTime expiresAt;
}
