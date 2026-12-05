/// What the donor's Eligibility view shows (R4.3, R6.3), as the web's Eligibility page shows it: the state, when it
/// clears, and any deferral with the blood bank that recorded it. The home says only Eligible or Not Eligible.
class EligibilityDetails {
  const EligibilityDetails({
    required this.status,
    required this.summary,
    this.eligibleDate,
    this.deferral = 'None',
    this.deferralStatus,
    this.deferredUntil,
    this.deferralEnded = false,
    this.deferralFacility,
    this.daysSinceDonation,
    this.visit,
    this.suggestions,
    this.showDonationLocations = false,
    this.help = const [],
  });

  /// `first_donation`, `waiting`, `eligible` or `deferred`.
  final String status;

  /// The web's own sentence for the state, for example `Ready for screening`.
  final String summary;

  /// The first day the donor may give again; null when no date applies.
  final DateTime? eligibleDate;

  /// Display text for the kind of deferral, `None` when there is none.
  final String deferral;

  /// `TEMPORARY`, `INDEFINITE` or `PERMANENT`, or null.
  final String? deferralStatus;

  /// When a temporary deferral ends.
  final DateTime? deferredUntil;

  /// True once a temporary deferral's date has come.
  final bool deferralEnded;

  /// The blood bank that recorded the deferral, so the donor knows whom to ask.
  final String? deferralFacility;

  final int? daysSinceDonation;

  /// The visit-underway callout, in the web's words; null when there is no visit.
  final EligibilityVisit? visit;

  /// The "You can help" callout; null unless the donor is eligible with no visit underway and there is something to offer.
  final EligibilitySuggestions? suggestions;

  /// Whether the web offers the donation locations here: the donor is not eligible yet and has no visit underway.
  final bool showDonationLocations;

  /// The "About eligibility" help, the donor panel's own paragraphs.
  final List<EligibilityHelpEntry> help;

  bool get isEligible => status == 'eligible' || status == 'first_donation';
}

class EligibilityVisit {
  const EligibilityVisit({
    required this.title,
    required this.siteName,
    required this.message,
  });

  final String title;
  final String siteName;
  final String message;
}

class EligibilitySuggestions {
  const EligibilitySuggestions({
    required this.title,
    required this.requests,
    required this.drives,
    required this.message,
  });

  final String title;

  /// How many matching requests need donors, and how many drives are upcoming or ongoing.
  final int requests;
  final int drives;
  final String message;
}

class EligibilityHelpEntry {
  const EligibilityHelpEntry({required this.title, required this.text});

  final String title;
  final String text;
}
