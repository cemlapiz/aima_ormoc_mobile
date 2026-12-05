import 'donor_session.dart';

/// The donor's home eligibility summary and post-donation countdown (R6.3, B110).
class EligibilityDisplay {
  const EligibilityDisplay({
    required this.headline,
    required this.detail,
    required this.isEligible,
    this.recovery,
  });

  /// `Eligible` or `Not eligible`.
  final String headline;

  /// The line under it.
  final String detail;

  final bool isEligible;

  /// The remaining calendar days and elapsed share of a confirmed waiting period.
  final ({DateTime eligibleDate, int daysLeft, double? progress})? recovery;

  factory EligibilityDisplay.of(
    DonorSession session, {
    required DateTime now,
    required String Function(DateTime date) formatDate,
  }) {
    switch (session.eligibilityStatus) {
      case 'eligible':
        return const EligibilityDisplay(
          headline: 'Eligible',
          detail: 'Staff will check that you can donate when you arrive.',
          isEligible: true,
        );
      case 'first_donation':
        // No interval to wait out, and staff screening decides, so a first-time donor reads Eligible.
        return const EligibilityDisplay(
          headline: 'Eligible',
          detail: 'First donation: screening required. Staff will guide you through it.',
          isEligible: true,
        );
      case 'waiting':
        final date = session.nextEligibleDate;
        final daysLeft = date == null
            ? 0
            : donationCalendarDaysBetween(now, date);
        final lastDonation = session.lastDonationOn;
        final totalDays = date == null || lastDonation == null
            ? 0
            : donationCalendarDaysBetween(lastDonation, date);
        return EligibilityDisplay(
          headline: 'Not eligible',
          detail: daysLeft <= 0 || date == null
              ? 'See your eligibility details.'
              : 'Eligible again ${formatDate(date)}.',
          isEligible: false,
          recovery: date != null && daysLeft > 0
              ? (
                  eligibleDate: date,
                  daysLeft: daysLeft,
                  progress: totalDays >= daysLeft
                      ? 1 - daysLeft / totalDays
                      : null,
                )
              : null,
        );
      case 'deferred':
        return const EligibilityDisplay(
          headline: 'Not eligible',
          detail: 'Deferred. See your eligibility details.',
          isEligible: false,
        );
      case 'age_limit':
        // Past the oldest age to donate (R4.1): nothing to wait for. The server's own sentence says how old.
        return EligibilityDisplay(
          headline: 'Not eligible',
          detail: session.nextDonation ?? 'You can no longer donate.',
          isEligible: false,
        );
    }

    // A session from before the server named the state: judge by the date alone.
    final date = session.nextEligibleDate;
    if (date == null) {
      return const EligibilityDisplay(
        headline: 'Eligibility unavailable',
        detail: 'See your eligibility details.',
        isEligible: false,
      );
    }
    if (date.isAfter(now)) {
      return EligibilityDisplay(
        headline: 'Not eligible',
        detail: 'Eligible again ${formatDate(date)}.',
        isEligible: false,
      );
    }
    return const EligibilityDisplay(
      headline: 'Eligible',
      detail: 'Staff will check that you can donate when you arrive.',
      isEligible: true,
    );
  }
}

/// Counts calendar days between donation dates without rounding partial days.
int donationCalendarDaysBetween(DateTime from, DateTime to) {
  final firstDay = DateTime.utc(from.year, from.month, from.day);
  final lastDay = DateTime.utc(to.year, to.month, to.day);
  return lastDay.difference(firstDay).inDays;
}
