import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../core/network/api_errors.dart';
import '../../domain/models/donor_contact.dart';
import '../../domain/models/donor_models.dart';
import '../../domain/models/eligibility_details.dart';
import '../../domain/models/help_content.dart';
import '../../domain/models/notification_choices.dart';
import '../../domain/models/personal_information.dart';
import '../../domain/models/request_feed.dart';
import '../../domain/models/terms_document.dart';
import '../../domain/models/visit_history.dart';
import '../services/api_donor_service.dart';
import '../services/demo_donor_data_service.dart';
import '../../core/ormoc_time.dart';

/// Distinguishes an unfinished or failed directory read from a genuinely empty list.
enum DirectoryStatus { loading, ready, failed }

abstract interface class DonorRepository implements Listenable {
  bool get isLive;
  String? get syncError;
  Future<void> refresh();
  DirectoryStatus get facilitiesStatus;
  DirectoryStatus get drivesStatus;
  Future<DonorBloodRequest?> findBloodRequest(String reference);

  /// R7.4, B89: one page (ten) of the open requests the donor's blood can give toward, as the donor panel lists them.
  Future<RequestFeedPage> loadBloodRequestFeed({int page = 1});

  /// R7.4: one page of every published request, whatever the donor's blood type.
  Future<RequestFeedPage> loadAllBloodRequests({int page = 1});

  /// R2.4: live location sharing as the donor panel shows it.
  Future<bool> loadLocationSharing();

  /// R2.4: turn sharing on or off. Throws [ApiActionException] with the reason.
  Future<bool> setLocationSharing(bool consented);

  /// R2.4, R2.8: report one position; the server keeps the nearest barangay only. Throws [ApiActionException].
  Future<bool> reportLocation(double latitude, double longitude);
  List<BloodFacility> getFacilities();
  List<DonorBloodRequest> getBloodRequests();
  bool toggleRequestPledge(String reference);
  List<BloodDrive> getBloodDrives();

  /// R5.3-EX14: say whether the donor will attend. Returns whether they are now on the list; throws
  /// [ApiActionException] with the reason when it is refused.
  Future<bool> setDriveWillingness(String driveId, {required bool willing});
  List<DonorNotificationItem> getNotifications();
  void markNotificationAsRead(String id);
  void markNotificationAsUnread(String id);
  void markAllNotificationsAsRead();
  List<TrustedDeviceRecord> getTrustedDevices();

  /// Revokes another device or throws [ApiActionException] with the refusal.
  Future<void> revokeTrustedDevice(String id);

  /// R4.3, R6.3: the Eligibility view's details, read when it opens.
  Future<EligibilityDetails> loadEligibility();

  /// R4.3: the visit in progress, read when the Home opens; null when there is none.
  Future<CurrentVisit?> loadCurrentVisit();

  /// R4.3: the years the history can be filtered by, newest first.
  Future<List<int>> loadHistoryYears();

  /// R4.3: one page (ten) of finished visits, filtered on the server as the web's History page is.
  Future<HistoryPage> loadHistoryPage({
    HistoryOutcome outcome = HistoryOutcome.all,
    int? year,
    int page = 1,
  });

  /// R1.8: choose a new password. Throws [ApiActionException] with the reason, by field when the server gives one.
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmation,
  });

  /// R1.11: the donor's own contacts, read when the view opens.
  Future<List<DonorContact>> loadContacts();

  /// R1.11: remove one of the donor's own contacts. Throws [ApiActionException] with the reason.
  Future<void> removeContact(int id);

  /// R6.1-EX3: turn delivery of operational notices to one contact on or off. Throws [ApiActionException].
  Future<DonorContact> setContactDelivery(int id, {required bool notify});

  /// R1.23: send a code to a contact to add, or to one of the donor's own that is not verified, after checking the
  /// current password. Throws [ApiActionException], by field when the server gives one.
  Future<ContactCodeSent> sendContactCode(String contact, String password);

  /// R1.23: enter the code that was sent; the contact it was sent for becomes the donor's, verified. Throws
  /// [ApiActionException].
  Future<DonorContact> addContact(String code);

  /// R4.3: the donor's own recorded details, read when the view opens.
  Future<PersonalInformation> loadPersonalInformation();

  /// R6.3: the FAQ and the donation guide, read when the view opens. The app holds no copy of the text.
  Future<HelpContent> loadHelp();

  /// R1.15, D26: the official Terms and Data Privacy Notice, read again after they were accepted. The app holds no copy.
  Future<TermsDocument> loadTerms();

  /// R6.4: what the donor hears about.
  Future<NotificationChoices> loadNotificationChoices();

  /// R6.4: switch groups; sends the state of every group. Throws [ApiActionException] with the reason.
  Future<NotificationChoices> saveNotificationChoices(Map<String, bool> groups);

  /// R6.4: pause every reminder and update for [amount] of [unit], as the donor chose. Throws [ApiActionException] with
  /// the reason (a number below 1, a break over a year).
  Future<NotificationChoices> startNotificationBreak(
    int amount,
    BreakUnit unit,
  );

  /// R6.4: end the break early. Throws [ApiActionException] with the reason.
  Future<NotificationChoices> endNotificationBreak();
}

/// Backed by live Laravel API endpoints with explicitly surfaced sync errors.
class ApiDonorRepository with ChangeNotifier implements DonorRepository {
  ApiDonorRepository({required this.apiService});

  final ApiDonorService apiService;

  List<BloodFacility> _facilities = [];
  List<DonorBloodRequest> _bloodRequests = [];
  List<BloodDrive> _bloodDrives = [];
  List<DonorNotificationItem> _notifications = [];
  List<TrustedDeviceRecord> _devices = [];
  String? _syncError;
  DirectoryStatus _facilitiesStatus = DirectoryStatus.loading;
  DirectoryStatus _drivesStatus = DirectoryStatus.loading;
  Future<void>? _refreshInFlight;
  final _firstRequestPageInFlight = <String?, Future<RequestFeedPage>>{};

  @override
  DirectoryStatus get facilitiesStatus => _facilitiesStatus;

  @override
  DirectoryStatus get drivesStatus => _drivesStatus;

  @override
  bool get isLive => true;

  @override
  String? get syncError => _syncError;

  @override
  Future<void> refresh() {
    return _refreshInFlight ??= _refresh().whenComplete(() {
      _refreshInFlight = null;
    });
  }

  Future<void> _refresh() async {
    _facilitiesStatus = DirectoryStatus.loading;
    _drivesStatus = DirectoryStatus.loading;
    _syncError = null;
    notifyListeners();
    // Read in parallel so retries (B109) do not stack their backoff delays.
    final failures = <String>[];
    Future<void> load<T>(
      Future<T> Function() read,
      void Function(T value) keep, {
      void Function(DirectoryStatus status)? setStatus,
    }) async {
      try {
        keep(await read());
        setStatus?.call(DirectoryStatus.ready);
      } on DioException catch (error) {
        failures.add(_errorMessage(error));
        setStatus?.call(DirectoryStatus.failed);
      } on FormatException {
        failures.add(
          'The server returned an unreadable response. Please retry.',
        );
        setStatus?.call(DirectoryStatus.failed);
      }
      _syncError = failures.isEmpty ? null : failures.toSet().join('\n');
      notifyListeners();
    }

    await Future.wait([
      load(
        apiService.getBloodDrives,
        (value) => _bloodDrives = value,
        setStatus: (status) => _drivesStatus = status,
      ),
      load(
        apiService.getFacilities,
        (value) => _facilities = value,
        setStatus: (status) => _facilitiesStatus = status,
      ),
      load(apiService.getNotifications, (value) => _notifications = value),
      load(apiService.getTrustedDevices, (value) => _devices = value),
    ]);
    // The same message from several reads (no connection) is told once.
    _syncError = failures.isEmpty ? null : failures.toSet().join('\n');
    notifyListeners();
  }

  @override
  Future<DonorBloodRequest?> findBloodRequest(String reference) async {
    final token = apiService.client.token;
    try {
      final request = await apiService.getDonorBloodRequest(reference);
      _bloodRequests = [
        request,
        ..._bloodRequests.where((item) => item.reference != request.reference),
      ];
      _syncError = null;
      notifyListeners();
      return request;
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        // The stale card's follow-up refresh must read after the 404.
        _firstRequestPageInFlight.remove(token);
      }
      _syncError = _errorMessage(error);
      notifyListeners();
      rethrow;
    }
  }

  @override
  Future<RequestFeedPage> loadAllBloodRequests({int page = 1}) =>
      apiService.getAllBloodRequests(page: page);

  @override
  Future<RequestFeedPage> loadBloodRequestFeed({int page = 1}) {
    if (page != 1) return apiService.getBloodRequestFeed(page: page);

    // Home and Requests can ask for page one together. Keep only pending reads,
    // and never share them across authenticated sessions.
    final token = apiService.client.token;
    return _firstRequestPageInFlight.putIfAbsent(token, () {
      late final Future<RequestFeedPage> pending;
      pending = apiService.getBloodRequestFeed().whenComplete(() {
        if (identical(_firstRequestPageInFlight[token], pending)) {
          _firstRequestPageInFlight.remove(token);
        }
      });
      return pending;
    });
  }

  @override
  Future<bool> loadLocationSharing() => apiService.getLocationSharing();

  @override
  Future<bool> setLocationSharing(bool consented) => _asAction(
    () => apiService.setLocationSharing(consented),
    'Your location choice could not be saved. Please try again.',
  );

  @override
  Future<bool> reportLocation(double latitude, double longitude) => _asAction(
    () => apiService.reportLocation(latitude, longitude),
    'Your location could not be shared. Please try again.',
  );

  @override
  List<BloodFacility> getFacilities() => List.unmodifiable(_facilities);

  @override
  List<DonorBloodRequest> getBloodRequests() =>
      List.unmodifiable(_bloodRequests);

  @override
  bool toggleRequestPledge(String reference) {
    throw UnsupportedError(
      'Request pledges are not part of the R7.4 donor API.',
    );
  }

  @override
  List<BloodDrive> getBloodDrives() => List.unmodifiable(_bloodDrives);

  /// A second tap while the first is still on its way joins it instead of sending another call. Asking for a state is
  /// harmless to repeat, but two calls would double the work and the messages.
  final _willingnessInFlight = <String, Future<bool>>{};

  @override
  Future<bool> setDriveWillingness(String driveId, {required bool willing}) {
    final running = _willingnessInFlight[driveId];
    if (running != null) return running;
    final change = _setDriveWillingness(driveId, willing);
    _willingnessInFlight[driveId] = change;
    return change.whenComplete(() => _willingnessInFlight.remove(driveId));
  }

  Future<bool> _setDriveWillingness(String driveId, bool willing) async {
    try {
      final drive = await apiService.setDriveWillingness(
        driveId,
        willing: willing,
      );
      final index = _bloodDrives.indexWhere((d) => d.id == driveId);
      if (index != -1) {
        // The answer only changes the donor's own flags; the response can come back
        // without the host logo, so keep the drive already on screen.
        _bloodDrives[index] = _bloodDrives[index].copyWith(
          isWilling: drive.isWilling,
          canVote: drive.canVote,
          voteBlockedReason: drive.voteBlockedReason,
        );
      }
      _syncError = null;
      notifyListeners();
      return drive.isWilling;
    } on DioException catch (error) {
      // The reason is the web's own sentence ("You are not eligible to donate on this drive's date.").
      throw ApiActionException.from(
        error,
        fallback: 'Your response could not be saved. Please try again.',
      );
    }
  }

  @override
  List<DonorNotificationItem> getNotifications() =>
      List.unmodifiable(_notifications);

  @override
  void markNotificationAsRead(String id) =>
      unawaited(_setNotificationRead(id, isRead: true));

  @override
  void markNotificationAsUnread(String id) =>
      unawaited(_setNotificationRead(id, isRead: false));

  @override
  void markAllNotificationsAsRead() {
    final previous = List<DonorNotificationItem>.of(_notifications);
    _notifications = [for (final n in _notifications) n.copyWith(isRead: true)];
    notifyListeners();
    unawaited(_persistAllNotificationsRead(previous));
  }

  @override
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmation,
  }) async {
    try {
      return await apiService.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmation: confirmation,
      );
    } on DioException catch (error) {
      throw ApiActionException.from(
        error,
        fallback: 'Your password could not be changed. Please try again.',
      );
    }
  }

  @override
  Future<List<DonorContact>> loadContacts() => apiService.getContacts();

  @override
  Future<void> removeContact(int id) async {
    try {
      await apiService.removeContact(id);
    } on DioException catch (error) {
      throw ApiActionException.from(
        error,
        fallback: 'The contact could not be removed. Please try again.',
      );
    }
  }

  Future<T> _asAction<T>(Future<T> Function() call, String fallback) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiActionException.from(error, fallback: fallback);
    }
  }

  @override
  Future<DonorContact> setContactDelivery(int id, {required bool notify}) =>
      _asAction(
        () => apiService.setContactNotify(id, notify),
        'Your choice could not be saved. Please try again.',
      );

  @override
  Future<ContactCodeSent> sendContactCode(String contact, String password) =>
      _asAction(
        () => apiService.sendContactCode(contact, password),
        'The code could not be sent. Please try again.',
      );

  @override
  Future<DonorContact> addContact(String code) => _asAction(
    () => apiService.addContact(code),
    'The contact could not be added. Please try again.',
  );

  @override
  Future<PersonalInformation> loadPersonalInformation() =>
      apiService.getPersonalInformation();

  @override
  Future<HelpContent> loadHelp() => apiService.getHelp();

  @override
  Future<TermsDocument> loadTerms() => apiService.getTerms();

  @override
  Future<NotificationChoices> loadNotificationChoices() =>
      apiService.getNotificationChoices();

  @override
  Future<NotificationChoices> saveNotificationChoices(
    Map<String, bool> groups,
  ) => _asAction(
    () => apiService.saveNotificationChoices(groups),
    'Your choices could not be saved. Please try again.',
  );

  @override
  Future<NotificationChoices> startNotificationBreak(
    int amount,
    BreakUnit unit,
  ) => _asAction(
    () => apiService.startNotificationBreak(amount, unit),
    'The break could not be started. Please try again.',
  );

  @override
  Future<NotificationChoices> endNotificationBreak() => _asAction(
    apiService.endNotificationBreak,
    'The break could not be ended. Please try again.',
  );

  @override
  Future<EligibilityDetails> loadEligibility() => apiService.getEligibility();

  @override
  Future<CurrentVisit?> loadCurrentVisit() => apiService.getCurrentVisit();

  @override
  Future<List<int>> loadHistoryYears() => apiService.getHistoryYears();

  @override
  Future<HistoryPage> loadHistoryPage({
    HistoryOutcome outcome = HistoryOutcome.all,
    int? year,
    int page = 1,
  }) => apiService.getHistoryPage(outcome: outcome, year: year, page: page);

  @override
  List<TrustedDeviceRecord> getTrustedDevices() => List.unmodifiable(_devices);

  @override
  Future<void> revokeTrustedDevice(String id) async {
    await _asAction(
      () => apiService.revokeTrustedDevice(id),
      'The device could not be revoked. Please try again.',
    );
    _devices.removeWhere((d) => d.id == id);
    notifyListeners();
  }

  Future<void> _setNotificationRead(String id, {required bool isRead}) async {
    final index = _notifications.indexWhere((item) => item.id == id);
    if (index == -1) return;
    final previous = _notifications[index];
    if (previous.isRead == isRead) return;
    _notifications[index] = previous.copyWith(isRead: isRead);
    notifyListeners();

    try {
      final persist = isRead
          ? apiService.markNotificationAsRead
          : apiService.markNotificationAsUnread;
      await persist(id);
      _syncError = null;
    } on DioException catch (error) {
      if (index < _notifications.length && _notifications[index].id == id) {
        _notifications[index] = previous;
      }
      _syncError = _errorMessage(error);
    }
    notifyListeners();
  }

  Future<void> _persistAllNotificationsRead(
    List<DonorNotificationItem> previous,
  ) async {
    try {
      await apiService.markAllNotificationsAsRead();
      _syncError = null;
    } on DioException catch (error) {
      _notifications = previous;
      _syncError = _errorMessage(error);
    }
    notifyListeners();
  }

  String _errorMessage(DioException error) => describeApiError(
    error,
    fallback: 'Unable to synchronize with the Aima server. Check your connection and retry.',
  );
}

class DemoDonorRepository with ChangeNotifier implements DonorRepository {
  DemoDonorRepository(this._service) {
    _devices = List.of(_service.getTrustedDevices());
  }

  final DemoDonorDataService _service;
  late List<TrustedDeviceRecord> _devices;

  @override
  bool get isLive => false;

  @override
  String? get syncError => null;

  @override
  Future<void> refresh() async {}

  @override
  DirectoryStatus get facilitiesStatus => DirectoryStatus.ready;

  @override
  DirectoryStatus get drivesStatus => DirectoryStatus.ready;

  @override
  Future<DonorBloodRequest?> findBloodRequest(String reference) async {
    for (final request in _service.getBloodRequests()) {
      if (request.reference.toLowerCase() == reference.trim().toLowerCase()) {
        return request;
      }
    }
    return null;
  }

  // The offline demo has one list: every fixture is both scoped and "all".
  @override
  Future<RequestFeedPage> loadAllBloodRequests({int page = 1}) =>
      loadBloodRequestFeed(page: page);

  // The offline demo's fixtures, in one page; the server's feed pages ten at a time.
  @override
  Future<RequestFeedPage> loadBloodRequestFeed({int page = 1}) async {
    final requests = _service
        .getBloodRequests()
        .map((request) => request.summary)
        .toList();
    return RequestFeedPage(
      requests: requests,
      page: 1,
      lastPage: 1,
      total: requests.length,
    );
  }

  // The offline demo keeps its choice in memory and never reads a position; nothing here is a real account.
  bool _demoSharing = false;

  @override
  Future<bool> loadLocationSharing() async => _demoSharing;

  @override
  Future<bool> setLocationSharing(bool consented) async =>
      _demoSharing = consented;

  @override
  Future<bool> reportLocation(double latitude, double longitude) async =>
      _demoSharing;
  @override
  List<BloodFacility> getFacilities() => _service.getFacilities();

  @override
  List<DonorBloodRequest> getBloodRequests() => _service.getBloodRequests();

  @override
  bool toggleRequestPledge(String reference) {
    final result = _service.toggleRequestPledge(reference);
    notifyListeners();
    return result;
  }

  @override
  List<BloodDrive> getBloodDrives() => _service.getBloodDrives();

  @override
  Future<bool> setDriveWillingness(
    String driveId, {
    required bool willing,
  }) async {
    final result = _service.setDriveWillingness(driveId, willing);
    notifyListeners();
    return result;
  }

  @override
  List<DonorNotificationItem> getNotifications() => _service.getNotifications();

  @override
  void markNotificationAsUnread(String id) {
    _service.markNotificationAsUnread(id);
    notifyListeners();
  }

  @override
  void markNotificationAsRead(String id) {
    _service.markNotificationAsRead(id);
    notifyListeners();
  }

  @override
  void markAllNotificationsAsRead() {
    _service.markAllNotificationsAsRead();
    notifyListeners();
  }

  @override
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmation,
  }) async {
    if (currentPassword.isEmpty) {
      throw const ApiActionException(
        'Enter your current password.',
        fields: {'current_password': 'Enter your current password.'},
      );
    }
    return 'This is the demo, so no password changed.';
  }

  // The local demo keeps these in memory only; nothing here is a real account.
  bool _demoContactNotify = true;
  final Map<String, bool> _demoGroups = {
    'ELIGIBILITY': true,
    'BLOOD_REQUESTS': true,
    'DRIVE_ANNOUNCEMENTS': true,
    'DRIVE_CHANGES': true,
  };
  DateTime? _demoBreakUntil;

  DonorContact get _demoContact => DonorContact(
    id: 1,
    contact: 'demo@example.test',
    kind: 'EMAIL',
    verified: true,
    notify: _demoContactNotify,
    canRemove: false,
  );

  @override
  Future<List<DonorContact>> loadContacts() async => [_demoContact];

  // The local demo has no one to send a code to: it asks for the password as the server does, and adds nothing.
  @override
  Future<ContactCodeSent> sendContactCode(String contact, String password) async {
    if (password.isEmpty) {
      throw const ApiActionException(
        'Enter your current password.',
        fields: {'password': 'Enter your current password.'},
      );
    }
    return ContactCodeSent(
      contact: contact,
      expiresAt: DateTime.now().add(const Duration(minutes: 5)),
    );
  }

  @override
  Future<DonorContact> addContact(String code) async {
    throw const ApiActionException('This is the demo, so no contact was added.');
  }

  @override
  Future<DonorContact> setContactDelivery(
    int id, {
    required bool notify,
  }) async {
    _demoContactNotify = notify;
    return _demoContact;
  }

  static const _demoGroupText = {
    'ELIGIBILITY': (
      'Eligibility reminders',
      'A reminder the day before you can donate again.',
    ),
    'BLOOD_REQUESTS': (
      'Blood requests',
      'A published request your blood can give toward.',
    ),
    'DRIVE_ANNOUNCEMENTS': (
      'Drive announcements',
      'A blood drive you can attend, when it is announced and the evening before.',
    ),
    'DRIVE_CHANGES': (
      'Drive changes',
      'A blood drive that is rescheduled, cancelled or back on.',
    ),
  };

  NotificationChoices get _demoChoices {
    final until = _demoBreakUntil;
    return NotificationChoices(
      groups: [
        for (final entry in _demoGroupText.entries)
          NotificationGroupChoice(
            key: entry.key,
            label: entry.value.$1,
            description: entry.value.$2,
            enabled: _demoGroups[entry.key] ?? true,
          ),
      ],
      breakUntil: until != null && until.isAfter(DateTime.now()) ? until : null,
    );
  }

  // The help text lives on the server, not in the app, so the offline demo has none to show.
  @override
  Future<HelpContent> loadHelp() async => throw const ApiActionException(
    'The help is read from the server, which the demo does not use.',
  );

  @override
  Future<TermsDocument> loadTerms() async => throw const ApiActionException(
    'The Terms are read from the server, which the demo does not use.',
  );

  @override
  Future<PersonalInformation> loadPersonalInformation() async =>
      const PersonalInformation(
        fullName: 'Aima Demo Donor',
        birthdate: null,
        sex: null,
        address: 'Demo barangay, Ormoc City, Leyte',
      );

  @override
  Future<NotificationChoices> loadNotificationChoices() async => _demoChoices;

  @override
  Future<NotificationChoices> saveNotificationChoices(
    Map<String, bool> groups,
  ) async {
    _demoGroups.addAll(groups);
    return _demoChoices;
  }

  @override
  Future<NotificationChoices> startNotificationBreak(
    int amount,
    BreakUnit unit,
  ) async {
    if (amount < 1) {
      throw const ApiActionException('Choose a whole number of 1 or more.');
    }
    const tooLong = ApiActionException('A break can last up to 1 year.');
    if (amount > 366) throw tooLong;

    final now = DateTime.now();
    final until = switch (unit) {
      BreakUnit.days => now.copyWith(day: now.day + amount),
      BreakUnit.weeks => now.copyWith(day: now.day + amount * 7),
      BreakUnit.months => _demoBreakMonthEnd(now, amount),
    };
    if (until.isAfter(now.copyWith(year: now.year + 1))) throw tooLong;
    _demoBreakUntil = until;
    return _demoChoices;
  }

  DateTime _demoBreakMonthEnd(DateTime now, int amount) {
    final month = now.month + amount;
    final lastDay = DateTime(now.year, month + 1, 0).day;
    return now.copyWith(month: month, day: now.day.clamp(1, lastDay));
  }

  @override
  Future<NotificationChoices> endNotificationBreak() async {
    _demoBreakUntil = null;
    return _demoChoices;
  }

  @override
  Future<void> removeContact(int id) async {
    throw const ApiActionException(
      'You cannot remove your last verified contact.',
    );
  }

  // The local demo has no visit in progress and every fixture visit is a donation.
  @override
  Future<CurrentVisit?> loadCurrentVisit() async => null;

  @override
  Future<List<int>> loadHistoryYears() async {
    final years =
        _service
            .getDonationHistory()
            .map((record) => ormocClock(record.donationDate).year)
            .toSet()
            .toList()
          ..sort((a, b) => b.compareTo(a));
    return years;
  }

  @override
  Future<HistoryPage> loadHistoryPage({
    HistoryOutcome outcome = HistoryOutcome.all,
    int? year,
    int page = 1,
  }) async {
    final records =
        outcome == HistoryOutcome.all || outcome == HistoryOutcome.donated
        ? _service
              .getDonationHistory()
              .where(
                (record) =>
                    year == null ||
                    ormocClock(record.donationDate).year == year,
              )
              .toList()
        : <DonationHistoryRecord>[];
    return HistoryPage(records: records, page: 1, lastPage: 1);
  }

  @override
  Future<EligibilityDetails> loadEligibility() async {
    return EligibilityDetails(
      status: 'eligible',
      summary: 'Ready for screening',
      eligibleDate: DateTime.now(),
      daysSinceDonation: 84,
    );
  }

  @override
  List<TrustedDeviceRecord> getTrustedDevices() => List.unmodifiable(_devices);

  @override
  Future<void> revokeTrustedDevice(String id) async {
    _devices.removeWhere((dev) => dev.id == id);
    notifyListeners();
  }
}
