/// The details recorded about the donor (R4.3), read-only, as the web's Account page shows them. A correction is made by
/// blood-bank staff or the DPO, not by the donor.
class PersonalInformation {
  const PersonalInformation({
    required this.fullName,
    required this.birthdate,
    required this.sex,
    required this.address,
  });

  final String fullName;

  /// Null when no birthdate was recorded.
  final DateTime? birthdate;

  /// As recorded, for example `MALE` or `FEMALE`; null when not recorded.
  final String? sex;

  /// Barangay, city and province; null when not recorded.
  final String? address;
}
