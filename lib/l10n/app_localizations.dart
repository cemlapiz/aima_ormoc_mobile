import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// Application title shown by the operating system.
  ///
  /// In en, this message translates to:
  /// **'Aima Ormoc'**
  String get appTitle;

  /// Heading and submit action on the donor sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSignIn;

  /// Accessible status while the donor sign-in request is in progress.
  ///
  /// In en, this message translates to:
  /// **'Signing in'**
  String get loginSigningIn;

  /// Label for the donor account email field.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get loginEmail;

  /// Label for the donor account password field.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// Accessible action to reveal the sign-in password.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get loginShowPassword;

  /// Accessible action to conceal the sign-in password.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get loginHidePassword;

  /// Action that opens the password reset sheet.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// Action that explains how to get a staff-issued donor account.
  ///
  /// In en, this message translates to:
  /// **'Need a donor account?'**
  String get loginAccountHelp;

  /// Heading of the password reset sheet.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get passwordResetTitle;

  /// Explains that a 6-digit code is sent, by email to an email address and by text to a mobile number (B177).
  ///
  /// In en, this message translates to:
  /// **'Use the email or mobile number on your donor account. We’ll send you a 6-digit code: by email to an email address, by text to a mobile number.'**
  String get passwordResetIntro;

  /// Label for the account contact used to reset a password.
  ///
  /// In en, this message translates to:
  /// **'Email or mobile number'**
  String get passwordResetContact;

  /// Requests the reset link or code.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get passwordResetSend;

  /// Status while the reset request is in progress.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get passwordResetSending;

  /// Fallback instructions for the reset code, sent to an email address or a mobile number.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your email address or mobile number.'**
  String get passwordResetCodeIntro;

  /// Label for the password reset code field.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get passwordResetCode;

  /// Submits the reset code for verification.
  ///
  /// In en, this message translates to:
  /// **'Verify code'**
  String get passwordResetVerifyCode;

  /// Status while the reset code is being verified.
  ///
  /// In en, this message translates to:
  /// **'Checking code…'**
  String get passwordResetChecking;

  /// Returns to the contact field to request another reset code.
  ///
  /// In en, this message translates to:
  /// **'Ask for a new code'**
  String get passwordResetRequestNewCode;

  /// Instruction after the donor verifies their reset code.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password to sign in on this device.'**
  String get passwordResetPasswordIntro;

  /// Sets the new password and signs the donor in.
  ///
  /// In en, this message translates to:
  /// **'Set password and sign in'**
  String get passwordResetSave;

  /// Status while the new password is being saved.
  ///
  /// In en, this message translates to:
  /// **'Saving password…'**
  String get passwordResetSaving;

  /// Fallback email reset confirmation that keeps account existence private.
  ///
  /// In en, this message translates to:
  /// **'If an account matches, we’ll email a reset link. Open it in your browser, then sign in here with your new password.'**
  String get passwordResetLinkSent;

  /// Tooltip and accessible label for the initials button in the home header.
  ///
  /// In en, this message translates to:
  /// **'Account menu'**
  String get homeAccountMenu;

  /// Account header when at least one email or phone contact is verified; not donation eligibility.
  ///
  /// In en, this message translates to:
  /// **'Verified account'**
  String get homeAccountVerified;

  /// Positive account header when the loaded contacts contain no verified email or phone number.
  ///
  /// In en, this message translates to:
  /// **'Ready to verify'**
  String get homeAccountReadyToVerify;

  /// No description provided for @homeAccountVerificationLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking verification…'**
  String get homeAccountVerificationLoading;

  /// No description provided for @homeAccountVerificationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Verification unavailable'**
  String get homeAccountVerificationUnavailable;

  /// Account menu action that opens the donor profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get homeAccountProfile;

  /// Account menu action that opens the donor's QR code.
  ///
  /// In en, this message translates to:
  /// **'My QR'**
  String get homeAccountMyQr;

  /// Account menu action that switches to the dark theme.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get homeAccountDarkMode;

  /// Account menu action that switches to the light theme.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get homeAccountLightMode;

  /// Account menu action that opens donation history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get homeAccountHistory;

  /// Account menu action that signs out the donor.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get homeAccountLogout;

  /// No description provided for @homeEligibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Eligibility details'**
  String get homeEligibilityTitle;

  /// No description provided for @homeEligibilityDescription.
  ///
  /// In en, this message translates to:
  /// **'When you can donate'**
  String get homeEligibilityDescription;

  /// No description provided for @homeIndefiniteDeferralTitle.
  ///
  /// In en, this message translates to:
  /// **'Donating is on hold'**
  String get homeIndefiniteDeferralTitle;

  /// No description provided for @homeIndefiniteDeferralDescription.
  ///
  /// In en, this message translates to:
  /// **'There’s no return date yet. Check with your blood bank.'**
  String get homeIndefiniteDeferralDescription;

  /// No description provided for @homePermanentDeferralTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you for caring'**
  String get homePermanentDeferralTitle;

  /// No description provided for @homePermanentDeferralDescription.
  ///
  /// In en, this message translates to:
  /// **'Your deferral is permanent. You can support local blood drives in other ways.'**
  String get homePermanentDeferralDescription;

  /// No description provided for @homeRecoveryWaveAnimation.
  ///
  /// In en, this message translates to:
  /// **'Recovery ring animation'**
  String get homeRecoveryWaveAnimation;

  /// No description provided for @homeRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to recharge'**
  String get homeRecoveryTitle;

  /// Friendly Home heading during the post-donation waiting period.
  ///
  /// In en, this message translates to:
  /// **'Time to recharge, {firstName}'**
  String homeRecoveryTitleWithName(String firstName);

  /// No description provided for @homeRecoveryDayCount.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String homeRecoveryDayCount(int count);

  /// No description provided for @homeRecoveryTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {day left} other {days left}}'**
  String homeRecoveryTimeLeft(int count);

  /// No description provided for @homeRecoveryEligibleAgain.
  ///
  /// In en, this message translates to:
  /// **'Eligible again {date}'**
  String homeRecoveryEligibleAgain(DateTime date);

  /// No description provided for @homeRecoveryLastDonation.
  ///
  /// In en, this message translates to:
  /// **'Last donated {date}'**
  String homeRecoveryLastDonation(DateTime date);

  /// No description provided for @homeRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Requests for you'**
  String get homeRequestsTitle;

  /// No description provided for @homeRequestsViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all requests'**
  String get homeRequestsViewAll;

  /// No description provided for @homeRequestsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the open requests. Try again.'**
  String get homeRequestsLoadError;

  /// No description provided for @homeRequestsRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Could not update requests. Showing the last loaded requests.'**
  String get homeRequestsRefreshError;

  /// No description provided for @homeRequestsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading requests'**
  String get homeRequestsLoading;

  /// No description provided for @requestsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search request'**
  String get requestsSearchHint;

  /// No description provided for @requestsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 request} other {{count} requests}}'**
  String requestsCount(int count);

  /// No description provided for @requestDonationsNeeded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 donation needed} other {{count} donations needed}}'**
  String requestDonationsNeeded(int count);

  /// No description provided for @requestsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter requests'**
  String get requestsFilterTitle;

  /// No description provided for @requestsUrgency.
  ///
  /// In en, this message translates to:
  /// **'Urgency'**
  String get requestsUrgency;

  /// No description provided for @requestsAll.
  ///
  /// In en, this message translates to:
  /// **'All requests'**
  String get requestsAll;

  /// No description provided for @requestsEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get requestsEmergency;

  /// No description provided for @requestsRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get requestsRegular;

  /// No description provided for @requestsFacility.
  ///
  /// In en, this message translates to:
  /// **'Facility'**
  String get requestsFacility;

  /// No description provided for @requestsAllFacilities.
  ///
  /// In en, this message translates to:
  /// **'All facilities'**
  String get requestsAllFacilities;

  /// No description provided for @requestsResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get requestsResetFilters;

  /// No description provided for @requestsApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get requestsApplyFilters;

  /// No description provided for @requestsSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort requests'**
  String get requestsSortTitle;

  /// No description provided for @requestsSortDefault.
  ///
  /// In en, this message translates to:
  /// **'Default order'**
  String get requestsSortDefault;

  /// No description provided for @requestsSortMostNeeded.
  ///
  /// In en, this message translates to:
  /// **'Most needed first'**
  String get requestsSortMostNeeded;

  /// No description provided for @requestsSortFacility.
  ///
  /// In en, this message translates to:
  /// **'Facility name (A–Z)'**
  String get requestsSortFacility;

  /// No description provided for @requestsNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching requests'**
  String get requestsNoMatches;

  /// No description provided for @requestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No open requests for your blood type'**
  String get requestsEmpty;

  /// The All requests list is empty because nothing is published.
  ///
  /// In en, this message translates to:
  /// **'No requests to show'**
  String get requestsAllEmpty;

  /// The Requests tab that lists requests matching the donor's blood type.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get requestsForYouTab;

  /// The Requests tab that lists every published request, whatever the blood type.
  ///
  /// In en, this message translates to:
  /// **'All requests'**
  String get requestsAllTab;

  /// No description provided for @requestsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the open requests. Check your connection and try again.'**
  String get requestsLoadError;

  /// No description provided for @requestsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get requestsLoadMore;

  /// No description provided for @requestsLoadingMore.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get requestsLoadingMore;

  /// No description provided for @requestsLoadMoreError.
  ///
  /// In en, this message translates to:
  /// **'Could not load more requests. Try again.'**
  String get requestsLoadMoreError;

  /// No description provided for @requestsClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get requestsClearSelection;

  /// No description provided for @requestDetailsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading request details…'**
  String get requestDetailsLoading;

  /// No description provided for @requestDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get requestDetailsTitle;

  /// No description provided for @requestDetailsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this request. Check your connection and try again.'**
  String get requestDetailsError;

  /// No description provided for @requestDetailsInvalid.
  ///
  /// In en, this message translates to:
  /// **'This request could not be read. Please try again.'**
  String get requestDetailsInvalid;

  /// No description provided for @requestDetailsGone.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer open.'**
  String get requestDetailsGone;

  /// No description provided for @requestDetailsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get requestDetailsClose;

  /// No description provided for @requestDetailsCopyReference.
  ///
  /// In en, this message translates to:
  /// **'Copy request reference'**
  String get requestDetailsCopyReference;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @homeFacilitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Blood service facilities'**
  String get homeFacilitiesTitle;

  /// No description provided for @homeFacilitiesViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all facilities'**
  String get homeFacilitiesViewAll;

  /// No description provided for @facilityViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View facility details'**
  String get facilityViewDetails;

  /// No description provided for @facilityAbout.
  ///
  /// In en, this message translates to:
  /// **'About this facility'**
  String get facilityAbout;

  /// No description provided for @facilityDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get facilityDetailsSection;

  /// No description provided for @facilityScheduleSection.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get facilityScheduleSection;

  /// No description provided for @facilityScheduleDaily.
  ///
  /// In en, this message translates to:
  /// **'Open Mon–Sun {hours}'**
  String facilityScheduleDaily(String hours);

  /// No description provided for @facilityScheduleAlwaysOpen.
  ///
  /// In en, this message translates to:
  /// **'Open 24/7'**
  String get facilityScheduleAlwaysOpen;

  /// No description provided for @facilityContactsSection.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get facilityContactsSection;

  /// No description provided for @facilityCall.
  ///
  /// In en, this message translates to:
  /// **'Call facility'**
  String get facilityCall;

  /// No description provided for @facilityCallFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the dialer.'**
  String get facilityCallFailed;

  /// No description provided for @facilityDirections.
  ///
  /// In en, this message translates to:
  /// **'Get directions'**
  String get facilityDirections;

  /// No description provided for @facilityBloodSupply.
  ///
  /// In en, this message translates to:
  /// **'Blood supply'**
  String get facilityBloodSupply;

  /// No description provided for @facilityAcceptsDonors.
  ///
  /// In en, this message translates to:
  /// **'Accepts donors'**
  String get facilityAcceptsDonors;

  /// No description provided for @facilityToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get facilityToday;

  /// No description provided for @facilityBloodSupplyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No blood supply updates.'**
  String get facilityBloodSupplyEmpty;

  /// No description provided for @facilityBloodSupplySeeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get facilityBloodSupplySeeMore;

  /// No description provided for @facilityBloodSupplyCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get facilityBloodSupplyCritical;

  /// No description provided for @facilityBloodSupplyLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get facilityBloodSupplyLow;

  /// No description provided for @facilityBloodSupplyAdequate.
  ///
  /// In en, this message translates to:
  /// **'Adequate'**
  String get facilityBloodSupplyAdequate;

  /// No description provided for @facilityBloodSupplyShortages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No shortages} =1 {1 shortage} other {{count} shortages}}'**
  String facilityBloodSupplyShortages(int count);

  /// No description provided for @facilityBloodSupplyFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get facilityBloodSupplyFilterAll;

  /// No description provided for @facilityBloodSupplyUnits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 unit} other {{count} units}}'**
  String facilityBloodSupplyUnits(int count);

  /// No description provided for @facilityBloodSupplyLine.
  ///
  /// In en, this message translates to:
  /// **'{component}: {wording}'**
  String facilityBloodSupplyLine(String component, String wording);

  /// No description provided for @facilityOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'View {name}'**
  String facilityOpenDetails(String name);

  /// No description provided for @facilityNoCollection.
  ///
  /// In en, this message translates to:
  /// **'Does not collect donations'**
  String get facilityNoCollection;

  /// No description provided for @homeFacilitiesRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Could not update facilities. Showing the last loaded information.'**
  String get homeFacilitiesRefreshError;

  /// No description provided for @visitLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your current donation visit'**
  String get visitLoading;

  /// Tooltip and accessible action label for the interactive smile emblem in the active visit header.
  ///
  /// In en, this message translates to:
  /// **'Change smile shape'**
  String get visitChangeShape;

  /// Accessible action that restores the smile emblem's original puffy diamond shape.
  ///
  /// In en, this message translates to:
  /// **'Reset smile shape'**
  String get visitResetShape;

  /// Tooltip describing how to cycle and reset the decorative smile shape.
  ///
  /// In en, this message translates to:
  /// **'Tap to change shape. Double-tap or press Escape to reset.'**
  String get visitShapeHint;

  /// No description provided for @visitLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not check your current visit. Try again.'**
  String get visitLoadError;

  /// No description provided for @visitRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Could not update your visit. Showing the last confirmed information.'**
  String get visitRefreshError;

  /// No description provided for @visitWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {step}'**
  String visitWaitingFor(String step);

  /// No description provided for @visitCheckedInDate.
  ///
  /// In en, this message translates to:
  /// **'Checked in {date}'**
  String visitCheckedInDate(String date);

  /// No description provided for @visitUpdatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit updates'**
  String get visitUpdatesTitle;

  /// No description provided for @visitUpdatesDescription.
  ///
  /// In en, this message translates to:
  /// **'Steps staff recorded for your visit.'**
  String get visitUpdatesDescription;

  /// No description provided for @visitUpdatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No updates yet. Staff record each step here.'**
  String get visitUpdatesEmpty;

  /// No description provided for @visitUpdatesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No updates recorded yet} =1 {1 update recorded by staff} other {{count} updates recorded by staff}}'**
  String visitUpdatesCount(int count);

  /// No description provided for @homeFacilitiesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading facilities'**
  String get homeFacilitiesLoading;

  /// No description provided for @homeFacilitiesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load facilities. Try again.'**
  String get homeFacilitiesError;

  /// No description provided for @homeFacilitiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No facilities are listed right now. Check back later.'**
  String get homeFacilitiesEmpty;

  /// No description provided for @facilityDoesNotCollect.
  ///
  /// In en, this message translates to:
  /// **'{kind} • does not collect donations'**
  String facilityDoesNotCollect(String kind);

  /// No description provided for @homeDrivesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading blood drives'**
  String get homeDrivesLoading;

  /// No description provided for @homeDrivesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load blood drives. Try again.'**
  String get homeDrivesError;

  /// No description provided for @homeDrivesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No upcoming drives right now. Check back later for scheduled drives.'**
  String get homeDrivesEmpty;

  /// No description provided for @driveStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get driveStatusUpcoming;

  /// No description provided for @driveStatusOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get driveStatusOngoing;

  /// No description provided for @driveOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open drive details'**
  String get driveOpenDetails;

  /// No description provided for @driveCoverLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover photo of the blood drive at {venue}'**
  String driveCoverLabel(String venue);

  /// No description provided for @driveWilling.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get driveWilling;

  /// No description provided for @driveWithdrawResponse.
  ///
  /// In en, this message translates to:
  /// **'Withdraw response'**
  String get driveWithdrawResponse;

  /// No description provided for @driveSavingResponse.
  ///
  /// In en, this message translates to:
  /// **'Saving response…'**
  String get driveSavingResponse;

  /// No description provided for @driveResponseRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your willingness to attend was recorded.'**
  String get driveResponseRecorded;

  /// No description provided for @driveResponseWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Your willingness to attend was withdrawn.'**
  String get driveResponseWithdrawn;

  /// No description provided for @driveResponseFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to update your attendance response. Please try again.'**
  String get driveResponseFailed;

  /// No description provided for @driveResponseBlocked.
  ///
  /// In en, this message translates to:
  /// **'You cannot mark yourself willing for this drive.'**
  String get driveResponseBlocked;

  /// No description provided for @driveOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer: {name}'**
  String driveOrganizer(String name);

  /// No description provided for @drivePreparationTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you donate'**
  String get drivePreparationTitle;

  /// No description provided for @drivePreparationSleep.
  ///
  /// In en, this message translates to:
  /// **'Get 6–8 hours of sleep the night before.'**
  String get drivePreparationSleep;

  /// No description provided for @drivePreparationHydrate.
  ///
  /// In en, this message translates to:
  /// **'Drink 3–4 glasses of water before heading to the drive.'**
  String get drivePreparationHydrate;

  /// No description provided for @drivePreparationMeal.
  ///
  /// In en, this message translates to:
  /// **'Eat a light, non-greasy meal 1–2 hours prior.'**
  String get drivePreparationMeal;

  /// No description provided for @drivePreparationAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Avoid alcohol 24 hours prior to donation.'**
  String get drivePreparationAlcohol;

  /// No description provided for @drivePreparationId.
  ///
  /// In en, this message translates to:
  /// **'Bring your official government or school ID.'**
  String get drivePreparationId;

  /// No description provided for @driveAddDemoReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder (demo)'**
  String get driveAddDemoReminder;

  /// No description provided for @driveDemoReminderAdded.
  ///
  /// In en, this message translates to:
  /// **'Reminder added to your schedule for {venue}.'**
  String driveDemoReminderAdded(String venue);

  /// No description provided for @driveViewLocation.
  ///
  /// In en, this message translates to:
  /// **'View location'**
  String get driveViewLocation;

  /// No description provided for @driveOpenLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'The location could not be opened on this phone.'**
  String get driveOpenLocationFailed;

  /// No description provided for @driveToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get driveToday;

  /// No description provided for @driveDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1 {1 day to go} other {{days} days to go}}'**
  String driveDaysToGo(int days);

  /// No description provided for @drivesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search drives'**
  String get drivesSearchHint;

  /// No description provided for @drivesFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter drives'**
  String get drivesFilterTitle;

  /// No description provided for @drivesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All upcoming'**
  String get drivesFilterAll;

  /// No description provided for @drivesFilterWilling.
  ///
  /// In en, this message translates to:
  /// **'Pledged by me'**
  String get drivesFilterWilling;

  /// No description provided for @drivesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 drive} other {{count} drives}}'**
  String drivesCount(num count);

  /// No description provided for @drivesNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No drives match your search or filters.'**
  String get drivesNoMatches;

  /// No description provided for @drivesClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get drivesClearFilters;

  /// No description provided for @drivesLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get drivesLoadMore;

  /// No description provided for @drivesGuidelinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Mobile donation preparation'**
  String get drivesGuidelinesTitle;

  /// No description provided for @drivesGuidelinesBody.
  ///
  /// In en, this message translates to:
  /// **'Ensure at least 6-8 hours of sleep the night before, drink plenty of fluids, and eat a non-fatty meal prior to arriving at the mobile venue. Bring a valid government ID or your Ormoc Blood Donor card.'**
  String get drivesGuidelinesBody;

  /// No description provided for @requestDetailsShare.
  ///
  /// In en, this message translates to:
  /// **'Share request'**
  String get requestDetailsShare;

  /// No description provided for @requestDetailsQr.
  ///
  /// In en, this message translates to:
  /// **'Show request QR code'**
  String get requestDetailsQr;

  /// No description provided for @requestDetailsQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Request QR code'**
  String get requestDetailsQrTitle;

  /// No description provided for @requestDetailsQrDescription.
  ///
  /// In en, this message translates to:
  /// **'Show this code to facility staff at intake. It does not book a donation or reserve a slot.'**
  String get requestDetailsQrDescription;

  /// No description provided for @requestDetailsShareUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This request can no longer be shared.'**
  String get requestDetailsShareUnavailable;

  /// No description provided for @requestDetailsShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Sharing is not available on this phone.'**
  String get requestDetailsShareFailed;

  /// No description provided for @requestDetailsPublicPage.
  ///
  /// In en, this message translates to:
  /// **'Public progress page'**
  String get requestDetailsPublicPage;

  /// No description provided for @requestDetailsCopyPublicLink.
  ///
  /// In en, this message translates to:
  /// **'Copy public link'**
  String get requestDetailsCopyPublicLink;

  /// No description provided for @requestDetailsPublicLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Public link copied.'**
  String get requestDetailsPublicLinkCopied;

  /// No description provided for @requestDetailsPublicLinkCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t copy the public link. Try again.'**
  String get requestDetailsPublicLinkCopyFailed;

  /// No description provided for @requestDetailsShareFacebook.
  ///
  /// In en, this message translates to:
  /// **'Share to Facebook'**
  String get requestDetailsShareFacebook;

  /// No description provided for @requestDetailsPublished.
  ///
  /// In en, this message translates to:
  /// **'Published {date}'**
  String requestDetailsPublished(String date);

  /// No description provided for @requestDetailsFulfillment.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get requestDetailsFulfillment;

  /// No description provided for @requestDetailsStillNeeded.
  ///
  /// In en, this message translates to:
  /// **'Still needed'**
  String get requestDetailsStillNeeded;

  /// No description provided for @requestDetailsOngoing.
  ///
  /// In en, this message translates to:
  /// **'Donations ongoing'**
  String get requestDetailsOngoing;

  /// No description provided for @requestDetailsReadyOnSite.
  ///
  /// In en, this message translates to:
  /// **'Units ready'**
  String get requestDetailsReadyOnSite;

  /// No description provided for @requestDetailsFulfilledCount.
  ///
  /// In en, this message translates to:
  /// **'{fulfilled} of {total} fulfilled'**
  String requestDetailsFulfilledCount(int fulfilled, int total);

  /// No description provided for @requestDetailsRequestedGroup.
  ///
  /// In en, this message translates to:
  /// **'Requested: blood group {bloodGroup}'**
  String requestDetailsRequestedGroup(String bloodGroup);

  /// No description provided for @requestDetailsNoCollection.
  ///
  /// In en, this message translates to:
  /// **'This facility is a blood station and does not collect donations. Ask a blood bank where to donate.'**
  String get requestDetailsNoCollection;

  /// No description provided for @requestDetailsHowYouCanHelp.
  ///
  /// In en, this message translates to:
  /// **'How you can help'**
  String get requestDetailsHowYouCanHelp;

  /// No description provided for @requestDetailsHelpSleep.
  ///
  /// In en, this message translates to:
  /// **'Get at least 6–8 hours of sleep and drink plenty of water.'**
  String get requestDetailsHelpSleep;

  /// No description provided for @requestDetailsHelpId.
  ///
  /// In en, this message translates to:
  /// **'Bring your official government or school ID to the reception desk.'**
  String get requestDetailsHelpId;

  /// No description provided for @requestDetailsHelpQr.
  ///
  /// In en, this message translates to:
  /// **'Present your donor QR code at the registration counter.'**
  String get requestDetailsHelpQr;

  /// No description provided for @requestDetailsPledge.
  ///
  /// In en, this message translates to:
  /// **'Pledge to donate'**
  String get requestDetailsPledge;

  /// No description provided for @requestDetailsPledged.
  ///
  /// In en, this message translates to:
  /// **'You have pledged'**
  String get requestDetailsPledged;

  /// No description provided for @requestDetailsCopied.
  ///
  /// In en, this message translates to:
  /// **'Request ID {reference} copied to clipboard.'**
  String requestDetailsCopied(String reference);

  /// No description provided for @requestDetailsPledgeAdded.
  ///
  /// In en, this message translates to:
  /// **'You pledged to donate for request {reference}.'**
  String requestDetailsPledgeAdded(String reference);

  /// No description provided for @requestDetailsPledgeRemoved.
  ///
  /// In en, this message translates to:
  /// **'Pledge cancelled for request {reference}.'**
  String requestDetailsPledgeRemoved(String reference);

  /// No description provided for @requestDetailsBloodStation.
  ///
  /// In en, this message translates to:
  /// **'Blood Station'**
  String get requestDetailsBloodStation;

  /// No description provided for @requestDetailsBloodBank.
  ///
  /// In en, this message translates to:
  /// **'Blood Bank'**
  String get requestDetailsBloodBank;

  /// No description provided for @requestDetailsDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get requestDetailsDetails;

  /// No description provided for @requestDetailsDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View details about blood request'**
  String get requestDetailsDetailsSubtitle;

  /// No description provided for @requestDetailsUnitsRequested.
  ///
  /// In en, this message translates to:
  /// **'Units requested'**
  String get requestDetailsUnitsRequested;

  /// No description provided for @requestDetailsDateRequested.
  ///
  /// In en, this message translates to:
  /// **'Date requested'**
  String get requestDetailsDateRequested;

  /// No description provided for @requestDetailsRequestStatus.
  ///
  /// In en, this message translates to:
  /// **'Request status'**
  String get requestDetailsRequestStatus;

  /// No description provided for @requestDetailsReference.
  ///
  /// In en, this message translates to:
  /// **'Request reference'**
  String get requestDetailsReference;

  /// No description provided for @requestDetailsSuggestedFacilities.
  ///
  /// In en, this message translates to:
  /// **'Suggested donation facilities'**
  String get requestDetailsSuggestedFacilities;

  /// No description provided for @requestDetailsAcceptsDonors.
  ///
  /// In en, this message translates to:
  /// **'Accepts donors'**
  String get requestDetailsAcceptsDonors;

  /// No description provided for @requestDetailsAcceptsDonorsSummary.
  ///
  /// In en, this message translates to:
  /// **'Screens and collects blood from donors.'**
  String get requestDetailsAcceptsDonorsSummary;

  /// No description provided for @requestDetailsNoDonationLocations.
  ///
  /// In en, this message translates to:
  /// **'No donation facilities are listed right now. Check again before travelling.'**
  String get requestDetailsNoDonationLocations;

  /// No description provided for @locationRaisedRequest.
  ///
  /// In en, this message translates to:
  /// **'Raised this request'**
  String get locationRaisedRequest;

  /// No description provided for @locationDistance.
  ///
  /// In en, this message translates to:
  /// **'≈ {distance} km (approximate, straight-line)'**
  String locationDistance(String distance);

  /// No description provided for @requestDetailsUnits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 unit} other {{count} units}}'**
  String requestDetailsUnits(int count);

  /// No description provided for @requestDetailsStillNeededCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 still needed} other {{count} still needed}}'**
  String requestDetailsStillNeededCount(int count);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileDonationHistory.
  ///
  /// In en, this message translates to:
  /// **'Donation history'**
  String get profileDonationHistory;

  /// No description provided for @profileEligibility.
  ///
  /// In en, this message translates to:
  /// **'Eligibility'**
  String get profileEligibility;

  /// No description provided for @profileSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileSettings;

  /// No description provided for @profileTotalDonations.
  ///
  /// In en, this message translates to:
  /// **'Total donations'**
  String get profileTotalDonations;

  /// No description provided for @profileEligible.
  ///
  /// In en, this message translates to:
  /// **'Eligible'**
  String get profileEligible;

  /// Status for a donor who is waiting, deferred, or past the age limit.
  ///
  /// In en, this message translates to:
  /// **'Not eligible'**
  String get profileNotEligible;

  /// No description provided for @profileEligibilityUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get profileEligibilityUnknown;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profileSignOut;

  /// No description provided for @profileQrTooltip.
  ///
  /// In en, this message translates to:
  /// **'My donor QR'**
  String get profileQrTooltip;

  /// Title of the donor ID card sheet.
  ///
  /// In en, this message translates to:
  /// **'My Donor ID'**
  String get donorIdTitle;

  /// No description provided for @donorIdSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show this code to facility staff at the registration counter.'**
  String get donorIdSubtitle;

  /// No description provided for @donorIdDownload.
  ///
  /// In en, this message translates to:
  /// **'Download QR'**
  String get donorIdDownload;

  /// No description provided for @donorIdDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the QR to your photos.'**
  String get donorIdDownloadFailed;

  /// No description provided for @donorIdShare.
  ///
  /// In en, this message translates to:
  /// **'Share QR'**
  String get donorIdShare;

  /// No description provided for @qrSemanticsLabel.
  ///
  /// In en, this message translates to:
  /// **'QR code for {label}'**
  String qrSemanticsLabel(String label);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your account and privacy.'**
  String get settingsSubtitle;

  /// No description provided for @settingsPersonalInformationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review the details on your donor record.'**
  String get settingsPersonalInformationSubtitle;

  /// No description provided for @settingsPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use your current password to set a new one.'**
  String get settingsPasswordSubtitle;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which updates you receive.'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsContactsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review where you get messages and how you sign in.'**
  String get settingsContactsSubtitle;

  /// No description provided for @settingsTermsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read the Terms and Data Privacy Notice.'**
  String get settingsTermsSubtitle;

  /// No description provided for @settingsYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get settingsYourAccount;

  /// No description provided for @settingsPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get settingsPersonalInformation;

  /// No description provided for @settingsChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get settingsChangePassword;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & notifications'**
  String get settingsPrivacy;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsLocationSharing.
  ///
  /// In en, this message translates to:
  /// **'Location sharing'**
  String get settingsLocationSharing;

  /// No description provided for @settingsContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get settingsContacts;

  /// No description provided for @settingsTrustedDevices.
  ///
  /// In en, this message translates to:
  /// **'Trusted devices'**
  String get settingsTrustedDevices;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get settingsDarkMode;

  /// No description provided for @settingsLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal & support'**
  String get settingsLegal;

  /// No description provided for @settingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get settingsHelp;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy'**
  String get settingsTerms;

  /// No description provided for @settingsAccountActions.
  ///
  /// In en, this message translates to:
  /// **'Account actions'**
  String get settingsAccountActions;

  /// No description provided for @settingsDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate donor access'**
  String get settingsDeactivate;

  /// No description provided for @settingsStopData.
  ///
  /// In en, this message translates to:
  /// **'Stop using my data'**
  String get settingsStopData;

  /// No description provided for @settingsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settingsCancel;

  /// No description provided for @settingsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get settingsDone;

  /// No description provided for @settingsRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get settingsRetry;

  /// No description provided for @settingsShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show passwords'**
  String get settingsShowPassword;

  /// No description provided for @settingsHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide passwords'**
  String get settingsHidePassword;

  /// No description provided for @settingsCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get settingsCurrentPassword;

  /// No description provided for @settingsCurrentPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password.'**
  String get settingsCurrentPasswordRequired;

  /// No description provided for @settingsNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get settingsNewPassword;

  /// No description provided for @settingsNewPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a new password.'**
  String get settingsNewPasswordRequired;

  /// No description provided for @settingsConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get settingsConfirmPassword;

  /// No description provided for @settingsConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm your new password.'**
  String get settingsConfirmPasswordRequired;

  /// No description provided for @settingsPasswordRequirements.
  ///
  /// In en, this message translates to:
  /// **'At least 10 characters, with letters, numbers and symbols. Your other devices will be signed out.'**
  String get settingsPasswordRequirements;

  /// No description provided for @settingsChangingPassword.
  ///
  /// In en, this message translates to:
  /// **'Changing password…'**
  String get settingsChangingPassword;

  /// No description provided for @settingsPasswordFailed.
  ///
  /// In en, this message translates to:
  /// **'Your password could not be changed. Please try again.'**
  String get settingsPasswordFailed;

  /// No description provided for @settingsDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate donor access?'**
  String get settingsDeactivateTitle;

  /// No description provided for @settingsDeactivateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can reactivate at sign-in.'**
  String get settingsDeactivateSubtitle;

  /// No description provided for @settingsDeactivateMatching.
  ///
  /// In en, this message translates to:
  /// **'You stop receiving donor notifications, matching to blood requests, and counting toward blood-drive donor totals.'**
  String get settingsDeactivateMatching;

  /// No description provided for @settingsDeactivateRecords.
  ///
  /// In en, this message translates to:
  /// **'Blood banks keep your donation records and may still contact you directly.'**
  String get settingsDeactivateRecords;

  /// No description provided for @settingsDeactivateOtherAccess.
  ///
  /// In en, this message translates to:
  /// **'Your location-sharing consent and any staff or administrator access stay unchanged.'**
  String get settingsDeactivateOtherAccess;

  /// No description provided for @settingsDeactivateDonate.
  ///
  /// In en, this message translates to:
  /// **'You can still visit a blood bank to donate; staff will assess your eligibility.'**
  String get settingsDeactivateDonate;

  /// No description provided for @settingsDeactivateReturn.
  ///
  /// In en, this message translates to:
  /// **'To return after signing out, sign in and choose Reactivate donor access.'**
  String get settingsDeactivateReturn;

  /// No description provided for @settingsKeepAccess.
  ///
  /// In en, this message translates to:
  /// **'Keep access'**
  String get settingsKeepAccess;

  /// No description provided for @settingsDeactivateConfirm.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get settingsDeactivateConfirm;

  /// No description provided for @settingsDeactivating.
  ///
  /// In en, this message translates to:
  /// **'Deactivating…'**
  String get settingsDeactivating;

  /// No description provided for @settingsStopDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop using your data?'**
  String get settingsStopDataTitle;

  /// No description provided for @settingsStopDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This suspends every access you hold.'**
  String get settingsStopDataSubtitle;

  /// No description provided for @settingsStopDataAccess.
  ///
  /// In en, this message translates to:
  /// **'Every access you hold is suspended, and you are signed out now.'**
  String get settingsStopDataAccess;

  /// No description provided for @settingsStopDataDonation.
  ///
  /// In en, this message translates to:
  /// **'A donation you have in progress is cancelled.'**
  String get settingsStopDataDonation;

  /// No description provided for @settingsStopDataRecords.
  ///
  /// In en, this message translates to:
  /// **'Your details are no longer used, and you are no longer contacted. Completed donations and the blood-safety record are kept, as the law requires.'**
  String get settingsStopDataRecords;

  /// No description provided for @settingsStopDataReturn.
  ///
  /// In en, this message translates to:
  /// **'You cannot sign back in. An administrator can lift this, or a blood bank can if you come to donate, but your accesses stay suspended until someone reactivates them.'**
  String get settingsStopDataReturn;

  /// No description provided for @settingsWorking.
  ///
  /// In en, this message translates to:
  /// **'Working…'**
  String get settingsWorking;

  /// No description provided for @settingsDemoAccountAction.
  ///
  /// In en, this message translates to:
  /// **'This demo simulates the action. Real account data is unaffected.'**
  String get settingsDemoAccountAction;

  /// No description provided for @settingsDevicesDescription.
  ///
  /// In en, this message translates to:
  /// **'Review devices with account access.'**
  String get settingsDevicesDescription;

  /// No description provided for @settingsNoTrustedDevices.
  ///
  /// In en, this message translates to:
  /// **'No trusted devices are listed.'**
  String get settingsNoTrustedDevices;

  /// No description provided for @settingsCurrentDevice.
  ///
  /// In en, this message translates to:
  /// **'Current session'**
  String get settingsCurrentDevice;

  /// No description provided for @settingsDeviceLastUsedUnknown.
  ///
  /// In en, this message translates to:
  /// **'Last used date unavailable'**
  String get settingsDeviceLastUsedUnknown;

  /// No description provided for @settingsContactRemoved.
  ///
  /// In en, this message translates to:
  /// **'Contact removed.'**
  String get settingsContactRemoved;

  /// No description provided for @settingsContactRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'The contact could not be removed. Please try again.'**
  String get settingsContactRemoveFailed;

  /// No description provided for @settingsContactsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your contacts could not be loaded.'**
  String get settingsContactsLoadFailed;

  /// No description provided for @settingsContactsDescription.
  ///
  /// In en, this message translates to:
  /// **'Blood-bank staff can also help with your contacts.'**
  String get settingsContactsDescription;

  /// No description provided for @settingsNoContacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts are listed.'**
  String get settingsNoContacts;

  /// No description provided for @settingsAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add a contact'**
  String get settingsAddContact;

  /// Button beside a contact that is not verified. It opens the page that sends a code to that contact.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get settingsVerifyContact;

  /// Spoken label of the Verify button beside one contact.
  ///
  /// In en, this message translates to:
  /// **'Verify {contact}'**
  String settingsVerifyContactSemantic(String contact);

  /// No description provided for @settingsAddContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a contact'**
  String get settingsAddContactTitle;

  /// No description provided for @settingsVerifyContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your contact'**
  String get settingsVerifyContactTitle;

  /// No description provided for @settingsAddContactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A code proves the contact is yours'**
  String get settingsAddContactSubtitle;

  /// No description provided for @settingsAddContactIntro.
  ///
  /// In en, this message translates to:
  /// **'We send a 6-digit code to the contact. It is added to your account once you enter the code. You can hold two email addresses and two mobile numbers.'**
  String get settingsAddContactIntro;

  /// No description provided for @settingsAddContactField.
  ///
  /// In en, this message translates to:
  /// **'Email address or mobile number'**
  String get settingsAddContactField;

  /// No description provided for @settingsAddContactPasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'We ask for your password so that nobody on a borrowed phone can add a contact to your account.'**
  String get settingsAddContactPasswordHelp;

  /// No description provided for @settingsAddContactSend.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get settingsAddContactSend;

  /// Shown after a code was asked for. It reads the same for every contact, so it does not say whether the contact can be added.
  ///
  /// In en, this message translates to:
  /// **'A code was sent to {contact} if it can be added. It is good for 5 minutes.'**
  String settingsAddContactSent(String contact);

  /// No description provided for @settingsAddContactCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digits from that phone or inbox.'**
  String get settingsAddContactCodeHelp;

  /// No description provided for @settingsAddContactStartOver.
  ///
  /// In en, this message translates to:
  /// **'Send a new code, or use another contact'**
  String get settingsAddContactStartOver;

  /// Confirmation after a contact was added or verified.
  ///
  /// In en, this message translates to:
  /// **'{contact} is now verified on your account.'**
  String settingsContactAdded(String contact);

  /// No description provided for @settingsContactVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get settingsContactVerified;

  /// No description provided for @settingsContactUnverified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get settingsContactUnverified;

  /// Contact type shown under an email address in Contacts.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get settingsContactTypeEmail;

  /// Contact type shown under a phone number in Contacts.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get settingsContactTypePhone;

  /// No description provided for @settingsEmailDelivery.
  ///
  /// In en, this message translates to:
  /// **'Email reminders and updates'**
  String get settingsEmailDelivery;

  /// No description provided for @settingsSmsDelivery.
  ///
  /// In en, this message translates to:
  /// **'Text reminders and updates'**
  String get settingsSmsDelivery;

  /// No description provided for @settingsContactDeliveryDescription.
  ///
  /// In en, this message translates to:
  /// **'You’ll still receive security notices.'**
  String get settingsContactDeliveryDescription;

  /// No description provided for @settingsContactVerificationRequired.
  ///
  /// In en, this message translates to:
  /// **'Verification is required before messages can be sent.'**
  String get settingsContactVerificationRequired;

  /// No description provided for @settingsContactRemoving.
  ///
  /// In en, this message translates to:
  /// **'Removing…'**
  String get settingsContactRemoving;

  /// No description provided for @settingsRemoveContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this contact?'**
  String get settingsRemoveContactTitle;

  /// No description provided for @settingsRemoveContactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your other contacts will receive a notice.'**
  String get settingsRemoveContactSubtitle;

  /// No description provided for @settingsRemoveContact.
  ///
  /// In en, this message translates to:
  /// **'Remove contact'**
  String get settingsRemoveContact;

  /// No description provided for @settingsKeepContact.
  ///
  /// In en, this message translates to:
  /// **'Keep contact'**
  String get settingsKeepContact;

  /// No description provided for @settingsLastVerifiedContact.
  ///
  /// In en, this message translates to:
  /// **'Keep at least one verified contact. Your last verified contact cannot be removed.'**
  String get settingsLastVerifiedContact;

  /// No description provided for @settingsChoiceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Your choice could not be saved. Please try again.'**
  String get settingsChoiceSaveFailed;

  /// No description provided for @settingsBreakStarted.
  ///
  /// In en, this message translates to:
  /// **'Break started.'**
  String get settingsBreakStarted;

  /// No description provided for @settingsBreakEnded.
  ///
  /// In en, this message translates to:
  /// **'Break ended.'**
  String get settingsBreakEnded;

  /// No description provided for @settingsNotificationsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your notification choices could not be loaded.'**
  String get settingsNotificationsLoadFailed;

  /// Action that opens the notification pause duration picker.
  ///
  /// In en, this message translates to:
  /// **'Pause reminders and updates'**
  String get settingsPauseUpdates;

  /// Action that ends an active notification pause.
  ///
  /// In en, this message translates to:
  /// **'Resume reminders and updates'**
  String get settingsResumeUpdates;

  /// Supporting text under the notification pause action.
  ///
  /// In en, this message translates to:
  /// **'Choose how long to pause.'**
  String get settingsPauseDurationHint;

  /// No description provided for @settingsStartBreak.
  ///
  /// In en, this message translates to:
  /// **'Start a break'**
  String get settingsStartBreak;

  /// No description provided for @settingsChoicesSaved.
  ///
  /// In en, this message translates to:
  /// **'Choices saved.'**
  String get settingsChoicesSaved;

  /// No description provided for @settingsChooseBreakDuration.
  ///
  /// In en, this message translates to:
  /// **'Pause reminders and updates for up to one year. Security notices still arrive.'**
  String get settingsChooseBreakDuration;

  /// No description provided for @settingsBreakAmount.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get settingsBreakAmount;

  /// No description provided for @settingsBreakAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of 1 or more.'**
  String get settingsBreakAmountInvalid;

  /// No description provided for @settingsBreakUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get settingsBreakUnit;

  /// No description provided for @settingsBreakDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get settingsBreakDays;

  /// No description provided for @settingsBreakWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get settingsBreakWeeks;

  /// No description provided for @settingsBreakMonths.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get settingsBreakMonths;

  /// No description provided for @settingsConfirmBreak.
  ///
  /// In en, this message translates to:
  /// **'Start break'**
  String get settingsConfirmBreak;

  /// No description provided for @settingsBreakStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting break…'**
  String get settingsBreakStarting;

  /// No description provided for @settingsPersonalInformationLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your details could not be loaded.'**
  String get settingsPersonalInformationLoadFailed;

  /// No description provided for @settingsPersonalInformationCorrections.
  ///
  /// In en, this message translates to:
  /// **'To correct these recorded details, ask blood-bank staff or the DPO. See \"Your rights and choices\" in the Terms and Data Privacy Notice.'**
  String get settingsPersonalInformationCorrections;

  /// No description provided for @settingsFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get settingsFullName;

  /// No description provided for @settingsBirthdate.
  ///
  /// In en, this message translates to:
  /// **'Birthdate'**
  String get settingsBirthdate;

  /// No description provided for @settingsSex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get settingsSex;

  /// No description provided for @settingsAddress.
  ///
  /// In en, this message translates to:
  /// **'Recorded address'**
  String get settingsAddress;

  /// No description provided for @settingsNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get settingsNotRecorded;

  /// No description provided for @settingsMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get settingsMale;

  /// No description provided for @settingsFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get settingsFemale;

  /// No description provided for @settingsLocationLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your location sharing could not be loaded.'**
  String get settingsLocationLoadFailed;

  /// No description provided for @settingsLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'Help blood banks find nearby donors.'**
  String get settingsLocationDescription;

  /// No description provided for @settingsPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get settingsPrivacyNotice;

  /// No description provided for @settingsLocationDetail.
  ///
  /// In en, this message translates to:
  /// **'Only the nearest barangay is saved. Your exact position is never stored.'**
  String get settingsLocationDetail;

  /// No description provided for @settingsLocationPermissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Allow location in your phone settings to keep sharing.'**
  String get settingsLocationPermissionNeeded;

  /// No description provided for @settingsOpenPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenPhoneSettings;

  /// No description provided for @settingsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get settingsContinue;

  /// No description provided for @settingsLocationBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep sharing while the app is closed?'**
  String get settingsLocationBackgroundTitle;

  /// No description provided for @settingsLocationBackgroundDescription.
  ///
  /// In en, this message translates to:
  /// **'To keep your location current, the app needs location access all the time. On the next screen, choose Allow all the time.'**
  String get settingsLocationBackgroundDescription;

  /// No description provided for @settingsLocationEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on location sharing?'**
  String get settingsLocationEnableTitle;

  /// No description provided for @settingsLocationEnableDescription.
  ///
  /// In en, this message translates to:
  /// **'Blood-bank staff can use your approximate barangay to find nearby donors to contact. Your phone will ask for location access, including while the app is closed. Only the nearest barangay is saved, never your exact position. While sharing is on, it is refreshed automatically, about once an hour. You can turn it off at any time, which permanently deletes it.'**
  String get settingsLocationEnableDescription;

  /// No description provided for @settingsLocationEnable.
  ///
  /// In en, this message translates to:
  /// **'Agree and share location'**
  String get settingsLocationEnable;

  /// No description provided for @settingsLocationDisableTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw live location tracking consent?'**
  String get settingsLocationDisableTitle;

  /// No description provided for @settingsLocationDisableDescription.
  ///
  /// In en, this message translates to:
  /// **'Your live location consent and stored live location will be permanently deleted. Your recorded home barangay and donation records will not change.'**
  String get settingsLocationDisableDescription;

  /// No description provided for @settingsLocationDisable.
  ///
  /// In en, this message translates to:
  /// **'Withdraw consent'**
  String get settingsLocationDisable;

  /// No description provided for @settingsTermsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The Terms could not be loaded.'**
  String get settingsTermsLoadFailed;

  /// Date an authorized device last accessed the donor account.
  ///
  /// In en, this message translates to:
  /// **'Last used {date}'**
  String settingsDeviceLastUsed(DateTime date);

  /// Message about the selected donor contact or trusted device.
  ///
  /// In en, this message translates to:
  /// **'Access revoked for {device}.'**
  String settingsDeviceRevoked(String device);

  /// Message about the selected donor contact or trusted device.
  ///
  /// In en, this message translates to:
  /// **'Revoke access for {device}'**
  String settingsRevokeDevice(String device);

  /// Message about the selected donor contact or trusted device.
  ///
  /// In en, this message translates to:
  /// **'Delivery is on for {contact}.'**
  String settingsDeliveryOn(String contact);

  /// Message about the selected donor contact or trusted device.
  ///
  /// In en, this message translates to:
  /// **'Delivery is off for {contact}. In-app notifications stay on, and security notices still arrive.'**
  String settingsDeliveryOff(String contact);

  /// Message about the selected donor contact or trusted device.
  ///
  /// In en, this message translates to:
  /// **'You’ll remove {contact} from your account.'**
  String settingsRemoveContactDescription(String contact);

  /// End date of the current notification break.
  ///
  /// In en, this message translates to:
  /// **'Paused until {date}'**
  String settingsBreakUntil(DateTime date);

  /// Message about the selected donor contact or trusted device.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String settingsBirthdateValue(DateTime date);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
