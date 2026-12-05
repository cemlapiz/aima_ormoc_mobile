import 'donor_models.dart';

/// A request in the donor's feed (R7.4, B89): the aggregate card the donor panel's Requests page lists, for the donor's
/// exact blood type and Rh (the compatibility chart is gone, owner, 2026-11-07). The request's own page ([DonorBloodRequest]) carries the rest; it is read
/// when the donor opens one.
class RequestSummary {
  const RequestSummary({
    required this.reference,
    required this.facilityName,
    this.facilityLogoUrl,
    this.facilityInitials = '',
    required this.bloodGroup,
    required this.donationsNeeded,
    required this.donationsOngoing,
    required this.unitsReadyOnSite,
    required this.status,
    required this.isEmergency,
    this.statusLabel,
    this.component = '',
    this.isPledged = false,
  });

  final String reference;
  final String facilityName;

  /// The requesting facility's logo and initials (B99); neither when it is not available to the donor.
  final String? facilityLogoUrl;
  final String facilityInitials;
  final BloodGroup bloodGroup;
  final int donationsNeeded;
  final int donationsOngoing;
  final int unitsReadyOnSite;
  final String status;
  final bool isEmergency;

  /// The status in words, as the donor panel shows it.
  final String? statusLabel;

  /// Only the offline demo's fixtures name a component; the server's card does not.
  final String component;

  /// Only the offline demo has pledges; the donor panel has none.
  final bool isPledged;

  int get totalSlots => donationsNeeded + donationsOngoing + unitsReadyOnSite;
  double get progressRatio =>
      totalSlots == 0 ? 0 : (unitsReadyOnSite + donationsOngoing) / totalSlots;
}

extension DonorBloodRequestSummary on DonorBloodRequest {
  RequestSummary get summary => RequestSummary(
    reference: reference,
    facilityName: facilityName,
    facilityLogoUrl: facilityLogoUrl,
    facilityInitials: facilityInitials,
    bloodGroup: bloodGroup,
    donationsNeeded: donationsNeeded,
    donationsOngoing: donationsOngoing,
    unitsReadyOnSite: unitsReadyOnSite,
    status: status,
    isEmergency: isEmergency,
    statusLabel: statusLabel,
    component: component,
    isPledged: isPledged,
  );
}

/// One page (ten) of the donor's feed, in the order the server gives: emergencies first, then the oldest.
class RequestFeedPage {
  const RequestFeedPage({
    required this.requests,
    required this.page,
    required this.lastPage,
    required this.total,
  });

  final List<RequestSummary> requests;
  final int page;
  final int lastPage;

  /// How many open requests there are in all, as the donor panel's "View all requests" badge shows.
  final int total;

  bool get hasMore => page < lastPage;
}
