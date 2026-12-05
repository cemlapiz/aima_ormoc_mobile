/// Presentation and domain models for the Donor User experience.
/// These models structure client state and mock fixtures according to the
/// donor-facing behavior specifications in `docs/developer-guide.md` and
/// `docs/agent-generated/mobile-donor-app-spec.md`.
library;

enum BloodGroup {
  oPositive('O+', 'Positive'),
  oNegative('O-', 'Negative'),
  aPositive('A+', 'Positive'),
  aNegative('A-', 'Negative'),
  bPositive('B+', 'Positive'),
  bNegative('B-', 'Negative'),
  abPositive('AB+', 'Positive'),
  abNegative('AB-', 'Negative');

  const BloodGroup(this.label, this.rh);
  final String label;
  final String rh;
}

enum ScarcityUrgency {
  critical('Critical', 'Donation urgently needed'),
  low('Low', 'Donation needed'),
  adequate('Adequate', 'Stock balanced');

  const ScarcityUrgency(this.label, this.actionText);
  final String label;
  final String actionText;
}

/// One component of a blood group's card (R5.4, B188): its units, and the server's full wording for them.
class FacilityScarcityLine {
  const FacilityScarcityLine({
    required this.component,
    required this.units,
    required this.text,
    required this.urgency,
  });

  final String component;

  /// The count, from the server; null only when a line arrives without one.
  final int? units;

  /// The server's own sentence ("Critical low supply \u2014 0 units left"), kept for a screen reader.
  final String text;
  final ScarcityUrgency urgency;

  bool get isCritical => urgency == ScarcityUrgency.critical;
}

/// A card: one blood group with the components the facility reports on, the critical ones first (R5.4, B188).
class FacilityScarcityGroup {
  const FacilityScarcityGroup({
    required this.bloodGroup,
    required this.urgency,
    required this.lines,
  });

  /// "O+"; empty when the published label has no blood group in it.
  final String bloodGroup;

  /// Critical when any component is.
  final ScarcityUrgency urgency;
  final List<FacilityScarcityLine> lines;

  /// Groups the flat entries by blood group, as the server's own groups are made: the offline demo and a server that
  /// predates the groups carry only the flat entries.
  static List<FacilityScarcityGroup> fromItems(
    List<FacilityScarcityItem> items,
  ) {
    final byGroup = <String, List<FacilityScarcityItem>>{};
    for (final item in items) {
      byGroup.putIfAbsent(item.bloodGroup, () => []).add(item);
    }
    return [
      for (final entry in byGroup.entries)
        FacilityScarcityGroup(
          bloodGroup: entry.key,
          urgency: entry.value.any((i) => i.urgency == ScarcityUrgency.critical)
              ? ScarcityUrgency.critical
              : entry.value.any((i) => i.urgency == ScarcityUrgency.low)
              ? ScarcityUrgency.low
              : ScarcityUrgency.adequate,
          lines: [
            for (final item in [
              ...entry.value.where(
                (i) => i.urgency == ScarcityUrgency.critical,
              ),
              ...entry.value.where((i) => i.urgency != ScarcityUrgency.critical),
            ])
              FacilityScarcityLine(
                component: item.component,
                units: int.tryParse(
                  RegExp(r'\d+').firstMatch(item.units)?.group(0) ?? '',
                ),
                text: item.text,
                urgency: item.urgency,
              ),
          ],
        ),
    ];
  }
}

/// Facility blood scarcity entry (R5.4), in the words the public pages show it: the combination ("O + — Whole blood")
/// and what is said about it ("Critical low supply — 2 units left", "Donation needed", "7 units available").
class FacilityScarcityItem {
  const FacilityScarcityItem({
    required this.label,
    required this.text,
    required this.urgency,
  });

  /// From the server's flags: a stockout or a count at or below the threshold is critical; a need above the
  /// threshold is low; stock shown as stock (alerts off) is adequate.
  factory FacilityScarcityItem.fromFlags({
    required String label,
    required String text,
    required bool critical,
    required bool alert,
  }) => FacilityScarcityItem(
    label: label,
    text: text,
    urgency: critical
        ? ScarcityUrgency.critical
        : (alert ? ScarcityUrgency.low : ScarcityUrgency.adequate),
  );

  final String label;
  final String text;
  final ScarcityUrgency urgency;

  /// The blood group in [label] ("O+" in "O+ — Whole blood"), or empty when
  /// the API sends a label without the combined form.
  String get bloodGroup {
    final (group, component) = _split(label);
    return component == null ? '' : group;
  }

  /// The component in [label] ("Whole blood"), or the whole label.
  String get component => _split(label).$2 ?? label;

  /// The scarcity sentence in [text] ("Critical low supply"), or empty when
  /// the API sends only a count.
  String get description {
    final (description, units) = _split(text);
    return units == null ? '' : description;
  }

  /// The count in [text] ("1 units left"), or the whole text.
  String get units => _split(text).$2 ?? text;

  // The API joins "<blood group> — <component>" and "<status> — <units>".
  static (String, String?) _split(String value) {
    final index = value.indexOf(' \u2014 ');
    return index < 0
        ? (value.trim(), null)
        : (value.substring(0, index).trim(), value.substring(index + 3).trim());
  }
}

/// One day of a facility's weekly hours, already worded ("Monday: 8:00 AM – 4:00 PM").
class FacilityHours {
  const FacilityHours({required this.day, required this.text});

  final String day;
  final String text;
}

/// A verified public contact of a facility: an email address or a phone number (R3.7).
class FacilityContact {
  const FacilityContact({required this.kind, required this.value});

  /// `EMAIL` or `PHONE_NUMBER`.
  final String kind;
  final String value;

  bool get isPhone => kind == 'PHONE_NUMBER';
}

/// Blood Service Facility in Ormoc City
class BloodFacility {
  const BloodFacility({
    required this.id,
    required this.name,
    required this.address,
    required this.contactNumber,
    required this.operatingHours,
    required this.distanceKm,
    required this.scarcities,
    this._scarcityGroups,
    this.logoUrl,
    this.initials = '',
    this.kindLabel = 'Blood bank',
    this.acceptsDonations = true,
    this.mapsQuery = '',
    this.workHours = const [],
    this.donationHours = const [],
    this.contacts = const [],
  });

  final String id;
  final String name;
  final String address;

  /// The facility's uploaded public logo, when available.
  final String? logoUrl;

  /// Up to two capitals from its name, from the server: drawn when it has no logo or the file will not load (B99).
  final String initials;

  /// The first public phone number, or empty.
  final String contactNumber;

  /// Today's published hours.
  final String operatingHours;
  final double? distanceKm;
  final List<FacilityScarcityItem> scarcities;
  final List<FacilityScarcityGroup>? _scarcityGroups;

  /// The facility's supply a card to a blood group (B188): the server's groups, or the flat [scarcities] grouped here
  /// when there are none (the offline demo, a server that predates them).
  List<FacilityScarcityGroup> get scarcityGroups =>
      _scarcityGroups ?? FacilityScarcityGroup.fromItems(scarcities);

  /// `Blood bank` or `Blood station`.
  final String kindLabel;

  /// False for a blood station, which does not collect donations (R3.1).
  final bool acceptsDonations;

  /// The facility's coordinates or its address: the target for the phone's maps app.
  final String mapsQuery;
  final List<FacilityHours> workHours;
  final List<FacilityHours> donationHours;
  final List<FacilityContact> contacts;
}

/// A blood bank the donor could give at for a request (R7.4, R3.4): where, how far, and when it takes donations.
class DonationLocation {
  const DonationLocation({
    required this.slug,
    required this.name,
    required this.address,
    required this.mapsQuery,
    required this.distanceKm,
    required this.isRequestingFacility,
    required this.hoursToday,
    required this.donationHours,
    required this.contacts,
  });

  final String slug;
  final String name;
  final String address;
  final String mapsQuery;

  /// Straight-line distance from the donor's home barangay; null when it has no usable pin.
  final double? distanceKm;
  final bool isRequestingFacility;
  final String hoursToday;
  final List<FacilityHours> donationHours;
  final List<FacilityContact> contacts;
}

/// Donor-tier aggregate blood request card (R7.4)
class DonorBloodRequest {
  const DonorBloodRequest({
    required this.reference,
    required this.facilityName,
    this.facilityLogoUrl,
    this.facilityInitials = '',
    required this.bloodGroup,
    required this.component,
    required this.donationsNeeded,
    required this.donationsOngoing,
    required this.unitsReadyOnSite,
    required this.status,
    required this.publishedAt,
    required this.isEmergency,
    this.isPledged = false,
    this.statusLabel,
    this.acceptsDonations = true,
    this.shareUrl,
    this.guidanceState = 'none',
    this.guidanceMessage,
    this.locations = const [],
  });

  final String reference;
  final String facilityName;

  /// The requesting facility's logo and initials (B99); neither when it is not available to the donor.
  final String? facilityLogoUrl;
  final String facilityInitials;
  final BloodGroup bloodGroup;
  final String component;
  final int donationsNeeded;
  final int donationsOngoing;
  final int unitsReadyOnSite;
  final String status;
  final DateTime publishedAt;
  final bool isEmergency;
  final bool isPledged;

  /// The status in words, as the public request page shows it (the code in [status] is for logic).
  final String? statusLabel;

  /// False when the requesting facility is a blood station, which does not collect donations (R3.1).
  final bool acceptsDonations;

  /// The link that shares the request's public card (R5.5); null once it is closed.
  final String? shareUrl;

  /// What the donor's own situation means for this request (R7.4): `visit` (a visit underway), `profile` (not eligible
  /// yet) or `none`, with the sentence to show.
  final String guidanceState;
  final String? guidanceMessage;

  /// The blood banks the donor could give at: the requesting bank first, then nearest to their home.
  final List<DonationLocation> locations;

  int get totalSlots => donationsNeeded + donationsOngoing + unitsReadyOnSite;
  double get progressRatio =>
      totalSlots == 0 ? 0 : (unitsReadyOnSite + donationsOngoing) / totalSlots;

  DonorBloodRequest copyWith({
    int? donationsNeeded,
    int? donationsOngoing,
    int? unitsReadyOnSite,
    String? status,
    bool? isPledged,
  }) {
    return DonorBloodRequest(
      reference: reference,
      facilityName: facilityName,
      facilityLogoUrl: facilityLogoUrl,
      facilityInitials: facilityInitials,
      bloodGroup: bloodGroup,
      component: component,
      donationsNeeded: donationsNeeded ?? this.donationsNeeded,
      donationsOngoing: donationsOngoing ?? this.donationsOngoing,
      unitsReadyOnSite: unitsReadyOnSite ?? this.unitsReadyOnSite,
      status: status ?? this.status,
      publishedAt: publishedAt,
      isEmergency: isEmergency,
      isPledged: isPledged ?? this.isPledged,
      statusLabel: statusLabel,
      acceptsDonations: acceptsDonations,
      shareUrl: shareUrl,
      guidanceState: guidanceState,
      guidanceMessage: guidanceMessage,
      locations: locations,
    );
  }
}

/// A blood drive as the donor sees it (R5.3), the server's projection of the donor panel's own: the schedule, venue,
/// host and partners, and the donor's own willingness with whether they can vote now and, if not, why. There is no
/// headcount and no other donor's vote (R5.3-EX17).
class BloodDrive {
  const BloodDrive({
    required this.id,
    required this.venue,
    required this.address,
    required this.mapsQuery,
    required this.organizer,
    this.organizerLogoUrl,
    this.organizerInitials = '',
    this.bannerUrl,
    required this.partners,
    required this.organizationPartners,
    required this.startDate,
    required this.endDate,
    required this.phase,
    required this.isWilling,
    required this.canVote,
    required this.voteBlockedReason,
  });

  final String id;
  final String venue;
  final String address;

  /// The venue's coordinates or its address: the target for the phone's maps app.
  final String mapsQuery;

  /// The hosting facility.
  final String organizer;

  /// The host's uploaded logo URL from the API, or null when unavailable.
  final String? organizerLogoUrl;

  /// Up to two capitals from the host's name, from the server (B99).
  final String organizerInitials;

  /// The drive's own cover photo (B187), or null when the host added none.
  final String? bannerUrl;

  /// Whether the drive has a cover photo to show.
  bool get hasCover => bannerUrl != null && bannerUrl!.isNotEmpty;

  /// Partner facilities that accepted, and named organizations.
  final List<String> partners;
  final List<String> organizationPartners;
  final DateTime startDate;
  final DateTime endDate;

  /// `Upcoming` or `Ongoing`.
  final String phase;

  /// This donor is on the list for the drive.
  final bool isWilling;

  /// This donor can mark themselves willing now; when not, [voteBlockedReason] says why.
  final bool canVote;
  final String? voteBlockedReason;

  BloodDrive copyWith({
    bool? isWilling,
    bool? canVote,
    String? voteBlockedReason,
  }) {
    return BloodDrive(
      id: id,
      venue: venue,
      address: address,
      mapsQuery: mapsQuery,
      organizer: organizer,
      organizerLogoUrl: organizerLogoUrl,
      organizerInitials: organizerInitials,
      bannerUrl: bannerUrl,
      partners: partners,
      organizationPartners: organizationPartners,
      startDate: startDate,
      endDate: endDate,
      phase: phase,
      isWilling: isWilling ?? this.isWilling,
      canVote: canVote ?? this.canVote,
      voteBlockedReason: voteBlockedReason,
    );
  }
}

/// Donation attempt timeline entry (R4.3 allow-listed columns only)
class DonationTimelineStage {
  const DonationTimelineStage({
    required this.stageName,
    required this.description,
    required this.occurredAt,
  });

  final String stageName;
  final String description;
  final DateTime occurredAt;
}

/// Donation history visit (R4.3)
class DonationHistoryRecord {
  const DonationHistoryRecord({
    required this.id,
    required this.facilityName,
    required this.donationDate,
    required this.bloodGroup,
    required this.stages,
    this.statusLabel,
    this.outcome,
  });

  final String id;
  final String facilityName;
  final DateTime donationDate;
  final BloodGroup? bloodGroup;
  final List<DonationTimelineStage> stages;

  /// How the visit ended, in the server's words (Donated, Deferred, Cancelled by donor...); null for the demo fixtures.
  final String? statusLabel;

  /// The server's outcome code: `donated`, `deferred` or `cancelled`.
  final String? outcome;
}

/// A single in-app notification shown to the donor.
enum NotificationCategory { match, eligibility, drive, security }

class DonorNotificationItem {
  const DonorNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
    required this.isRead,
    this.targetReference,
  });

  final String id;
  final String title;
  final String body;
  final NotificationCategory category;
  final DateTime createdAt;
  final bool isRead;
  final String? targetReference;

  DonorNotificationItem copyWith({bool? isRead}) {
    return DonorNotificationItem(
      id: id,
      title: title,
      body: body,
      category: category,
      createdAt: createdAt,
      isRead: isRead ?? this.isRead,
      targetReference: targetReference,
    );
  }
}

/// Trusted Device (R1.13)
class TrustedDeviceRecord {
  const TrustedDeviceRecord({
    required this.id,
    required this.label,
    required this.platform,
    required this.lastUsed,
    required this.isCurrentDevice,
  });

  final String id;
  final String label;
  final String platform;
  final DateTime? lastUsed;
  final bool isCurrentDevice;
}
