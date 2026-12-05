//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:aima_api_client/src/date_serializer.dart';
import 'package:aima_api_client/src/model/date.dart';

import 'package:aima_api_client/src/model/add_contact_request.dart';
import 'package:aima_api_client/src/model/auth_login200_response.dart';
import 'package:aima_api_client/src/model/auth_login401_response.dart';
import 'package:aima_api_client/src/model/auth_login403_response.dart';
import 'package:aima_api_client/src/model/auth_logout200_response.dart';
import 'package:aima_api_client/src/model/auth_me200_response.dart';
import 'package:aima_api_client/src/model/auth_session_resource.dart';
import 'package:aima_api_client/src/model/auth_verify403_response.dart';
import 'package:aima_api_client/src/model/blood_drive_index200_response.dart';
import 'package:aima_api_client/src/model/blood_drive_show200_response.dart';
import 'package:aima_api_client/src/model/blood_request_resource.dart';
import 'package:aima_api_client/src/model/blood_request_show200_response.dart';
import 'package:aima_api_client/src/model/change_password_request.dart';
import 'package:aima_api_client/src/model/conflict_resource.dart';
import 'package:aima_api_client/src/model/contact_code_sent_resource.dart';
import 'package:aima_api_client/src/model/contact_index200_response.dart';
import 'package:aima_api_client/src/model/contact_resource.dart';
import 'package:aima_api_client/src/model/contact_send_code200_response.dart';
import 'package:aima_api_client/src/model/contact_store201_response.dart';
import 'package:aima_api_client/src/model/current_visit_resource.dart';
import 'package:aima_api_client/src/model/current_visit_resource_stages_inner.dart';
import 'package:aima_api_client/src/model/deactivate_donor_request.dart';
import 'package:aima_api_client/src/model/donation_visit_resource.dart';
import 'package:aima_api_client/src/model/donor_eligibility_resource.dart';
import 'package:aima_api_client/src/model/donor_eligibility_resource_help_inner.dart';
import 'package:aima_api_client/src/model/donor_eligibility_resource_suggestions.dart';
import 'package:aima_api_client/src/model/donor_eligibility_resource_visit.dart';
import 'package:aima_api_client/src/model/donor_profile_devices200_response.dart';
import 'package:aima_api_client/src/model/donor_profile_history200_response.dart';
import 'package:aima_api_client/src/model/donor_profile_history200_response_links.dart';
import 'package:aima_api_client/src/model/donor_profile_history200_response_meta.dart';
import 'package:aima_api_client/src/model/donor_profile_history200_response_meta_links_inner.dart';
import 'package:aima_api_client/src/model/donor_profile_revoke_device200_response.dart';
import 'package:aima_api_client/src/model/donor_profile_toggle_live_location_request.dart';
import 'package:aima_api_client/src/model/donor_request_index200_response.dart';
import 'package:aima_api_client/src/model/donor_request_resource.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner_contacts_inner.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner_donation_days_and_hrs_inner.dart';
import 'package:aima_api_client/src/model/donor_request_resource_guidance.dart';
import 'package:aima_api_client/src/model/donor_request_show200_response.dart';
import 'package:aima_api_client/src/model/donor_request_summary_resource.dart';
import 'package:aima_api_client/src/model/donor_user_resource.dart';
import 'package:aima_api_client/src/model/drive_resource.dart';
import 'package:aima_api_client/src/model/facility_index200_response.dart';
import 'package:aima_api_client/src/model/facility_resource.dart';
import 'package:aima_api_client/src/model/facility_resource_scarcity_groups_inner.dart';
import 'package:aima_api_client/src/model/facility_resource_scarcity_groups_inner_components_inner.dart';
import 'package:aima_api_client/src/model/facility_resource_scarcity_inner.dart';
import 'package:aima_api_client/src/model/help_resource.dart';
import 'package:aima_api_client/src/model/help_resource_faqs_inner.dart';
import 'package:aima_api_client/src/model/help_resource_requirements_inner.dart';
import 'package:aima_api_client/src/model/help_resource_steps_inner.dart';
import 'package:aima_api_client/src/model/history_years_resource.dart';
import 'package:aima_api_client/src/model/inline_object.dart';
import 'package:aima_api_client/src/model/inline_object1.dart';
import 'package:aima_api_client/src/model/live_location_consent_resource.dart';
import 'package:aima_api_client/src/model/location_sharing_resource.dart';
import 'package:aima_api_client/src/model/location_sharing_show200_response.dart';
import 'package:aima_api_client/src/model/login_challenge_resource.dart';
import 'package:aima_api_client/src/model/login_request.dart';
import 'package:aima_api_client/src/model/message_resource.dart';
import 'package:aima_api_client/src/model/notification_choices_resource.dart';
import 'package:aima_api_client/src/model/notification_choices_resource_groups_inner.dart';
import 'package:aima_api_client/src/model/notification_index200_response.dart';
import 'package:aima_api_client/src/model/notification_index200_response_data_inner.dart';
import 'package:aima_api_client/src/model/notification_mark_all_as_read200_response.dart';
import 'package:aima_api_client/src/model/notification_mark_as_read200_response.dart';
import 'package:aima_api_client/src/model/password_reset_code_request.dart';
import 'package:aima_api_client/src/model/password_reset_complete_request.dart';
import 'package:aima_api_client/src/model/password_reset_proof_resource.dart';
import 'package:aima_api_client/src/model/password_reset_request.dart';
import 'package:aima_api_client/src/model/password_reset_requested_resource.dart';
import 'package:aima_api_client/src/model/personal_information_resource.dart';
import 'package:aima_api_client/src/model/push_token_destroy200_response.dart';
import 'package:aima_api_client/src/model/push_token_store200_response.dart';
import 'package:aima_api_client/src/model/register_push_token_request.dart';
import 'package:aima_api_client/src/model/report_location_request.dart';
import 'package:aima_api_client/src/model/send_contact_code_request.dart';
import 'package:aima_api_client/src/model/set_drive_willingness_request.dart';
import 'package:aima_api_client/src/model/start_notification_break_request.dart';
import 'package:aima_api_client/src/model/stop_using_data_request.dart';
import 'package:aima_api_client/src/model/terms_block_resource.dart';
import 'package:aima_api_client/src/model/terms_cell_resource.dart';
import 'package:aima_api_client/src/model/terms_document_resource.dart';
import 'package:aima_api_client/src/model/terms_row_resource.dart';
import 'package:aima_api_client/src/model/terms_span_resource.dart';
import 'package:aima_api_client/src/model/trusted_device_resource.dart';
import 'package:aima_api_client/src/model/update_contact_request.dart';
import 'package:aima_api_client/src/model/update_notification_choices_request.dart';
import 'package:aima_api_client/src/model/update_notification_choices_request_groups.dart';
import 'package:aima_api_client/src/model/verify_login_request.dart';

part 'serializers.g.dart';

@SerializersFor([
  AddContactRequest,
  AuthLogin200Response,
  AuthLogin401Response,
  AuthLogin403Response,
  AuthLogout200Response,
  AuthMe200Response,
  AuthSessionResource,
  AuthVerify403Response,
  BloodDriveIndex200Response,
  BloodDriveShow200Response,
  BloodRequestResource,
  BloodRequestShow200Response,
  ChangePasswordRequest,
  ConflictResource,
  ContactCodeSentResource,
  ContactIndex200Response,
  ContactResource,
  ContactSendCode200Response,
  ContactStore201Response,
  CurrentVisitResource,
  CurrentVisitResourceStagesInner,
  DeactivateDonorRequest,
  DonationVisitResource,
  DonorEligibilityResource,
  DonorEligibilityResourceHelpInner,
  DonorEligibilityResourceSuggestions,
  DonorEligibilityResourceVisit,
  DonorProfileDevices200Response,
  DonorProfileHistory200Response,
  DonorProfileHistory200ResponseLinks,
  DonorProfileHistory200ResponseMeta,
  DonorProfileHistory200ResponseMetaLinksInner,
  DonorProfileRevokeDevice200Response,
  DonorProfileToggleLiveLocationRequest,
  DonorRequestIndex200Response,
  DonorRequestResource,
  DonorRequestResourceDonationLocationsInner,
  DonorRequestResourceDonationLocationsInnerContactsInner,
  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner,
  DonorRequestResourceGuidance,
  DonorRequestShow200Response,
  DonorRequestSummaryResource,
  DonorUserResource,
  DriveResource,
  FacilityIndex200Response,
  FacilityResource,
  FacilityResourceScarcityGroupsInner,
  FacilityResourceScarcityGroupsInnerComponentsInner,
  FacilityResourceScarcityInner,
  HelpResource,
  HelpResourceFaqsInner,
  HelpResourceRequirementsInner,
  HelpResourceStepsInner,
  HistoryYearsResource,
  InlineObject,
  InlineObject1,
  LiveLocationConsentResource,
  LocationSharingResource,
  LocationSharingShow200Response,
  LoginChallengeResource,
  LoginRequest,
  MessageResource,
  NotificationChoicesResource,
  NotificationChoicesResourceGroupsInner,
  NotificationIndex200Response,
  NotificationIndex200ResponseDataInner,
  NotificationMarkAllAsRead200Response,
  NotificationMarkAsRead200Response,
  PasswordResetCodeRequest,
  PasswordResetCompleteRequest,
  PasswordResetProofResource,
  PasswordResetRequest,
  PasswordResetRequestedResource,
  PersonalInformationResource,
  PushTokenDestroy200Response,
  PushTokenStore200Response,
  RegisterPushTokenRequest,
  ReportLocationRequest,
  SendContactCodeRequest,
  SetDriveWillingnessRequest,
  StartNotificationBreakRequest,
  StopUsingDataRequest,
  TermsBlockResource,
  TermsCellResource,
  TermsDocumentResource,
  TermsRowResource,
  TermsSpanResource,
  TrustedDeviceResource,
  UpdateContactRequest,
  UpdateNotificationChoicesRequest,
  UpdateNotificationChoicesRequestGroups,
  VerifyLoginRequest,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(NotificationIndex200ResponseDataInner)]),
        () => ListBuilder<NotificationIndex200ResponseDataInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CurrentVisitResourceStagesInner)]),
        () => ListBuilder<CurrentVisitResourceStagesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HelpResourceFaqsInner)]),
        () => ListBuilder<HelpResourceFaqsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(NotificationChoicesResourceGroupsInner)]),
        () => ListBuilder<NotificationChoicesResourceGroupsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonationVisitResource)]),
        () => ListBuilder<DonationVisitResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TrustedDeviceResource)]),
        () => ListBuilder<TrustedDeviceResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonorProfileHistory200ResponseMetaLinksInner)]),
        () => ListBuilder<DonorProfileHistory200ResponseMetaLinksInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TermsRowResource)]),
        () => ListBuilder<TermsRowResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerContactsInner)]),
        () => ListBuilder<DonorRequestResourceDonationLocationsInnerContactsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInner)]),
        () => ListBuilder<DonorRequestResourceDonationLocationsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FacilityResourceScarcityGroupsInnerComponentsInner)]),
        () => ListBuilder<FacilityResourceScarcityGroupsInnerComponentsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonorRequestSummaryResource)]),
        () => ListBuilder<DonorRequestSummaryResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FacilityResourceScarcityInner)]),
        () => ListBuilder<FacilityResourceScarcityInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HelpResourceStepsInner)]),
        () => ListBuilder<HelpResourceStepsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FacilityResource)]),
        () => ListBuilder<FacilityResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FacilityResourceScarcityGroupsInner)]),
        () => ListBuilder<FacilityResourceScarcityGroupsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TermsBlockResource)]),
        () => ListBuilder<TermsBlockResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DriveResource)]),
        () => ListBuilder<DriveResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonorEligibilityResourceHelpInner)]),
        () => ListBuilder<DonorEligibilityResourceHelpInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(BuiltList, [FullType(String)])]),
        () => MapBuilder<String, BuiltList<String>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner)]),
        () => ListBuilder<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TermsCellResource)]),
        () => ListBuilder<TermsCellResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContactResource)]),
        () => ListBuilder<ContactResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(int)]),
        () => ListBuilder<int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TermsSpanResource)]),
        () => ListBuilder<TermsSpanResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HelpResourceRequirementsInner)]),
        () => ListBuilder<HelpResourceRequirementsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
