// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Aima Ormoc';

  @override
  String get loginSignIn => 'Sign in';

  @override
  String get loginSigningIn => 'Signing in';

  @override
  String get loginEmail => 'Email address';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginAccountHelp => 'Need a donor account?';

  @override
  String get passwordResetTitle => 'Reset your password';

  @override
  String get passwordResetIntro =>
      'Use the email or mobile number on your donor account. We’ll send you a 6-digit code: by email to an email address, by text to a mobile number.';

  @override
  String get passwordResetContact => 'Email or mobile number';

  @override
  String get passwordResetSend => 'Next';

  @override
  String get passwordResetSending => 'Sending…';

  @override
  String get passwordResetCodeIntro =>
      'Enter the 6-digit code sent to your email address or mobile number.';

  @override
  String get passwordResetCode => '6-digit code';

  @override
  String get passwordResetVerifyCode => 'Verify code';

  @override
  String get passwordResetChecking => 'Checking code…';

  @override
  String get passwordResetRequestNewCode => 'Ask for a new code';

  @override
  String get passwordResetPasswordIntro =>
      'Choose a new password to sign in on this device.';

  @override
  String get passwordResetSave => 'Set password and sign in';

  @override
  String get passwordResetSaving => 'Saving password…';

  @override
  String get passwordResetLinkSent =>
      'If an account matches, we’ll email a reset link. Open it in your browser, then sign in here with your new password.';

  @override
  String get homeAccountMenu => 'Account menu';

  @override
  String get homeAccountVerified => 'Verified account';

  @override
  String get homeAccountReadyToVerify => 'Ready to verify';

  @override
  String get homeAccountVerificationLoading => 'Checking verification…';

  @override
  String get homeAccountVerificationUnavailable => 'Verification unavailable';

  @override
  String get homeAccountProfile => 'Profile';

  @override
  String get homeAccountMyQr => 'My QR';

  @override
  String get homeAccountDarkMode => 'Dark mode';

  @override
  String get homeAccountLightMode => 'Light mode';

  @override
  String get homeAccountHistory => 'History';

  @override
  String get homeAccountLogout => 'Logout';

  @override
  String get homeEligibilityTitle => 'Eligibility details';

  @override
  String get homeEligibilityDescription => 'When you can donate';

  @override
  String get homeIndefiniteDeferralTitle => 'Donating is on hold';

  @override
  String get homeIndefiniteDeferralDescription =>
      'There’s no return date yet. Check with your blood bank.';

  @override
  String get homePermanentDeferralTitle => 'Thank you for caring';

  @override
  String get homePermanentDeferralDescription =>
      'Your deferral is permanent. You can support local blood drives in other ways.';

  @override
  String get homeRecoveryWaveAnimation => 'Recovery ring animation';

  @override
  String get homeRecoveryTitle => 'Time to recharge';

  @override
  String homeRecoveryTitleWithName(String firstName) {
    return 'Time to recharge, $firstName';
  }

  @override
  String homeRecoveryDayCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String homeRecoveryTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days left',
      one: 'day left',
    );
    return '$_temp0';
  }

  @override
  String homeRecoveryEligibleAgain(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Eligible again $dateString';
  }

  @override
  String homeRecoveryLastDonation(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Last donated $dateString';
  }

  @override
  String get homeRequestsTitle => 'Requests for you';

  @override
  String get homeRequestsViewAll => 'View all requests';

  @override
  String get homeRequestsLoadError =>
      'Could not load the open requests. Try again.';

  @override
  String get homeRequestsRefreshError =>
      'Could not update requests. Showing the last loaded requests.';

  @override
  String get homeRequestsLoading => 'Loading requests';

  @override
  String get requestsSearchHint => 'Search request';

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '1 request',
    );
    return '$_temp0';
  }

  @override
  String requestDonationsNeeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count donations needed',
      one: '1 donation needed',
    );
    return '$_temp0';
  }

  @override
  String get requestsFilterTitle => 'Filter requests';

  @override
  String get requestsUrgency => 'Urgency';

  @override
  String get requestsAll => 'All requests';

  @override
  String get requestsEmergency => 'Emergency';

  @override
  String get requestsRegular => 'Regular';

  @override
  String get requestsFacility => 'Facility';

  @override
  String get requestsAllFacilities => 'All facilities';

  @override
  String get requestsResetFilters => 'Reset filters';

  @override
  String get requestsApplyFilters => 'Apply filters';

  @override
  String get requestsSortTitle => 'Sort requests';

  @override
  String get requestsSortDefault => 'Default order';

  @override
  String get requestsSortMostNeeded => 'Most needed first';

  @override
  String get requestsSortFacility => 'Facility name (A–Z)';

  @override
  String get requestsNoMatches => 'No matching requests';

  @override
  String get requestsEmpty => 'No open requests for your blood type';

  @override
  String get requestsAllEmpty => 'No requests to show';

  @override
  String get requestsForYouTab => 'For you';

  @override
  String get requestsAllTab => 'All requests';

  @override
  String get requestsLoadError =>
      'Could not load the open requests. Check your connection and try again.';

  @override
  String get requestsLoadMore => 'Load more';

  @override
  String get requestsLoadingMore => 'Loading…';

  @override
  String get requestsLoadMoreError =>
      'Could not load more requests. Try again.';

  @override
  String get requestsClearSelection => 'Clear search and filters';

  @override
  String get requestDetailsLoading => 'Loading request details…';

  @override
  String get requestDetailsTitle => 'Request';

  @override
  String get requestDetailsError =>
      'Could not load this request. Check your connection and try again.';

  @override
  String get requestDetailsInvalid =>
      'This request could not be read. Please try again.';

  @override
  String get requestDetailsGone => 'This request is no longer open.';

  @override
  String get requestDetailsClose => 'Close';

  @override
  String get requestDetailsCopyReference => 'Copy request reference';

  @override
  String get retry => 'Retry';

  @override
  String get homeFacilitiesTitle => 'Blood service facilities';

  @override
  String get homeFacilitiesViewAll => 'View all facilities';

  @override
  String get facilityViewDetails => 'View facility details';

  @override
  String get facilityAbout => 'About this facility';

  @override
  String get facilityDetailsSection => 'Details';

  @override
  String get facilityScheduleSection => 'Schedule';

  @override
  String facilityScheduleDaily(String hours) {
    return 'Open Mon–Sun $hours';
  }

  @override
  String get facilityScheduleAlwaysOpen => 'Open 24/7';

  @override
  String get facilityContactsSection => 'Contacts';

  @override
  String get facilityCall => 'Call facility';

  @override
  String get facilityCallFailed => 'Could not open the dialer.';

  @override
  String get facilityDirections => 'Get directions';

  @override
  String get facilityBloodSupply => 'Blood supply';

  @override
  String get facilityAcceptsDonors => 'Accepts donors';

  @override
  String get facilityToday => 'Today';

  @override
  String get facilityBloodSupplyEmpty => 'No blood supply updates.';

  @override
  String get facilityBloodSupplySeeMore => 'See more';

  @override
  String get facilityBloodSupplyCritical => 'Critical';

  @override
  String get facilityBloodSupplyLow => 'Low';

  @override
  String get facilityBloodSupplyAdequate => 'Adequate';

  @override
  String facilityBloodSupplyShortages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shortages',
      one: '1 shortage',
      zero: 'No shortages',
    );
    return '$_temp0';
  }

  @override
  String get facilityBloodSupplyFilterAll => 'All';

  @override
  String facilityBloodSupplyUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count units',
      one: '1 unit',
    );
    return '$_temp0';
  }

  @override
  String facilityBloodSupplyLine(String component, String wording) {
    return '$component: $wording';
  }

  @override
  String facilityOpenDetails(String name) {
    return 'View $name';
  }

  @override
  String get facilityNoCollection => 'Does not collect donations';

  @override
  String get homeFacilitiesRefreshError =>
      'Could not update facilities. Showing the last loaded information.';

  @override
  String get visitLoading => 'Loading your current donation visit';

  @override
  String get visitChangeShape => 'Change smile shape';

  @override
  String get visitResetShape => 'Reset smile shape';

  @override
  String get visitShapeHint =>
      'Tap to change shape. Double-tap or press Escape to reset.';

  @override
  String get visitLoadError => 'Could not check your current visit. Try again.';

  @override
  String get visitRefreshError =>
      'Could not update your visit. Showing the last confirmed information.';

  @override
  String visitWaitingFor(String step) {
    return 'Waiting for $step';
  }

  @override
  String visitCheckedInDate(String date) {
    return 'Checked in $date';
  }

  @override
  String get visitUpdatesTitle => 'Visit updates';

  @override
  String get visitUpdatesDescription => 'Steps staff recorded for your visit.';

  @override
  String get visitUpdatesEmpty =>
      'No updates yet. Staff record each step here.';

  @override
  String visitUpdatesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count updates recorded by staff',
      one: '1 update recorded by staff',
      zero: 'No updates recorded yet',
    );
    return '$_temp0';
  }

  @override
  String get homeFacilitiesLoading => 'Loading facilities';

  @override
  String get homeFacilitiesError => 'Could not load facilities. Try again.';

  @override
  String get homeFacilitiesEmpty =>
      'No facilities are listed right now. Check back later.';

  @override
  String facilityDoesNotCollect(String kind) {
    return '$kind • does not collect donations';
  }

  @override
  String get homeDrivesLoading => 'Loading blood drives';

  @override
  String get homeDrivesError => 'Could not load blood drives. Try again.';

  @override
  String get homeDrivesEmpty =>
      'No upcoming drives right now. Check back later for scheduled drives.';

  @override
  String get driveStatusUpcoming => 'Upcoming';

  @override
  String get driveStatusOngoing => 'Ongoing';

  @override
  String get driveOpenDetails => 'Open drive details';

  @override
  String driveCoverLabel(String venue) {
    return 'Cover photo of the blood drive at $venue';
  }

  @override
  String get driveWilling => 'Join';

  @override
  String get driveWithdrawResponse => 'Withdraw response';

  @override
  String get driveSavingResponse => 'Saving response…';

  @override
  String get driveResponseRecorded =>
      'Your willingness to attend was recorded.';

  @override
  String get driveResponseWithdrawn =>
      'Your willingness to attend was withdrawn.';

  @override
  String get driveResponseFailed =>
      'Unable to update your attendance response. Please try again.';

  @override
  String get driveResponseBlocked =>
      'You cannot mark yourself willing for this drive.';

  @override
  String driveOrganizer(String name) {
    return 'Organizer: $name';
  }

  @override
  String get drivePreparationTitle => 'Before you donate';

  @override
  String get drivePreparationSleep =>
      'Get 6–8 hours of sleep the night before.';

  @override
  String get drivePreparationHydrate =>
      'Drink 3–4 glasses of water before heading to the drive.';

  @override
  String get drivePreparationMeal =>
      'Eat a light, non-greasy meal 1–2 hours prior.';

  @override
  String get drivePreparationAlcohol =>
      'Avoid alcohol 24 hours prior to donation.';

  @override
  String get drivePreparationId =>
      'Bring your official government or school ID.';

  @override
  String get driveAddDemoReminder => 'Add reminder (demo)';

  @override
  String driveDemoReminderAdded(String venue) {
    return 'Reminder added to your schedule for $venue.';
  }

  @override
  String get driveViewLocation => 'View location';

  @override
  String get driveOpenLocationFailed =>
      'The location could not be opened on this phone.';

  @override
  String get driveToday => 'Today';

  @override
  String driveDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days to go',
      one: '1 day to go',
    );
    return '$_temp0';
  }

  @override
  String get drivesSearchHint => 'Search drives';

  @override
  String get drivesFilterTitle => 'Filter drives';

  @override
  String get drivesFilterAll => 'All upcoming';

  @override
  String get drivesFilterWilling => 'Pledged by me';

  @override
  String drivesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drives',
      one: '1 drive',
    );
    return '$_temp0';
  }

  @override
  String get drivesNoMatches => 'No drives match your search or filters.';

  @override
  String get drivesClearFilters => 'Clear search and filters';

  @override
  String get drivesLoadMore => 'Load more';

  @override
  String get drivesGuidelinesTitle => 'Mobile donation preparation';

  @override
  String get drivesGuidelinesBody =>
      'Ensure at least 6-8 hours of sleep the night before, drink plenty of fluids, and eat a non-fatty meal prior to arriving at the mobile venue. Bring a valid government ID or your Ormoc Blood Donor card.';

  @override
  String get requestDetailsShare => 'Share request';

  @override
  String get requestDetailsQr => 'Show request QR code';

  @override
  String get requestDetailsQrTitle => 'Request QR code';

  @override
  String get requestDetailsQrDescription =>
      'Show this code to facility staff at intake. It does not book a donation or reserve a slot.';

  @override
  String get requestDetailsShareUnavailable =>
      'This request can no longer be shared.';

  @override
  String get requestDetailsShareFailed =>
      'Sharing is not available on this phone.';

  @override
  String get requestDetailsPublicPage => 'Public progress page';

  @override
  String get requestDetailsCopyPublicLink => 'Copy public link';

  @override
  String get requestDetailsPublicLinkCopied => 'Public link copied.';

  @override
  String get requestDetailsPublicLinkCopyFailed =>
      'Couldn’t copy the public link. Try again.';

  @override
  String get requestDetailsShareFacebook => 'Share to Facebook';

  @override
  String requestDetailsPublished(String date) {
    return 'Published $date';
  }

  @override
  String get requestDetailsFulfillment => 'Progress';

  @override
  String get requestDetailsStillNeeded => 'Still needed';

  @override
  String get requestDetailsOngoing => 'Donations ongoing';

  @override
  String get requestDetailsReadyOnSite => 'Units ready';

  @override
  String requestDetailsFulfilledCount(int fulfilled, int total) {
    return '$fulfilled of $total fulfilled';
  }

  @override
  String requestDetailsRequestedGroup(String bloodGroup) {
    return 'Requested: blood group $bloodGroup';
  }

  @override
  String get requestDetailsNoCollection =>
      'This facility is a blood station and does not collect donations. Ask a blood bank where to donate.';

  @override
  String get requestDetailsHowYouCanHelp => 'How you can help';

  @override
  String get requestDetailsHelpSleep =>
      'Get at least 6–8 hours of sleep and drink plenty of water.';

  @override
  String get requestDetailsHelpId =>
      'Bring your official government or school ID to the reception desk.';

  @override
  String get requestDetailsHelpQr =>
      'Present your donor QR code at the registration counter.';

  @override
  String get requestDetailsPledge => 'Pledge to donate';

  @override
  String get requestDetailsPledged => 'You have pledged';

  @override
  String requestDetailsCopied(String reference) {
    return 'Request ID $reference copied to clipboard.';
  }

  @override
  String requestDetailsPledgeAdded(String reference) {
    return 'You pledged to donate for request $reference.';
  }

  @override
  String requestDetailsPledgeRemoved(String reference) {
    return 'Pledge cancelled for request $reference.';
  }

  @override
  String get requestDetailsBloodStation => 'Blood Station';

  @override
  String get requestDetailsBloodBank => 'Blood Bank';

  @override
  String get requestDetailsDetails => 'Details';

  @override
  String get requestDetailsDetailsSubtitle =>
      'View details about blood request';

  @override
  String get requestDetailsUnitsRequested => 'Units requested';

  @override
  String get requestDetailsDateRequested => 'Date requested';

  @override
  String get requestDetailsRequestStatus => 'Request status';

  @override
  String get requestDetailsReference => 'Request reference';

  @override
  String get requestDetailsSuggestedFacilities =>
      'Suggested donation facilities';

  @override
  String get requestDetailsAcceptsDonors => 'Accepts donors';

  @override
  String get requestDetailsAcceptsDonorsSummary =>
      'Screens and collects blood from donors.';

  @override
  String get requestDetailsNoDonationLocations =>
      'No donation facilities are listed right now. Check again before travelling.';

  @override
  String get locationRaisedRequest => 'Raised this request';

  @override
  String locationDistance(String distance) {
    return '≈ $distance km (approximate, straight-line)';
  }

  @override
  String requestDetailsUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count units',
      one: '1 unit',
    );
    return '$_temp0';
  }

  @override
  String requestDetailsStillNeededCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count still needed',
      one: '1 still needed',
    );
    return '$_temp0';
  }

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileDonationHistory => 'Donation history';

  @override
  String get profileEligibility => 'Eligibility';

  @override
  String get profileSettings => 'Settings';

  @override
  String get profileTotalDonations => 'Total donations';

  @override
  String get profileEligible => 'Eligible';

  @override
  String get profileNotEligible => 'Not eligible';

  @override
  String get profileEligibilityUnknown => 'Unavailable';

  @override
  String get profileSignOut => 'Log out';

  @override
  String get profileQrTooltip => 'My donor QR';

  @override
  String get donorIdTitle => 'My Donor ID';

  @override
  String get donorIdSubtitle =>
      'Show this code to facility staff at the registration counter.';

  @override
  String get donorIdDownload => 'Download QR';

  @override
  String get donorIdDownloadFailed => 'Couldn\'t save the QR to your photos.';

  @override
  String get donorIdShare => 'Share QR';

  @override
  String qrSemanticsLabel(String label) {
    return 'QR code for $label';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'Manage your account and privacy.';

  @override
  String get settingsPersonalInformationSubtitle =>
      'Review the details on your donor record.';

  @override
  String get settingsPasswordSubtitle =>
      'Use your current password to set a new one.';

  @override
  String get settingsNotificationsSubtitle =>
      'Choose which updates you receive.';

  @override
  String get settingsContactsSubtitle =>
      'Review where you get messages and how you sign in.';

  @override
  String get settingsTermsSubtitle => 'Read the Terms and Data Privacy Notice.';

  @override
  String get settingsYourAccount => 'Your account';

  @override
  String get settingsPersonalInformation => 'Personal information';

  @override
  String get settingsChangePassword => 'Change password';

  @override
  String get settingsPrivacy => 'Privacy & notifications';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsLocationSharing => 'Location sharing';

  @override
  String get settingsContacts => 'Contacts';

  @override
  String get settingsTrustedDevices => 'Trusted devices';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsDarkMode => 'Dark mode';

  @override
  String get settingsLegal => 'Legal & support';

  @override
  String get settingsHelp => 'Help & FAQ';

  @override
  String get settingsTerms => 'Terms & Privacy';

  @override
  String get settingsAccountActions => 'Account actions';

  @override
  String get settingsDeactivate => 'Deactivate donor access';

  @override
  String get settingsStopData => 'Stop using my data';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String get settingsDone => 'Done';

  @override
  String get settingsRetry => 'Try again';

  @override
  String get settingsShowPassword => 'Show passwords';

  @override
  String get settingsHidePassword => 'Hide passwords';

  @override
  String get settingsCurrentPassword => 'Current password';

  @override
  String get settingsCurrentPasswordRequired => 'Enter your current password.';

  @override
  String get settingsNewPassword => 'New password';

  @override
  String get settingsNewPasswordRequired => 'Enter a new password.';

  @override
  String get settingsConfirmPassword => 'Confirm new password';

  @override
  String get settingsConfirmPasswordRequired => 'Confirm your new password.';

  @override
  String get settingsPasswordRequirements =>
      'At least 10 characters, with letters, numbers and symbols. Your other devices will be signed out.';

  @override
  String get settingsChangingPassword => 'Changing password…';

  @override
  String get settingsPasswordFailed =>
      'Your password could not be changed. Please try again.';

  @override
  String get settingsDeactivateTitle => 'Deactivate donor access?';

  @override
  String get settingsDeactivateSubtitle => 'You can reactivate at sign-in.';

  @override
  String get settingsDeactivateMatching =>
      'You stop receiving donor notifications, matching to blood requests, and counting toward blood-drive donor totals.';

  @override
  String get settingsDeactivateRecords =>
      'Blood banks keep your donation records and may still contact you directly.';

  @override
  String get settingsDeactivateOtherAccess =>
      'Your location-sharing consent and any staff or administrator access stay unchanged.';

  @override
  String get settingsDeactivateDonate =>
      'You can still visit a blood bank to donate; staff will assess your eligibility.';

  @override
  String get settingsDeactivateReturn =>
      'To return after signing out, sign in and choose Reactivate donor access.';

  @override
  String get settingsKeepAccess => 'Keep access';

  @override
  String get settingsDeactivateConfirm => 'Deactivate';

  @override
  String get settingsDeactivating => 'Deactivating…';

  @override
  String get settingsStopDataTitle => 'Stop using your data?';

  @override
  String get settingsStopDataSubtitle => 'This suspends every access you hold.';

  @override
  String get settingsStopDataAccess =>
      'Every access you hold is suspended, and you are signed out now.';

  @override
  String get settingsStopDataDonation =>
      'A donation you have in progress is cancelled.';

  @override
  String get settingsStopDataRecords =>
      'Your details are no longer used, and you are no longer contacted. Completed donations and the blood-safety record are kept, as the law requires.';

  @override
  String get settingsStopDataReturn =>
      'You cannot sign back in. An administrator can lift this, or a blood bank can if you come to donate, but your accesses stay suspended until someone reactivates them.';

  @override
  String get settingsWorking => 'Working…';

  @override
  String get settingsDemoAccountAction =>
      'This demo simulates the action. Real account data is unaffected.';

  @override
  String get settingsDevicesDescription =>
      'Review devices with account access.';

  @override
  String get settingsNoTrustedDevices => 'No trusted devices are listed.';

  @override
  String get settingsCurrentDevice => 'Current session';

  @override
  String get settingsDeviceLastUsedUnknown => 'Last used date unavailable';

  @override
  String get settingsContactRemoved => 'Contact removed.';

  @override
  String get settingsContactRemoveFailed =>
      'The contact could not be removed. Please try again.';

  @override
  String get settingsContactsLoadFailed => 'Your contacts could not be loaded.';

  @override
  String get settingsContactsDescription =>
      'Blood-bank staff can also help with your contacts.';

  @override
  String get settingsNoContacts => 'No contacts are listed.';

  @override
  String get settingsAddContact => 'Add a contact';

  @override
  String get settingsVerifyContact => 'Verify';

  @override
  String settingsVerifyContactSemantic(String contact) {
    return 'Verify $contact';
  }

  @override
  String get settingsAddContactTitle => 'Add a contact';

  @override
  String get settingsVerifyContactTitle => 'Verify your contact';

  @override
  String get settingsAddContactSubtitle => 'A code proves the contact is yours';

  @override
  String get settingsAddContactIntro =>
      'We send a 6-digit code to the contact. It is added to your account once you enter the code. You can hold two email addresses and two mobile numbers.';

  @override
  String get settingsAddContactField => 'Email address or mobile number';

  @override
  String get settingsAddContactPasswordHelp =>
      'We ask for your password so that nobody on a borrowed phone can add a contact to your account.';

  @override
  String get settingsAddContactSend => 'Send code';

  @override
  String settingsAddContactSent(String contact) {
    return 'A code was sent to $contact if it can be added. It is good for 5 minutes.';
  }

  @override
  String get settingsAddContactCodeHelp =>
      'Enter the 6 digits from that phone or inbox.';

  @override
  String get settingsAddContactStartOver =>
      'Send a new code, or use another contact';

  @override
  String settingsContactAdded(String contact) {
    return '$contact is now verified on your account.';
  }

  @override
  String get settingsContactVerified => 'Verified';

  @override
  String get settingsContactUnverified => 'Not verified';

  @override
  String get settingsContactTypeEmail => 'Email';

  @override
  String get settingsContactTypePhone => 'Phone number';

  @override
  String get settingsEmailDelivery => 'Email reminders and updates';

  @override
  String get settingsSmsDelivery => 'Text reminders and updates';

  @override
  String get settingsContactDeliveryDescription =>
      'You’ll still receive security notices.';

  @override
  String get settingsContactVerificationRequired =>
      'Verification is required before messages can be sent.';

  @override
  String get settingsContactRemoving => 'Removing…';

  @override
  String get settingsRemoveContactTitle => 'Remove this contact?';

  @override
  String get settingsRemoveContactSubtitle =>
      'Your other contacts will receive a notice.';

  @override
  String get settingsRemoveContact => 'Remove contact';

  @override
  String get settingsKeepContact => 'Keep contact';

  @override
  String get settingsLastVerifiedContact =>
      'Keep at least one verified contact. Your last verified contact cannot be removed.';

  @override
  String get settingsChoiceSaveFailed =>
      'Your choice could not be saved. Please try again.';

  @override
  String get settingsBreakStarted => 'Break started.';

  @override
  String get settingsBreakEnded => 'Break ended.';

  @override
  String get settingsNotificationsLoadFailed =>
      'Your notification choices could not be loaded.';

  @override
  String get settingsPauseUpdates => 'Pause reminders and updates';

  @override
  String get settingsResumeUpdates => 'Resume reminders and updates';

  @override
  String get settingsPauseDurationHint => 'Choose how long to pause.';

  @override
  String get settingsStartBreak => 'Start a break';

  @override
  String get settingsChoicesSaved => 'Choices saved.';

  @override
  String get settingsChooseBreakDuration =>
      'Pause reminders and updates for up to one year. Security notices still arrive.';

  @override
  String get settingsBreakAmount => 'Duration';

  @override
  String get settingsBreakAmountInvalid => 'Enter a whole number of 1 or more.';

  @override
  String get settingsBreakUnit => 'Unit';

  @override
  String get settingsBreakDays => 'Days';

  @override
  String get settingsBreakWeeks => 'Weeks';

  @override
  String get settingsBreakMonths => 'Months';

  @override
  String get settingsConfirmBreak => 'Start break';

  @override
  String get settingsBreakStarting => 'Starting break…';

  @override
  String get settingsPersonalInformationLoadFailed =>
      'Your details could not be loaded.';

  @override
  String get settingsPersonalInformationCorrections =>
      'To correct these recorded details, ask blood-bank staff or the DPO. See \"Your rights and choices\" in the Terms and Data Privacy Notice.';

  @override
  String get settingsFullName => 'Full name';

  @override
  String get settingsBirthdate => 'Birthdate';

  @override
  String get settingsSex => 'Sex';

  @override
  String get settingsAddress => 'Recorded address';

  @override
  String get settingsNotRecorded => 'Not recorded';

  @override
  String get settingsMale => 'Male';

  @override
  String get settingsFemale => 'Female';

  @override
  String get settingsLocationLoadFailed =>
      'Your location sharing could not be loaded.';

  @override
  String get settingsLocationDescription =>
      'Help blood banks find nearby donors.';

  @override
  String get settingsPrivacyNotice => 'Privacy notice';

  @override
  String get settingsLocationDetail =>
      'Only the nearest barangay is saved. Your exact position is never stored.';

  @override
  String get settingsLocationPermissionNeeded =>
      'Allow location in your phone settings to keep sharing.';

  @override
  String get settingsOpenPhoneSettings => 'Open settings';

  @override
  String get settingsContinue => 'Continue';

  @override
  String get settingsLocationBackgroundTitle =>
      'Keep sharing while the app is closed?';

  @override
  String get settingsLocationBackgroundDescription =>
      'To keep your location current, the app needs location access all the time. On the next screen, choose Allow all the time.';

  @override
  String get settingsLocationEnableTitle => 'Turn on location sharing?';

  @override
  String get settingsLocationEnableDescription =>
      'Blood-bank staff can use your approximate barangay to find nearby donors to contact. Your phone will ask for location access, including while the app is closed. Only the nearest barangay is saved, never your exact position. While sharing is on, it is refreshed automatically, about once an hour. You can turn it off at any time, which permanently deletes it.';

  @override
  String get settingsLocationEnable => 'Agree and share location';

  @override
  String get settingsLocationDisableTitle =>
      'Withdraw live location tracking consent?';

  @override
  String get settingsLocationDisableDescription =>
      'Your live location consent and stored live location will be permanently deleted. Your recorded home barangay and donation records will not change.';

  @override
  String get settingsLocationDisable => 'Withdraw consent';

  @override
  String get settingsTermsLoadFailed => 'The Terms could not be loaded.';

  @override
  String settingsDeviceLastUsed(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Last used $dateString';
  }

  @override
  String settingsDeviceRevoked(String device) {
    return 'Access revoked for $device.';
  }

  @override
  String settingsRevokeDevice(String device) {
    return 'Revoke access for $device';
  }

  @override
  String settingsDeliveryOn(String contact) {
    return 'Delivery is on for $contact.';
  }

  @override
  String settingsDeliveryOff(String contact) {
    return 'Delivery is off for $contact. In-app notifications stay on, and security notices still arrive.';
  }

  @override
  String settingsRemoveContactDescription(String contact) {
    return 'You’ll remove $contact from your account.';
  }

  @override
  String settingsBreakUntil(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Paused until $dateString';
  }

  @override
  String settingsBirthdateValue(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }
}
