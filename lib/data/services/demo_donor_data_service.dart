import '../../domain/models/donor_models.dart';

/// In-memory mock data fixture service providing realistic Ormoc City blood
/// donation data according to the donor mobile specifications.
class DemoDonorDataService {
  DemoDonorDataService() {
    _bloodDrives = [
      BloodDrive(
        id: 'DRV-2026-01',
        venue: 'Superdome Hall B, Ormoc City',
        address: 'Real St., Brgy. District 1, Ormoc City, Leyte',
        mapsQuery: 'Real St., Brgy. District 1, Ormoc City, Leyte',
        organizer: 'PRC Ormoc Chapter & LGU Ormoc City Health Office',
        partners: const [],
        organizationPartners: const [],
        phase: 'Upcoming',
        startDate: DateTime.now().add(const Duration(days: 5, hours: 8)),
        endDate: DateTime.now().add(const Duration(days: 5, hours: 15)),
        isWilling: true,
        canVote: false,
        voteBlockedReason: 'You are on the list for this drive.',
      ),
      BloodDrive(
        id: 'DRV-2026-02',
        venue: '2nd Floor Activity Center, SM Center Ormoc',
        address: 'Real St. cor. Hermosilla St., Ormoc City, Leyte',
        mapsQuery: 'Real St. cor. Hermosilla St., Ormoc City, Leyte',
        organizer: 'Philippine Red Cross Ormoc City Chapter',
        partners: const [],
        organizationPartners: const [],
        phase: 'Upcoming',
        startDate: DateTime.now().add(const Duration(days: 12, hours: 10)),
        endDate: DateTime.now().add(const Duration(days: 12, hours: 16)),
        isWilling: false,
        canVote: true,
        voteBlockedReason: null,
      ),
      BloodDrive(
        id: 'DRV-2026-03',
        venue: 'Gymnasium, Eastern Visayas State University - OCC',
        address: 'Brgy. Cogon, Ormoc City, Leyte',
        mapsQuery: 'Brgy. Cogon, Ormoc City, Leyte',
        organizer: 'EVSU-OCC Red Cross Youth Council & PRC Ormoc',
        partners: const [],
        organizationPartners: const [],
        phase: 'Upcoming',
        startDate: DateTime.now().add(const Duration(days: 20, hours: 8)),
        endDate: DateTime.now().add(const Duration(days: 20, hours: 14)),
        isWilling: false,
        canVote: true,
        voteBlockedReason: null,
      ),
    ];

    _notifications = [
      DonorNotificationItem(
        id: 'NOTIF-001',
        title: 'Urgent Blood Match: O+ Needed',
        body: 'Ormoc District Hospital has published an emergency need for O+ Whole Blood (Ref: REQ-2026-0042).',
        category: NotificationCategory.match,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
        targetReference: 'REQ-2026-0042',
      ),
      DonorNotificationItem(
        id: 'NOTIF-002',
        title: 'Blood Drive Reminder',
        body: 'Ormoc City Superdome Mobile Blood Drive is this coming weekend. Thank you for pledging to attend!',
        category: NotificationCategory.drive,
        createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
        isRead: false,
        targetReference: 'DRV-2026-01',
      ),
      DonorNotificationItem(
        id: 'NOTIF-003',
        title: 'Donation Eligibility Update',
        body: 'You will be eligible for your next whole blood donation in 18 days. Keep your iron levels optimal.',
        category: NotificationCategory.eligibility,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        isRead: true,
      ),
      DonorNotificationItem(
        id: 'NOTIF-004',
        title: 'Security: Device Verified',
        body: 'Your device was successfully authorized and registered under your trusted devices list.',
        category: NotificationCategory.security,
        createdAt: DateTime.now().subtract(const Duration(days: 6)),
        isRead: true,
      ),
    ];
    _initBloodRequests();
  }

  late List<BloodDrive> _bloodDrives;
  late List<DonorNotificationItem> _notifications;
  late List<DonorBloodRequest> _bloodRequests;

  void _initBloodRequests() {
    _bloodRequests = [
      DonorBloodRequest(
        reference: 'REQ-2026-0042',
        facilityName: 'Ormoc District Hospital',
        bloodGroup: BloodGroup.oPositive,
        component: 'Whole Blood',
        donationsNeeded: 2,
        donationsOngoing: 1,
        unitsReadyOnSite: 1,
        status: 'PENDING',
        publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
        isEmergency: true,
      ),
      DonorBloodRequest(
        reference: 'REQ-2026-0048',
        facilityName: 'OSPA-Farmers Medical Center',
        bloodGroup: BloodGroup.aPositive,
        component: 'Packed RBC',
        donationsNeeded: 3,
        donationsOngoing: 2,
        unitsReadyOnSite: 0,
        status: 'PENDING',
        publishedAt: DateTime.now().subtract(const Duration(hours: 8)),
        isEmergency: false,
      ),
      DonorBloodRequest(
        reference: 'REQ-2026-0051',
        facilityName: 'Philippine Red Cross - Ormoc Chapter',
        bloodGroup: BloodGroup.bPositive,
        component: 'Platelets',
        donationsNeeded: 1,
        donationsOngoing: 1,
        unitsReadyOnSite: 2,
        status: 'IN PROGRESS',
        publishedAt: DateTime.now().subtract(const Duration(days: 1)),
        isEmergency: false,
      ),
      DonorBloodRequest(
        reference: 'REQ-2026-0039',
        facilityName: 'Clinica Genzon Ormoc',
        bloodGroup: BloodGroup.oNegative,
        component: 'Whole Blood',
        donationsNeeded: 2,
        donationsOngoing: 0,
        unitsReadyOnSite: 0,
        status: 'PENDING',
        publishedAt: DateTime.now().subtract(const Duration(hours: 12)),
        isEmergency: true,
      ),
    ];
  }

  List<BloodFacility> getFacilities() {
    return [
      const BloodFacility(
        id: 'BSF-PRC-ORM',
        name: 'Philippine Red Cross - Ormoc Chapter',
        address: 'Lilia C. Tan Bldg., Bonifacio St., Ormoc City',
        contactNumber: '(053) 561-4567 / 0917-123-4567',
        operatingHours: 'Open 24/7 for Emergency Blood Services',
        distanceKm: 1.2,
        scarcities: [
          FacilityScarcityItem(
            label: 'O+ — Whole Blood',
            text: 'Critical low supply — 1 units left',
            urgency: ScarcityUrgency.critical,
          ),
          FacilityScarcityItem(
            label: 'O- — Packed RBC',
            text: 'Critical low supply — 0 units left',
            urgency: ScarcityUrgency.critical,
          ),
          FacilityScarcityItem(
            label: 'A+ — Whole Blood',
            text: 'Donation needed — 3 units available',
            urgency: ScarcityUrgency.low,
          ),
          FacilityScarcityItem(
            label: 'B+ — Whole Blood',
            text: '7 units available',
            urgency: ScarcityUrgency.adequate,
          ),
          FacilityScarcityItem(
            label: 'AB+ — Platelets',
            text: '4 units available',
            urgency: ScarcityUrgency.adequate,
          ),
        ],
      ),
      const BloodFacility(
        id: 'BSF-ODH-COG',
        name: 'Ormoc District Hospital Blood Station',
        address: 'Brgy. Cogon, Ormoc City, Leyte',
        contactNumber: '(053) 255-2244',
        operatingHours: 'Daily: 8:00 AM - 5:00 PM (Emergency 24/7)',
        distanceKm: 3.4,
        scarcities: [
          FacilityScarcityItem(
            label: 'O+ — Whole Blood',
            text: 'Donation needed — 2 units available',
            urgency: ScarcityUrgency.low,
          ),
          FacilityScarcityItem(
            label: 'A+ — Whole Blood',
            text: '5 units available',
            urgency: ScarcityUrgency.adequate,
          ),
          FacilityScarcityItem(
            label: 'B+ — Packed RBC',
            text: 'Donation needed — 2 units available',
            urgency: ScarcityUrgency.low,
          ),
          FacilityScarcityItem(
            label: 'AB+ — Whole Blood',
            text: 'Donation needed — 1 units available',
            urgency: ScarcityUrgency.low,
          ),
        ],
      ),
      const BloodFacility(
        id: 'BSF-OSPA-CAN',
        name: 'OSPA-Farmers Medical Center Blood Station',
        address: 'Can-adieng, Ormoc City, Leyte',
        contactNumber: '(053) 561-8899',
        operatingHours: 'Daily: 8:00 AM - 6:00 PM',
        distanceKm: 2.1,
        scarcities: [
          FacilityScarcityItem(
            label: 'O+ — Whole Blood',
            text: 'Critical low supply — 0 units left',
            urgency: ScarcityUrgency.critical,
          ),
          FacilityScarcityItem(
            label: 'A+ — Packed RBC',
            text: 'Donation needed — 2 units available',
            urgency: ScarcityUrgency.low,
          ),
          FacilityScarcityItem(
            label: 'B+ — Whole Blood',
            text: '6 units available',
            urgency: ScarcityUrgency.adequate,
          ),
        ],
      ),
    ];
  }

  List<DonorBloodRequest> getBloodRequests() {
    return List.unmodifiable(_bloodRequests);
  }

  bool toggleRequestPledge(String reference) {
    final index = _bloodRequests.indexWhere((r) => r.reference == reference);
    if (index == -1) return false;
    final req = _bloodRequests[index];
    final newPledged = !req.isPledged;
    final newOngoing = req.donationsOngoing + (newPledged ? 1 : -1);
    final newNeeded = (req.donationsNeeded + (newPledged ? -1 : 1)).clamp(
      0,
      999,
    );
    _bloodRequests[index] = req.copyWith(
      isPledged: newPledged,
      donationsOngoing: newOngoing.clamp(0, 999),
      donationsNeeded: newNeeded,
    );
    return newPledged;
  }

  List<BloodDrive> getBloodDrives() {
    return List.unmodifiable(_bloodDrives);
  }

  bool setDriveWillingness(String driveId, bool willing) {
    final index = _bloodDrives.indexWhere((drive) => drive.id == driveId);
    if (index == -1) return false;

    _bloodDrives[index] = _bloodDrives[index].copyWith(
      isWilling: willing,
      canVote: !willing,
      voteBlockedReason: willing ? 'You are on the list for this drive.' : null,
    );
    return willing;
  }

  List<DonationHistoryRecord> getDonationHistory() {
    return [
      DonationHistoryRecord(
        id: 'DON-2026-001',
        facilityName: 'Philippine Red Cross - Ormoc Chapter',
        donationDate: DateTime(2026, 1, 15, 9, 30),
        bloodGroup: BloodGroup.oPositive,
        outcome: 'donated',
        stages: [
          DonationTimelineStage(
            stageName: 'Applied',
            description: 'Registered at PRC Ormoc reception desk.',
            occurredAt: DateTime(2026, 1, 15, 8, 45),
          ),
          DonationTimelineStage(
            stageName: 'Interview & Examination',
            description:
                'Donor screening and vitals assessment successfully cleared.',
            occurredAt: DateTime(2026, 1, 15, 9, 10),
          ),
          DonationTimelineStage(
            stageName: 'Donated',
            description: '450 mL whole blood collection completed.',
            occurredAt: DateTime(2026, 1, 15, 9, 35),
          ),
        ],
      ),
      DonationHistoryRecord(
        id: 'DON-2025-003',
        facilityName: 'Ormoc District Hospital Blood Station',
        donationDate: DateTime(2025, 10, 2, 10, 15),
        bloodGroup: BloodGroup.oPositive,
        outcome: 'donated',
        stages: [
          DonationTimelineStage(
            stageName: 'Applied',
            description: 'Registered at ODH Blood Station.',
            occurredAt: DateTime(2025, 10, 2, 9, 30),
          ),
          DonationTimelineStage(
            stageName: 'Screening',
            description: 'Medical history and physical examination cleared.',
            occurredAt: DateTime(2025, 10, 2, 9, 50),
          ),
          DonationTimelineStage(
            stageName: 'Donated',
            description: 'Standard whole blood donation completed.',
            occurredAt: DateTime(2025, 10, 2, 10, 20),
          ),
        ],
      ),
      DonationHistoryRecord(
        id: 'DON-2025-002',
        facilityName: 'SM Center Ormoc Mobile Blood Drive',
        donationDate: DateTime(2025, 6, 18, 11, 0),
        bloodGroup: BloodGroup.oPositive,
        outcome: 'donated',
        stages: [
          DonationTimelineStage(
            stageName: 'Applied',
            description: 'Registered at mobile blood drive kiosk.',
            occurredAt: DateTime(2025, 6, 18, 10, 20),
          ),
          DonationTimelineStage(
            stageName: 'Screening',
            description: 'Hemoglobin and blood pressure checked.',
            occurredAt: DateTime(2025, 6, 18, 10, 40),
          ),
          DonationTimelineStage(
            stageName: 'Donated',
            description: 'Whole blood donation successfully accepted.',
            occurredAt: DateTime(2025, 6, 18, 11, 5),
          ),
        ],
      ),
      DonationHistoryRecord(
        id: 'DON-2025-001',
        facilityName: 'Ormoc City Superdome Mobile Blood Drive',
        donationDate: DateTime(2025, 2, 10, 9, 45),
        bloodGroup: BloodGroup.oPositive,
        outcome: 'donated',
        stages: [
          DonationTimelineStage(
            stageName: 'Applied',
            description: 'Registered at Superdome donation center.',
            occurredAt: DateTime(2025, 2, 10, 9, 0),
          ),
          DonationTimelineStage(
            stageName: 'Screening',
            description: 'Health assessment completed by PRC medical team.',
            occurredAt: DateTime(2025, 2, 10, 9, 20),
          ),
          DonationTimelineStage(
            stageName: 'Donated',
            description: 'Whole blood donation completed.',
            occurredAt: DateTime(2025, 2, 10, 9, 50),
          ),
        ],
      ),
    ];
  }

  List<DonorNotificationItem> getNotifications() {
    return List.unmodifiable(_notifications);
  }

  void markNotificationAsRead(String id) {
    final index = _notifications.indexWhere((notif) => notif.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  void markNotificationAsUnread(String id) {
    final index = _notifications.indexWhere((notif) => notif.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: false);
    }
  }

  void markAllNotificationsAsRead() {
    _notifications = [
      for (final notif in _notifications) notif.copyWith(isRead: true),
    ];
  }

  List<TrustedDeviceRecord> getTrustedDevices() {
    return [
      TrustedDeviceRecord(
        id: 'DEV-001',
        label: 'Android Phone (Ormoc)',
        platform: 'Android',
        lastUsed: DateTime.now(),
        isCurrentDevice: true,
      ),
      TrustedDeviceRecord(
        id: 'DEV-002',
        label: 'Chrome Browser (Windows 11)',
        platform: 'Windows',
        lastUsed: DateTime.now().subtract(const Duration(days: 4)),
        isCurrentDevice: false,
      ),
    ];
  }
}
