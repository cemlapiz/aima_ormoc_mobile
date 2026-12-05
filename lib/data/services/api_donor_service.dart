import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:aima_api_client/aima_api_client.dart';

import '../../core/network/api_client.dart';
import '../../domain/models/donor_models.dart';
import '../../domain/models/donor_contact.dart';
import '../../domain/models/donor_session.dart';
import '../../domain/models/eligibility_details.dart';
import '../../domain/models/help_content.dart';
import '../../domain/models/notification_choices.dart';
import '../../domain/models/personal_information.dart';
import '../../domain/models/request_feed.dart';
import '../../domain/models/password_reset.dart';
import '../../domain/models/terms_document.dart';
import '../../domain/models/visit_history.dart';

class ApiDonorService {
  ApiDonorService({required this.client});

  final ApiClient client;
  late final AimaApiClient _api = client.generated;

  Future<
    ({
      String? token,
      DonorSession? session,
      bool requiresOtp,
      String? otpReason,
      String? tempToken,
    })
  >
  login({required String email, required String password}) async {
    final deviceId = client.deviceId;
    if (deviceId == null) {
      throw StateError(
        'A device identifier must be initialized before sign-in.',
      );
    }

    final response = await _api.getAuthApi().authLogin(
      loginRequest: LoginRequest(
        (builder) => builder
          ..email = email.trim()
          ..password = password
          ..deviceId = deviceId,
      ),
    );
    final loginResult = response.data?.anyOf.values.values;
    if (loginResult == null || loginResult.isEmpty) {
      throw const FormatException('The API returned an empty login response.');
    }
    final challenge = loginResult.whereType<LoginChallengeResource>();
    if (challenge.isNotEmpty) {
      final challengeResponse = challenge.first;
      return (
        token: null,
        session: null,
        requiresOtp: true,
        otpReason: challengeResponse.otpReason,
        tempToken: challengeResponse.tempToken,
      );
    }

    final authenticated = loginResult.whereType<AuthSessionResource>();
    if (authenticated.isEmpty) {
      throw const FormatException(
        'The API returned an unsupported login response.',
      );
    }
    final authenticatedResponse = authenticated.first;
    final token = authenticatedResponse.accessToken;
    client.setToken(token);
    final session = _mapUserToSession(authenticatedResponse.user);

    return (
      token: token,
      session: session,
      requiresOtp: false,
      otpReason: null,
      tempToken: null,
    );
  }

  Future<({String token, DonorSession session})> verifyOtp({
    required String code,
    required String tempToken,
  }) async {
    final deviceId = client.deviceId;
    if (deviceId == null) {
      throw StateError(
        'A device identifier must be initialized before OTP verification.',
      );
    }

    final response = await _api.getAuthApi().authVerify(
      verifyLoginRequest: VerifyLoginRequest(
        (builder) => builder
          ..code = code
          ..tempToken = tempToken
          ..deviceId = deviceId,
      ),
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('The API returned an empty OTP response.');
    }
    final token = data.accessToken;
    client.setToken(token);

    final session = _mapUserToSession(data.user);

    return (token: token, session: session);
  }

  Future<DonorSession> getCurrentSession() async {
    final response = await _api.getAuthApi().authMe();
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty session response.',
      );
    }
    return _mapUserToSession(data.user);
  }

  Future<void> acceptTerms() async {
    await _api.getAuthApi().authAcceptTerms();
  }

  DonorSession _mapUserToSession(DonorUserResource user) {
    return DonorSession(
      displayName: user.displayName.isEmpty ? 'Donor' : user.displayName,
      email: user.email ?? '',
      donorId: user.donorId,
      // Null until a blood type has been recorded for the donor.
      bloodType: user.bloodType ?? '',
      // Null when no date applies (a lasting deferral), not "today".
      nextEligibleDate: DateTime.tryParse(user.eligibleDate ?? ''),
      totalDonations: user.totalDonations,
      liveLocationConsented: user.liveLocationConsented,
      termsAccepted: user.termsconditionsConsented,
      isDeactivated: user.activeStatus == 'DEACTIVATED',
      donorAccessVersion: user.donorAccessVersion,
      eligibilityStatus: user.eligibilityStatus,
      firstDonationOn: DateTime.tryParse(user.firstDonationOn ?? ''),
      lastDonationOn: DateTime.tryParse(user.lastDonationOn ?? ''),
      nextDonation: user.nextDonation,
    );
  }

  /// R4.3, R6.3: what the web's Eligibility page shows: the state, when it clears, and any deferral.
  Future<EligibilityDetails> getEligibility() async {
    final response = await _api.getDonorProfileApi().donorProfileEligibility();
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty eligibility response.',
      );
    }
    return EligibilityDetails(
      status: data.status,
      summary: data.summary,
      eligibleDate: DateTime.tryParse(data.eligibleDate ?? ''),
      deferral: data.deferral,
      deferralStatus: data.deferralStatus,
      deferredUntil: DateTime.tryParse(data.deferredUntil ?? ''),
      deferralEnded: data.deferralEnded,
      deferralFacility: data.deferralFacility,
      daysSinceDonation: data.daysSinceDonation,
      visit: data.visit == null
          ? null
          : EligibilityVisit(
              title: data.visit!.title,
              siteName: data.visit!.siteName,
              message: data.visit!.message,
            ),
      suggestions: data.suggestions == null
          ? null
          : EligibilitySuggestions(
              title: data.suggestions!.title,
              requests: data.suggestions!.requests,
              drives: data.suggestions!.drives,
              message: data.suggestions!.message,
            ),
      showDonationLocations: data.showDonationLocations,
      help: data.help
          .map(
            (entry) =>
                EligibilityHelpEntry(title: entry.title, text: entry.text),
          )
          .toList(),
    );
  }

  /// R1.8: choose a new password. The server asks for the current one and signs the donor's other devices out.
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmation,
  }) async {
    final response = await _api.getPasswordApi().passwordChange(
      changePasswordRequest: ChangePasswordRequest(
        (builder) => builder
          ..currentPassword = currentPassword
          ..password = newPassword
          ..passwordConfirmation = confirmation,
      ),
    );
    return response.data?.message ?? 'Your password was changed.';
  }

  /// R1.9: ask for a new password: an email address is sent a link, a mobile number a 6-digit code. The answer is the
  /// same whether or not an account matched.
  Future<PasswordResetAsked> requestPasswordReset(String contact) async {
    final response = await _api.getPasswordApi().passwordRequestReset(
      passwordResetRequest: PasswordResetRequest(
        (builder) => builder..contact = contact.trim(),
      ),
    );
    final data = response.data;
    return PasswordResetAsked(
      message:
          data?.message ??
          'If an account matches, a link to set a new password was sent.',
      usesCode: data?.method == 'code',
    );
  }

  /// R1.9: the code texted to a mobile number or emailed to an address. A right code returns the proof the new password is set with.
  Future<String> confirmPasswordResetCode({
    required String contact,
    required String code,
  }) async {
    final response = await _api.getPasswordApi().passwordConfirmCode(
      passwordResetCodeRequest: PasswordResetCodeRequest(
        (builder) => builder
          ..contact = contact.trim()
          ..code = code,
      ),
    );
    final proof = response.data?.proof;
    if (proof == null || proof.isEmpty) {
      throw const FormatException('The API returned an empty proof.');
    }
    return proof;
  }

  /// R1.9: sets the new password after a right code. The server trusts this phone and signs the donor in on it.
  Future<({String token, DonorSession session})> completePasswordReset({
    required String proof,
    required String password,
    required String confirmation,
  }) async {
    final deviceId = client.deviceId;
    if (deviceId == null) {
      throw StateError(
        'A device identifier must be initialized before a password reset.',
      );
    }
    final response = await _api.getPasswordApi().passwordCompleteReset(
      passwordResetCompleteRequest: PasswordResetCompleteRequest(
        (builder) => builder
          ..proof = proof
          ..password = password
          ..passwordConfirmation = confirmation
          ..deviceId = deviceId,
      ),
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('The API returned an empty sign-in.');
    }
    client.setToken(data.accessToken);
    return (token: data.accessToken, session: _mapUserToSession(data.user));
  }

  /// R6.3: the FAQ and the donation guide, the same text as the guest pages and the donor panel's Help page. Public.
  Future<HelpContent> getHelp() async {
    final data = (await _api.getHelpApi().helpShow()).data;
    if (data == null) {
      throw const FormatException('The API returned an empty help response.');
    }
    return HelpContent(
      notice: data.notice,
      categories: data.categories.toList(),
      faqs: data.faqs
          .map(
            (faq) => HelpFaq(
              id: faq.id,
              category: faq.category,
              question: faq.question,
              answer: faq.answer,
            ),
          )
          .toList(),
      requirements: data.requirements
          .map(
            (item) => HelpRequirement(
              title: item.title,
              description: item.description,
            ),
          )
          .toList(),
      steps: data.steps
          .map(
            (step) => HelpStep(
              step: step.step,
              phase: step.phase,
              title: step.title,
              description: step.description,
            ),
          )
          .toList(),
    );
  }

  /// R4.3: the donor's own recorded details, read-only.
  Future<PersonalInformation> getPersonalInformation() async {
    final data =
        (await _api.getDonorProfileApi().donorProfilePersonalInformation())
            .data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty personal information response.',
      );
    }
    final birthdate = data.birthdate;
    return PersonalInformation(
      fullName: data.fullName,
      birthdate: birthdate == null ? null : DateTime.parse(birthdate),
      sex: data.sex,
      address: data.address,
    );
  }

  /// R2.11: stop using my data. The server blocks the profile, suspends every access and ends the app's sessions, so
  /// there is nothing to sign out of afterwards. A wrong password and a refusal come back as errors.
  Future<void> stopUsingMyData(String password) async {
    await _api.getDonorProfileApi().donorProfileStopUsingData(
      stopUsingDataRequest: StopUsingDataRequest(
        (request) => request..password = password,
      ),
    );
  }

  /// R6.4: what the donor hears about, as the web's Account, Notifications page shows it.
  Future<NotificationChoices> getNotificationChoices() async => _mapChoices(
    (await _api.getNotificationChoicesApi().notificationChoicesShow()).data,
  );

  /// R6.4: sends the state of every group (the server leaves a group it is not told about as it was, but the contract
  /// names all four), and returns what the server now holds.
  Future<NotificationChoices> saveNotificationChoices(
    Map<String, bool> groups,
  ) async => _mapChoices(
    (await _api.getNotificationChoicesApi().notificationChoicesUpdate(
      updateNotificationChoicesRequest: UpdateNotificationChoicesRequest(
        (request) => request
          ..groups.ELIGIBILITY = groups['ELIGIBILITY'] ?? true
          ..groups.BLOOD_REQUESTS = groups['BLOOD_REQUESTS'] ?? true
          ..groups.DRIVE_ANNOUNCEMENTS = groups['DRIVE_ANNOUNCEMENTS'] ?? true
          ..groups.DRIVE_CHANGES = groups['DRIVE_CHANGES'] ?? true,
      ),
    )).data,
  );

  /// R6.4: pause every reminder and update for [amount] of [unit] (days, weeks or months), as the donor chose. The server
  /// refuses a number below 1 and a break over a year, with the reason.
  Future<NotificationChoices> startNotificationBreak(
    int amount,
    BreakUnit unit,
  ) async => _mapChoices(
    (await _api.getNotificationChoicesApi().notificationChoicesStartBreak(
      startNotificationBreakRequest: StartNotificationBreakRequest(
        (request) => request
          ..amount = amount
          ..unit = StartNotificationBreakRequestUnitEnum.valueOf(unit.wireName),
      ),
    )).data,
  );

  Future<NotificationChoices> endNotificationBreak() async => _mapChoices(
    (await _api.getNotificationChoicesApi().notificationChoicesEndBreak()).data,
  );

  NotificationChoices _mapChoices(NotificationChoicesResource? data) {
    if (data == null) {
      throw const FormatException(
        'The API returned an empty notification choices response.',
      );
    }
    final until = data.breakUntil;
    return NotificationChoices(
      groups: data.groups
          .map(
            (group) => NotificationGroupChoice(
              key: group.key,
              label: group.label,
              description: group.description,
              enabled: group.enabled,
            ),
          )
          .toList(),
      breakUntil: until == null
          ? null
          : _requiredDateTime(until, 'break_until'),
    );
  }

  /// R6.1-EX3: turn delivery of operational notices to one of the donor's own contacts on or off.
  Future<DonorContact> setContactNotify(int id, bool notify) async {
    final response = await _api.getContactApi().contactUpdate(
      contact: id,
      updateContactRequest: UpdateContactRequest(
        (request) => request..notify = notify,
      ),
    );
    final contact = response.data?.data;
    if (contact == null) {
      throw const FormatException('The API returned an empty contact.');
    }
    return DonorContact(
      id: contact.id,
      contact: contact.contact,
      kind: contact.kind,
      verified: contact.verified,
      notify: contact.notify,
      canRemove: contact.canRemove,
    );
  }

  /// R1.11: the donor's own contacts.
  Future<List<DonorContact>> getContacts() async {
    final response = await _api.getContactApi().contactIndex();
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty contacts response.',
      );
    }
    return data.data
        .map(
          (contact) => DonorContact(
            id: contact.id,
            contact: contact.contact,
            kind: contact.kind,
            verified: contact.verified,
            notify: contact.notify,
            canRemove: contact.canRemove,
          ),
        )
        .toList();
  }

  /// R1.23: send a code to a contact the donor wants to add, or to one of their own that is not verified. The current
  /// password is checked first. The answer is the same for every contact, so it says nothing about who holds one.
  Future<ContactCodeSent> sendContactCode(
    String contact,
    String password,
  ) async {
    final response = await _api.getContactApi().contactSendCode(
      sendContactCodeRequest: SendContactCodeRequest(
        (request) => request
          ..contact = contact
          ..password = password,
      ),
    );
    final sent = response.data?.data;
    if (sent == null) {
      throw const FormatException('The API returned an empty code response.');
    }
    return ContactCodeSent(
      contact: sent.contact,
      expiresAt: _requiredDateTime(sent.expiresAt, 'expires_at'),
    );
  }

  /// R1.23: enter the code that was sent. The server adds the contact it was sent for, verified.
  Future<DonorContact> addContact(String code) async {
    final response = await _api.getContactApi().contactStore(
      addContactRequest: AddContactRequest((request) => request..code = code),
    );
    final contact = response.data?.data;
    if (contact == null) {
      throw const FormatException('The API returned an empty contact.');
    }
    return DonorContact(
      id: contact.id,
      contact: contact.contact,
      kind: contact.kind,
      verified: contact.verified,
      notify: contact.notify,
      canRemove: contact.canRemove,
    );
  }

  /// R1.11: remove one of the donor's own contacts. Never the last verified one.
  Future<void> removeContact(int id) async {
    await _api.getContactApi().contactDestroy(contact: id);
  }

  /// R1.15: the official Terms, as the web shows them. Open to a donor who has not accepted them yet.
  Future<TermsDocument> getTerms() async {
    final response = await _api.getTermsApi().termsShow();
    final data = response.data;
    if (data == null) {
      throw const FormatException('The API returned an empty Terms response.');
    }
    List<TermsSpan> spans(Iterable<TermsSpanResource> source) => source
        .map(
          (span) => TermsSpan(
            text: span.text,
            bold: span.bold,
            italic: span.italic,
            href: span.href,
          ),
        )
        .toList();
    return TermsDocument(
      version: data.version,
      blocks: data.blocks
          .map(
            (block) => TermsBlock(
              type: TermsBlockType.parse(block.type),
              level: block.level,
              ordered: block.ordered,
              number: block.number,
              anchor: block.anchor,
              spans: spans(block.spans),
              rows: block.rows
                  .map(
                    (row) => TermsRow(
                      header: row.header,
                      cells: row.cells
                          .map((cell) => spans(cell.spans))
                          .toList(),
                    ),
                  )
                  .toList(),
            ),
          )
          .toList(),
    );
  }

  /// R2.1: confirm reactivating donor access. Signing in alone never does.
  Future<DonorSession> reactivate() async {
    final response = await _api.getDonorProfileApi().donorProfileReactivate();
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty reactivation response.',
      );
    }
    return _mapUserToSession(data.user);
  }

  /// R2.1: leave donor access. Needs the current password and the access version last read; the API answers 409
  /// when it changed since. The session stays, so the reactivation confirmation can follow.
  Future<DonorSession> deactivate({
    required String password,
    int? version,
  }) async {
    final response = await _api.getDonorProfileApi().donorProfileDeactivate(
      deactivateDonorRequest: DeactivateDonorRequest(
        (builder) => builder
          ..password = password
          ..version = version,
      ),
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty deactivation response.',
      );
    }
    return _mapUserToSession(data.user);
  }

  Future<void> logout() async {
    try {
      await _api.getAuthApi().authLogout();
    } on DioException catch (error) {
      debugPrint('Logout request failed: ${error.message}');
    } finally {
      client.clearToken();
    }
  }

  /// R7.4, B89: one page (ten) of the open requests the donor's blood can give toward, in the donor panel's own order:
  /// emergencies first, then the oldest. The server pages and the donor panel offers no search or filters.
  Future<RequestFeedPage> getBloodRequestFeed({int page = 1}) async {
    final data = (await _api.getDonorRequestApi().donorRequestIndex(page: page))
        .data;
    if (data == null) {
      throw const FormatException('The API returned an empty request feed.');
    }
    return _requestFeedPage(data, page);
  }

  /// R7.4's other list: every published request from an active facility, any blood type or status, in the server's
  /// oldest-first order. Same aggregate card and paging as the compatibility-scoped feed.
  Future<RequestFeedPage> getAllBloodRequests({int page = 1}) async {
    final data = (await _api.getDonorRequestApi().donorRequestAll(page: page))
        .data;
    if (data == null) {
      throw const FormatException('The API returned an empty all-requests list.');
    }
    return _requestFeedPage(data, page);
  }

  RequestFeedPage _requestFeedPage(DonorRequestIndex200Response data, int page) =>
      RequestFeedPage(
        requests: data.data
            .map(
              (request) => RequestSummary(
                reference: request.reference,
                facilityName: request.facilityName,
                facilityLogoUrl: request.facilityLogoUrl,
                facilityInitials: request.facilityInitials ?? '',
                bloodGroup: _parseBloodGroup(request.bloodGroup),
                donationsNeeded: request.donationsNeeded,
                donationsOngoing: request.donationsOngoing,
                unitsReadyOnSite: request.unitsReadyOnSite,
                status: request.status,
                statusLabel: request.statusLabel,
                isEmergency: request.isEmergency,
              ),
            )
            .toList(),
        page: page,
        lastPage: data.meta.lastPage,
        total: data.meta.total,
      );

  /// R7.4: a request the signed-in donor may open, as the donor panel's request page shows it: what their own situation
  /// means for it, the blood banks to give at (nearest first), and the link that shares it. A request their blood cannot
  /// serve is not theirs to open in the panel, so for that case the public page's aggregate card is read instead, as a
  /// donor could open the public page.
  Future<DonorBloodRequest> getDonorBloodRequest(String reference) async {
    try {
      final response = await _api.getDonorRequestApi().donorRequestShow(
        reference: reference.trim(),
      );
      final request = response.data?.data;
      if (request == null) {
        throw const FormatException('The API returned an empty blood request.');
      }
      return DonorBloodRequest(
        reference: request.reference,
        facilityName: request.facilityName,
        facilityLogoUrl: request.facilityLogoUrl,
        facilityInitials: request.facilityInitials ?? '',
        bloodGroup: _parseBloodGroup(request.bloodGroup),
        component: '',
        donationsNeeded: request.donationsNeeded,
        donationsOngoing: request.donationsOngoing,
        unitsReadyOnSite: request.unitsReadyOnSite,
        status: request.status,
        statusLabel: request.statusLabel,
        // Unknown (the facility is not active) reads as not accepting.
        acceptsDonations: request.acceptsDonations ?? false,
        publishedAt: _requiredDateTime(request.publishedAt, 'published_at'),
        isEmergency: request.isEmergency,
        shareUrl: request.shareUrl,
        guidanceState: request.guidance.state,
        guidanceMessage: request.guidance.message,
        locations: request.donationLocations.map(_mapLocation).toList(),
      );
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) return getBloodRequest(reference);
      rethrow;
    }
  }

  DonationLocation _mapLocation(
    DonorRequestResourceDonationLocationsInner location,
  ) => DonationLocation(
    slug: location.slug,
    name: location.name,
    address: location.address ?? '',
    mapsQuery: location.mapsQuery,
    distanceKm: location.distanceKm?.toDouble(),
    isRequestingFacility: location.isRequestingFacility,
    hoursToday: location.hoursToday,
    donationHours: location.donationDaysAndHrs.map(_mapHours).toList(),
    contacts: location.contacts
        .map((c) => FacilityContact(kind: c.kind, value: c.value))
        .toList(),
  );

  /// R7.4: one published request by the reference the donor already has, read through the public request page's own
  /// reader: only an active facility's published request is found, and no patient or slot is ever in it.
  Future<DonorBloodRequest> getBloodRequest(String reference) async {
    final response = await _api.getBloodRequestApi().bloodRequestShow(
      reference: reference.trim(),
    );
    final request = response.data?.data;
    if (request == null) {
      throw const FormatException('The API returned an empty blood request.');
    }
    return DonorBloodRequest(
      reference: request.reference,
      facilityName: request.facilityName,
      facilityLogoUrl: request.facilityLogoUrl,
      facilityInitials: request.facilityInitials ?? '',
      bloodGroup: _parseBloodGroup(request.bloodGroup),
      // The public card names no component; the request's blood group is what a donor needs.
      component: '',
      donationsNeeded: request.donationsNeeded,
      donationsOngoing: request.donationsOngoing,
      unitsReadyOnSite: request.unitsReadyOnSite,
      status: request.status,
      statusLabel: request.statusLabel,
      acceptsDonations: request.acceptsDonations,
      publishedAt: _requiredDateTime(request.publishedAt, 'published_at'),
      isEmergency: request.isEmergency,
    );
  }

  /// R5.3: the drives the donor can see, with their own willingness and whether they can vote (and why not).
  Future<List<BloodDrive>> getBloodDrives() async {
    final data = (await _api.getBloodDriveApi().bloodDriveIndex()).data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty blood drives response.',
      );
    }
    return data.data.map(_mapDrive).toList();
  }

  /// R5.3-EX14: say whether the donor will attend. The server marks or withdraws through the web's own actions and
  /// answers with the drive as it now stands; a refusal (not eligible, already started, cancelled) is a 422.
  Future<BloodDrive> setDriveWillingness(
    String driveId, {
    required bool willing,
  }) async {
    final response = await _api.getBloodDriveApi().bloodDriveWillingness(
      id: int.parse(driveId),
      setDriveWillingnessRequest: SetDriveWillingnessRequest(
        (request) => request..willing = willing,
      ),
    );
    final data = response.data?.data;
    if (data == null) {
      throw const FormatException('The API returned an empty drive response.');
    }
    return _mapDrive(data);
  }

  BloodDrive _mapDrive(DriveResource drive) => BloodDrive(
    id: '${drive.id}',
    venue: drive.venueName,
    address: drive.completeAddress,
    mapsQuery: drive.mapsQuery,
    organizer: drive.hostName,
    organizerLogoUrl: drive.hostLogoUrl,
    organizerInitials: drive.hostInitials,
    bannerUrl: drive.bannerUrl,
    partners: drive.partners.toList(),
    organizationPartners: drive.organizationPartners.toList(),
    startDate: _requiredDateTime(drive.startsAt, 'starts_at'),
    endDate: _requiredDateTime(drive.endsAt, 'ends_at'),
    phase: drive.phase,
    isWilling: drive.willing,
    canVote: drive.canVote,
    voteBlockedReason: drive.voteBlockedReason,
  );

  /// R5.4: the active facilities with their live scarcity, read through the public pages' own reader, so the app and
  /// the web list the same facilities and decide a shortage by the same rule.
  Future<List<BloodFacility>> getFacilities() async {
    final data = (await _api.getFacilityApi().facilityIndex()).data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty facilities response.',
      );
    }
    return data.data.map(_mapFacility).toList();
  }

  BloodFacility _mapFacility(FacilityResource facility) {
    final contacts = facility.contacts
        .map((c) => FacilityContact(kind: c.kind, value: c.value))
        .toList();
    return BloodFacility(
      id: facility.slug,
      name: facility.name,
      logoUrl: facility.logoUrl,
      initials: facility.initials,
      address: facility.address ?? '',
      contactNumber:
          contacts.where((c) => c.isPhone).map((c) => c.value).firstOrNull ??
          '',
      operatingHours: facility.hoursToday,
      distanceKm: null,
      kindLabel: facility.kind,
      acceptsDonations: facility.acceptsDonations,
      mapsQuery: facility.mapsQuery,
      workHours: facility.workDaysAndHrs.map(_mapHours).toList(),
      donationHours: facility.donationDaysAndHrs.map(_mapHours).toList(),
      contacts: contacts,
      scarcities: facility.scarcity
          .map(
            (row) => FacilityScarcityItem.fromFlags(
              label: row.label,
              text: row.text,
              critical: row.critical,
              alert: row.alert,
            ),
          )
          .toList(),
      scarcityGroups: facility.scarcityGroups
          .map(
            (group) => FacilityScarcityGroup(
              bloodGroup: group.bloodType,
              urgency: group.critical
                  ? ScarcityUrgency.critical
                  : ScarcityUrgency.adequate,
              lines: group.components
                  .map(
                    (line) => FacilityScarcityLine(
                      component: line.component,
                      units: line.units,
                      text: line.text,
                      urgency: line.critical
                          ? ScarcityUrgency.critical
                          : ScarcityUrgency.adequate,
                    ),
                  )
                  .toList(),
            ),
          )
          .toList(),
    );
  }

  // The generator gives one name to every identical hours row (a facility's and a donation location's).
  FacilityHours _mapHours(
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner row,
  ) {
    final text = row.is24h
        ? '24 hours'
        : (row.open == null || row.close == null)
        ? 'Hours not listed'
        : '${_clock(row.open!)} \u2013 ${_clock(row.close!)}';
    return FacilityHours(day: row.day, text: text);
  }

  /// `08:00` or `08:00:00` as `8:00 AM`.
  String _clock(String time) {
    final parts = time.split(':');
    final hour = int.tryParse(parts.first) ?? 0;
    final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
    final period = hour >= 12 ? 'PM' : 'AM';
    final twelve = hour % 12 == 0 ? 12 : hour % 12;
    return '$twelve:${minute.toString().padLeft(2, '0')} $period';
  }

  /// R4.3: one page of finished visits (ten), newest first, filtered on the server as the web's History page does.
  Future<HistoryPage> getHistoryPage({
    HistoryOutcome outcome = HistoryOutcome.all,
    int? year,
    int page = 1,
  }) async {
    final response = await _api.getDonorProfileApi().donorProfileHistory(
      outcome: outcome == HistoryOutcome.all ? null : outcome.wireValue,
      year: year,
      page: page,
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty donation history response.',
      );
    }
    return HistoryPage(
      records: data.data.map(_mapVisit).toList(),
      page: page,
      lastPage: data.meta.lastPage,
    );
  }

  /// R4.3: the years the donor has finished visits in, newest first: what the year filter offers.
  Future<List<int>> getHistoryYears() async {
    final response = await _api.getDonorProfileApi().donorProfileHistoryYears();
    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty history years response.',
      );
    }
    return data.years.toList();
  }

  /// R4.3: the visit in progress, or null (the API answers 204) when there is none.
  Future<CurrentVisit?> getCurrentVisit() async {
    final response = await _api.getDonorProfileApi().donorProfileCurrentVisit();
    final visit = response.data;
    if (visit == null) return null;
    return CurrentVisit(
      id: visit.id,
      facilityName: visit.facilityName,
      startedAt: _requiredDateTime(visit.startedAt, 'started_at'),
      statusLabel: visit.statusLabel,
      waitingFor: visit.waitingFor,
      instruction: visit.instruction,
      source: visit.source_,
      stages: visit.stages.map(_mapStage).toList(),
    );
  }

  DonationTimelineStage _mapStage(CurrentVisitResourceStagesInner stage) =>
      DonationTimelineStage(
        stageName: stage.stageName,
        description: stage.description,
        occurredAt: _requiredDateTime(stage.occurredAt, 'occurred_at'),
      );

  DonationHistoryRecord _mapVisit(DonationVisitResource visit) {
    return DonationHistoryRecord(
      id: visit.id,
      facilityName: visit.facilityName,
      donationDate: _requiredDateTime(visit.donationDate, 'donation_date'),
      // Null when no blood type was recorded at that visit.
      bloodGroup: _parseOptionalBloodGroup(visit.bloodGroup),
      statusLabel: visit.statusLabel,
      stages: visit.stages.map(_mapStage).toList(),
      outcome: visit.outcome,
    );
  }

  Future<List<DonorNotificationItem>> getNotifications() async {
    final response = await _api.getNotificationApi().notificationIndex();
    final jsonList = _responseList(response.data, 'notifications');
    return jsonList.map((item) {
      final map = item;
      return DonorNotificationItem(
        id: map['id'] as String? ?? '',
        title: map['title'] as String? ?? '',
        body: map['body'] as String? ?? '',
        category: _parseCategory(map['category'] as String?),
        createdAt: _requiredDateTime(map['created_at'], 'created_at'),
        isRead: (map['is_read'] as bool?) ?? false,
        targetReference: map['target_reference'] as String?,
      );
    }).toList();
  }

  Future<void> markNotificationAsRead(String id) async {
    await _api.getNotificationApi().notificationMarkAsRead(id: id);
  }

  /// Marks a notice unread again, as the web's bell does.
  Future<void> markNotificationAsUnread(String id) async {
    await _api.getNotificationApi().notificationMarkAsUnread(id: id);
  }

  Future<void> markAllNotificationsAsRead() async {
    await _api.getNotificationApi().notificationMarkAllAsRead();
  }

  /// R6.1, B176: tells the server where to push for this phone. The server keeps one token per device and drops it
  /// itself when the donor signs out or the device is revoked, so there is no call to take it back.
  Future<void> registerPushToken(String token) async {
    await _api.getPushTokenApi().pushTokenStore(
      registerPushTokenRequest: RegisterPushTokenRequest(
        (request) => request.token = token,
      ),
    );
  }

  Future<List<TrustedDeviceRecord>> getTrustedDevices() async {
    final response = await _api.getDonorProfileApi().donorProfileDevices();
    final jsonList = _responseList(response.data, 'trusted devices');
    return jsonList.map((item) {
      final map = item;
      return TrustedDeviceRecord(
        id: map['id'] as String? ?? '',
        label: map['label'] as String? ?? 'Device',
        platform: map['platform'] as String? ?? 'Flutter App',
        lastUsed: DateTime.tryParse(map['last_used'] as String? ?? ''),
        isCurrentDevice: (map['is_current_device'] as bool?) ?? false,
      );
    }).toList();
  }

  Future<void> revokeTrustedDevice(String id) async {
    await _api.getDonorProfileApi().donorProfileRevokeDevice(deviceId: id);
  }

  /// R2.4: whether live location sharing is on. Sharing is a plain toggle: the server says nothing about where the donor
  /// is or when it was shared.
  Future<bool> getLocationSharing() async {
    final data =
        (await _api.getLocationSharingApi().locationSharingShow()).data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty location sharing response.',
      );
    }
    return data.data.consented;
  }

  /// R2.4: turn live location sharing on or off; returns the choice now in force. Turning it off deletes the shared
  /// location on the server.
  Future<bool> setLocationSharing(bool consented) async {
    final data =
        (await _api.getDonorProfileApi().donorProfileToggleLiveLocation(
          donorProfileToggleLiveLocationRequest:
              DonorProfileToggleLiveLocationRequest(
                (builder) => builder..consented = consented,
              ),
        )).data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty location consent response.',
      );
    }
    return data.liveLocationConsented;
  }

  /// R2.4, R2.8: report one position. The server keeps only the nearest barangay, at most one an hour, and forgets the
  /// position. A write, so it is never retried. Returns whether sharing is on.
  Future<bool> reportLocation(double latitude, double longitude) async {
    final data = (await _api.getLocationSharingApi().locationSharingReport(
      reportLocationRequest: ReportLocationRequest(
        (builder) => builder
          ..latitude = latitude
          ..longitude = longitude,
      ),
    )).data;
    if (data == null) {
      throw const FormatException(
        'The API returned an empty location sharing response.',
      );
    }
    return data.data.consented;
  }

  /// Serializes a generated model to a plain JSON map.
  ///
  /// The generated serializers use `StandardJsonPlugin`. Without a
  /// `specifiedType` it wraps the output as `{r'$': 'Type', '': [k, v, ...]}`
  /// instead of a map of fields, so the static type is always passed.
  Map<String, dynamic> _serializeToMap<T extends Object>(T value) {
    return _toJsonMap(
      _api.serializers.serialize(value, specifiedType: FullType(T)),
    );
  }

  List<Map<String, dynamic>> _responseList<T extends Object>(
    T? response,
    String label,
  ) {
    if (response == null) {
      throw FormatException('The API returned an empty $label response.');
    }
    final data = _serializeToMap(response)['data'];
    if (data is! List) {
      throw FormatException('The API returned invalid $label data.');
    }
    return data.map((item) => _toJsonMap(item)).toList();
  }

  Map<String, dynamic> _toJsonMap(Object? value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) {
      return value.map((key, value) => MapEntry(key.toString(), value));
    }
    throw const FormatException('The API returned an invalid object.');
  }

  DateTime _requiredDateTime(Object? value, String field) {
    if (value is String) {
      final dateTime = DateTime.tryParse(value);
      if (dateTime != null) return dateTime;
    }
    throw FormatException('The API returned an invalid $field timestamp.');
  }

  BloodGroup? _parseOptionalBloodGroup(String? str) =>
      str == null ? null : _parseBloodGroup(str);

  BloodGroup _parseBloodGroup(String? str) {
    if (str == null) {
      throw const FormatException('The API response is missing blood_group.');
    }
    final clean = str.trim().toUpperCase();
    for (final bg in BloodGroup.values) {
      if (bg.label.toUpperCase() == clean) return bg;
    }
    throw FormatException('Unknown blood group returned by the API: $str');
  }

  NotificationCategory _parseCategory(String? cat) {
    switch (cat?.toLowerCase()) {
      case 'eligibility':
        return NotificationCategory.eligibility;
      case 'drive':
        return NotificationCategory.drive;
      case 'security':
        return NotificationCategory.security;
      case 'match':
      default:
        return NotificationCategory.match;
    }
  }
}
