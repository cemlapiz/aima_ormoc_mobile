import 'donor_models.dart';

/// The outcome filter of the donor's history, as the web's History page offers it (R4.3).
enum HistoryOutcome {
  all('all', 'All'),
  donated('donated', 'Donated'),
  deferred('deferred', 'Deferred'),
  cancelled('cancelled', 'Cancelled');

  const HistoryOutcome(this.wireValue, this.label);

  /// What the API's `outcome` filter is called.
  final String wireValue;
  final String label;
}

/// One page of the donor's finished visits (ten of them), newest first.
class HistoryPage {
  const HistoryPage({
    required this.records,
    required this.page,
    required this.lastPage,
  });

  final List<DonationHistoryRecord> records;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;
}

/// The visit the donor has in progress (R4.3): where they are checked in, the step they are waiting for, what to expect
/// from it, and the steps staff have recorded so far. The wording comes from the server, as on the web's Home.
class CurrentVisit {
  const CurrentVisit({
    required this.id,
    required this.facilityName,
    required this.startedAt,
    required this.statusLabel,
    required this.waitingFor,
    required this.instruction,
    required this.source,
    required this.stages,
  });

  final String id;
  final String facilityName;
  final DateTime startedAt;
  final String statusLabel;

  /// The step the donor waits for, for example `interview`; null when the visit names none.
  final String? waitingFor;
  final String instruction;

  /// `Blood drive` or `Facility visit`.
  final String source;
  final List<DonationTimelineStage> stages;

  /// The headline, worded as the web's Home does.
  String get title => waitingFor == null
      ? "You're checked in: visit in progress"
      : "You're checked in: waiting for $waitingFor";
}
