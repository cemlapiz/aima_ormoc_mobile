// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(AddContactRequest.serializer)
          ..add(AuthLogin200Response.serializer)
          ..add(AuthLogin401Response.serializer)
          ..add(AuthLogin401ResponseMessageEnum.serializer)
          ..add(AuthLogin403Response.serializer)
          ..add(AuthLogin403ResponseMessageEnum.serializer)
          ..add(AuthLogout200Response.serializer)
          ..add(AuthLogout200ResponseMessageEnum.serializer)
          ..add(AuthMe200Response.serializer)
          ..add(AuthSessionResource.serializer)
          ..add(AuthSessionResourceTokenTypeEnum.serializer)
          ..add(AuthVerify403Response.serializer)
          ..add(AuthVerify403ResponseMessageEnum.serializer)
          ..add(BloodDriveIndex200Response.serializer)
          ..add(BloodDriveShow200Response.serializer)
          ..add(BloodRequestResource.serializer)
          ..add(BloodRequestShow200Response.serializer)
          ..add(ChangePasswordRequest.serializer)
          ..add(ConflictResource.serializer)
          ..add(ContactCodeSentResource.serializer)
          ..add(ContactIndex200Response.serializer)
          ..add(ContactResource.serializer)
          ..add(ContactSendCode200Response.serializer)
          ..add(ContactStore201Response.serializer)
          ..add(CurrentVisitResource.serializer)
          ..add(CurrentVisitResourceStagesInner.serializer)
          ..add(DeactivateDonorRequest.serializer)
          ..add(DonationVisitResource.serializer)
          ..add(DonorEligibilityResource.serializer)
          ..add(DonorEligibilityResourceHelpInner.serializer)
          ..add(DonorEligibilityResourceSuggestions.serializer)
          ..add(DonorEligibilityResourceVisit.serializer)
          ..add(DonorProfileDevices200Response.serializer)
          ..add(DonorProfileHistory200Response.serializer)
          ..add(DonorProfileHistory200ResponseLinks.serializer)
          ..add(DonorProfileHistory200ResponseMeta.serializer)
          ..add(DonorProfileHistory200ResponseMetaLinksInner.serializer)
          ..add(DonorProfileRevokeDevice200Response.serializer)
          ..add(DonorProfileRevokeDevice200ResponseMessageEnum.serializer)
          ..add(DonorProfileToggleLiveLocationRequest.serializer)
          ..add(DonorRequestIndex200Response.serializer)
          ..add(DonorRequestResource.serializer)
          ..add(DonorRequestResourceDonationLocationsInner.serializer)
          ..add(
            DonorRequestResourceDonationLocationsInnerContactsInner.serializer,
          )
          ..add(
            DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
                .serializer,
          )
          ..add(DonorRequestResourceGuidance.serializer)
          ..add(DonorRequestShow200Response.serializer)
          ..add(DonorRequestSummaryResource.serializer)
          ..add(DonorUserResource.serializer)
          ..add(DriveResource.serializer)
          ..add(FacilityIndex200Response.serializer)
          ..add(FacilityResource.serializer)
          ..add(FacilityResourceScarcityGroupsInner.serializer)
          ..add(FacilityResourceScarcityGroupsInnerComponentsInner.serializer)
          ..add(FacilityResourceScarcityInner.serializer)
          ..add(HelpResource.serializer)
          ..add(HelpResourceFaqsInner.serializer)
          ..add(HelpResourceRequirementsInner.serializer)
          ..add(HelpResourceStepsInner.serializer)
          ..add(HistoryYearsResource.serializer)
          ..add(InlineObject.serializer)
          ..add(InlineObject1.serializer)
          ..add(LiveLocationConsentResource.serializer)
          ..add(LocationSharingResource.serializer)
          ..add(LocationSharingShow200Response.serializer)
          ..add(LoginChallengeResource.serializer)
          ..add(LoginRequest.serializer)
          ..add(MessageResource.serializer)
          ..add(NotificationChoicesResource.serializer)
          ..add(NotificationChoicesResourceGroupsInner.serializer)
          ..add(NotificationIndex200Response.serializer)
          ..add(NotificationIndex200ResponseDataInner.serializer)
          ..add(NotificationIndex200ResponseDataInnerCategoryEnum.serializer)
          ..add(NotificationMarkAllAsRead200Response.serializer)
          ..add(NotificationMarkAllAsRead200ResponseMessageEnum.serializer)
          ..add(NotificationMarkAsRead200Response.serializer)
          ..add(PasswordResetCodeRequest.serializer)
          ..add(PasswordResetCompleteRequest.serializer)
          ..add(PasswordResetProofResource.serializer)
          ..add(PasswordResetRequest.serializer)
          ..add(PasswordResetRequestedResource.serializer)
          ..add(PersonalInformationResource.serializer)
          ..add(PushTokenDestroy200Response.serializer)
          ..add(PushTokenDestroy200ResponseMessageEnum.serializer)
          ..add(PushTokenStore200Response.serializer)
          ..add(PushTokenStore200ResponseMessageEnum.serializer)
          ..add(RegisterPushTokenRequest.serializer)
          ..add(ReportLocationRequest.serializer)
          ..add(SendContactCodeRequest.serializer)
          ..add(SetDriveWillingnessRequest.serializer)
          ..add(StartNotificationBreakRequest.serializer)
          ..add(StartNotificationBreakRequestUnitEnum.serializer)
          ..add(StopUsingDataRequest.serializer)
          ..add(TermsBlockResource.serializer)
          ..add(TermsCellResource.serializer)
          ..add(TermsDocumentResource.serializer)
          ..add(TermsRowResource.serializer)
          ..add(TermsSpanResource.serializer)
          ..add(TrustedDeviceResource.serializer)
          ..add(UpdateContactRequest.serializer)
          ..add(UpdateNotificationChoicesRequest.serializer)
          ..add(UpdateNotificationChoicesRequestGroups.serializer)
          ..add(VerifyLoginRequest.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ContactResource)]),
            () => ListBuilder<ContactResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(CurrentVisitResourceStagesInner),
            ]),
            () => ListBuilder<CurrentVisitResourceStagesInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(CurrentVisitResourceStagesInner),
            ]),
            () => ListBuilder<CurrentVisitResourceStagesInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DonationVisitResource),
            ]),
            () => ListBuilder<DonationVisitResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DonorEligibilityResourceHelpInner),
            ]),
            () => ListBuilder<DonorEligibilityResourceHelpInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DonorProfileHistory200ResponseMetaLinksInner),
            ]),
            () => ListBuilder<DonorProfileHistory200ResponseMetaLinksInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DonorRequestResourceDonationLocationsInner),
            ]),
            () => ListBuilder<DonorRequestResourceDonationLocationsInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(
                DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner,
              ),
            ]),
            () =>
                ListBuilder<
                  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
                >(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(
                DonorRequestResourceDonationLocationsInnerContactsInner,
              ),
            ]),
            () =>
                ListBuilder<
                  DonorRequestResourceDonationLocationsInnerContactsInner
                >(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(
                DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner,
              ),
            ]),
            () =>
                ListBuilder<
                  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
                >(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(
                DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner,
              ),
            ]),
            () =>
                ListBuilder<
                  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
                >(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(
                DonorRequestResourceDonationLocationsInnerContactsInner,
              ),
            ]),
            () =>
                ListBuilder<
                  DonorRequestResourceDonationLocationsInnerContactsInner
                >(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(FacilityResourceScarcityInner),
            ]),
            () => ListBuilder<FacilityResourceScarcityInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(FacilityResourceScarcityGroupsInner),
            ]),
            () => ListBuilder<FacilityResourceScarcityGroupsInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DonorRequestSummaryResource),
            ]),
            () => ListBuilder<DonorRequestSummaryResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(DriveResource)]),
            () => ListBuilder<DriveResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(FacilityResource)]),
            () => ListBuilder<FacilityResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(
                FacilityResourceScarcityGroupsInnerComponentsInner,
              ),
            ]),
            () =>
                ListBuilder<
                  FacilityResourceScarcityGroupsInnerComponentsInner
                >(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(NotificationChoicesResourceGroupsInner),
            ]),
            () => ListBuilder<NotificationChoicesResourceGroupsInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(NotificationIndex200ResponseDataInner),
            ]),
            () => ListBuilder<NotificationIndex200ResponseDataInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(HelpResourceFaqsInner),
            ]),
            () => ListBuilder<HelpResourceFaqsInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(HelpResourceRequirementsInner),
            ]),
            () => ListBuilder<HelpResourceRequirementsInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(HelpResourceStepsInner),
            ]),
            () => ListBuilder<HelpResourceStepsInner>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(TermsBlockResource),
            ]),
            () => ListBuilder<TermsBlockResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(TermsCellResource),
            ]),
            () => ListBuilder<TermsCellResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(TermsSpanResource),
            ]),
            () => ListBuilder<TermsSpanResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(TermsSpanResource),
            ]),
            () => ListBuilder<TermsSpanResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(TermsRowResource)]),
            () => ListBuilder<TermsRowResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(TrustedDeviceResource),
            ]),
            () => ListBuilder<TrustedDeviceResource>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(int)]),
            () => ListBuilder<int>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(BuiltList, const [const FullType(String)]),
            ]),
            () => MapBuilder<String, BuiltList<String>>(),
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
