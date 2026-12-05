/// Presentation models for donor authentication and profile session.
class DonorSession {
  const DonorSession({
    required this.displayName,
    required this.email,
    this.donorId = 'DNR-ORM-2026-8842',
    this.bloodType = 'O+',
    this.nextEligibleDate,
    this.totalDonations = 4,
    this.liveLocationConsented = false,
    this.termsAccepted = false,
    this.isDeactivated = false,
    this.donorAccessVersion,
    this.eligibilityStatus,
    this.firstDonationOn,
    this.lastDonationOn,
    this.nextDonation,
  });

  final String displayName;

  /// The first part of the display name for personalized greetings.
  String get firstName => displayName.trim().split(' ').first;

  final String email;
  final String donorId;
  final String bloodType;
  final DateTime? nextEligibleDate;
  final int totalDonations;
  final bool liveLocationConsented;
  final bool termsAccepted;

  /// R2.1: the donor left donor access and is held at the reactivation confirmation until they confirm.
  final bool isDeactivated;

  /// The donor access version last read from the API, sent back when leaving donor access (a conflict if it changed).
  final int? donorAccessVersion;

  /// The server's name for the donor's state (R6.3): `first_donation`, `waiting`, `eligible` or `deferred`. Null for a
  /// session that predates it or a demo account.
  final String? eligibilityStatus;

  /// The donor panel's donation record (B121): the day of the first and of the last donation recorded, null before any.
  final DateTime? firstDonationOn;
  final DateTime? lastDonationOn;

  /// What comes next, in the donor panel's Overview wording (for example `Ready for screening`); null for a demo account.
  final String? nextDonation;

  DonorSession copyWith({
    String? displayName,
    String? email,
    String? donorId,
    String? bloodType,
    DateTime? nextEligibleDate,
    int? totalDonations,
    bool? liveLocationConsented,
    bool? termsAccepted,
    bool? isDeactivated,
    int? donorAccessVersion,
    String? eligibilityStatus,
    DateTime? firstDonationOn,
    DateTime? lastDonationOn,
    String? nextDonation,
  }) {
    return DonorSession(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      donorId: donorId ?? this.donorId,
      bloodType: bloodType ?? this.bloodType,
      nextEligibleDate: nextEligibleDate ?? this.nextEligibleDate,
      totalDonations: totalDonations ?? this.totalDonations,
      liveLocationConsented:
          liveLocationConsented ?? this.liveLocationConsented,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      isDeactivated: isDeactivated ?? this.isDeactivated,
      donorAccessVersion: donorAccessVersion ?? this.donorAccessVersion,
      eligibilityStatus: eligibilityStatus ?? this.eligibilityStatus,
      firstDonationOn: firstDonationOn ?? this.firstDonationOn,
      lastDonationOn: lastDonationOn ?? this.lastDonationOn,
      nextDonation: nextDonation ?? this.nextDonation,
    );
  }
}

typedef LoginCredentials = ({String email, String password});

final class AuthenticationException implements Exception {
  const AuthenticationException(this.message);

  final String message;
}
