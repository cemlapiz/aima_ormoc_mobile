//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/donor_eligibility_resource_suggestions.dart';
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/donor_eligibility_resource_visit.dart';
import 'package:aima_api_client/src/model/donor_eligibility_resource_help_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_eligibility_resource.g.dart';

/// DonorEligibilityResource
///
/// Properties:
/// * [status] - `first_donation`, `waiting` (until `eligible_date`), `eligible`, `deferred`, or `age_limit` (past the oldest age to donate, R4.1), as the donor panel names it.
/// * [summary] - The web Eligibility page's own sentence for the state, for example `Ready for screening`.
/// * [eligibleDate] - The first day the donor may give again; null when no date applies.
/// * [deferral] - Display text for the kind of deferral, `None` when there is none.
/// * [deferralStatus] - `TEMPORARY`, `INDEFINITE` or `PERMANENT`; null when there is no deferral.
/// * [deferredUntil] - When a temporary deferral ends.
/// * [deferralEnded] - True once a temporary deferral's date has come.
/// * [deferralFacility] - The blood bank that recorded the deferral, so the donor knows whom to ask.
/// * [daysSinceDonation] - Whole days since the last completed donation.
/// * [visit] 
/// * [suggestions] 
/// * [showDonationLocations] - Whether the Eligibility page offers the donation locations: the donor is not eligible yet and has no visit underway.
/// * [help] - The \"About eligibility\" help, general information; staff screening decides.
@BuiltValue()
abstract class DonorEligibilityResource implements Built<DonorEligibilityResource, DonorEligibilityResourceBuilder> {
  /// `first_donation`, `waiting` (until `eligible_date`), `eligible`, `deferred`, or `age_limit` (past the oldest age to donate, R4.1), as the donor panel names it.
  @BuiltValueField(wireName: r'status')
  String get status;

  /// The web Eligibility page's own sentence for the state, for example `Ready for screening`.
  @BuiltValueField(wireName: r'summary')
  String get summary;

  /// The first day the donor may give again; null when no date applies.
  @BuiltValueField(wireName: r'eligible_date')
  String? get eligibleDate;

  /// Display text for the kind of deferral, `None` when there is none.
  @BuiltValueField(wireName: r'deferral')
  String get deferral;

  /// `TEMPORARY`, `INDEFINITE` or `PERMANENT`; null when there is no deferral.
  @BuiltValueField(wireName: r'deferral_status')
  String? get deferralStatus;

  /// When a temporary deferral ends.
  @BuiltValueField(wireName: r'deferred_until')
  String? get deferredUntil;

  /// True once a temporary deferral's date has come.
  @BuiltValueField(wireName: r'deferral_ended')
  bool get deferralEnded;

  /// The blood bank that recorded the deferral, so the donor knows whom to ask.
  @BuiltValueField(wireName: r'deferral_facility')
  String? get deferralFacility;

  /// Whole days since the last completed donation.
  @BuiltValueField(wireName: r'days_since_donation')
  int? get daysSinceDonation;

  @BuiltValueField(wireName: r'visit')
  DonorEligibilityResourceVisit? get visit;

  @BuiltValueField(wireName: r'suggestions')
  DonorEligibilityResourceSuggestions? get suggestions;

  /// Whether the Eligibility page offers the donation locations: the donor is not eligible yet and has no visit underway.
  @BuiltValueField(wireName: r'show_donation_locations')
  bool get showDonationLocations;

  /// The \"About eligibility\" help, general information; staff screening decides.
  @BuiltValueField(wireName: r'help')
  BuiltList<DonorEligibilityResourceHelpInner> get help;

  DonorEligibilityResource._();

  factory DonorEligibilityResource([void updates(DonorEligibilityResourceBuilder b)]) = _$DonorEligibilityResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorEligibilityResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorEligibilityResource> get serializer => _$DonorEligibilityResourceSerializer();
}

class _$DonorEligibilityResourceSerializer implements PrimitiveSerializer<DonorEligibilityResource> {
  @override
  final Iterable<Type> types = const [DonorEligibilityResource, _$DonorEligibilityResource];

  @override
  final String wireName = r'DonorEligibilityResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorEligibilityResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
    yield r'summary';
    yield serializers.serialize(
      object.summary,
      specifiedType: const FullType(String),
    );
    yield r'eligible_date';
    yield object.eligibleDate == null ? null : serializers.serialize(
      object.eligibleDate,
      specifiedType: const FullType.nullable(String),
    );
    yield r'deferral';
    yield serializers.serialize(
      object.deferral,
      specifiedType: const FullType(String),
    );
    yield r'deferral_status';
    yield object.deferralStatus == null ? null : serializers.serialize(
      object.deferralStatus,
      specifiedType: const FullType.nullable(String),
    );
    yield r'deferred_until';
    yield object.deferredUntil == null ? null : serializers.serialize(
      object.deferredUntil,
      specifiedType: const FullType.nullable(String),
    );
    yield r'deferral_ended';
    yield serializers.serialize(
      object.deferralEnded,
      specifiedType: const FullType(bool),
    );
    yield r'deferral_facility';
    yield object.deferralFacility == null ? null : serializers.serialize(
      object.deferralFacility,
      specifiedType: const FullType.nullable(String),
    );
    yield r'days_since_donation';
    yield object.daysSinceDonation == null ? null : serializers.serialize(
      object.daysSinceDonation,
      specifiedType: const FullType.nullable(int),
    );
    yield r'visit';
    yield object.visit == null ? null : serializers.serialize(
      object.visit,
      specifiedType: const FullType.nullable(DonorEligibilityResourceVisit),
    );
    yield r'suggestions';
    yield object.suggestions == null ? null : serializers.serialize(
      object.suggestions,
      specifiedType: const FullType.nullable(DonorEligibilityResourceSuggestions),
    );
    yield r'show_donation_locations';
    yield serializers.serialize(
      object.showDonationLocations,
      specifiedType: const FullType(bool),
    );
    yield r'help';
    yield serializers.serialize(
      object.help,
      specifiedType: const FullType(BuiltList, [FullType(DonorEligibilityResourceHelpInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorEligibilityResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorEligibilityResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
          break;
        case r'summary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.summary = valueDes;
          break;
        case r'eligible_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.eligibleDate = valueDes;
          break;
        case r'deferral':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deferral = valueDes;
          break;
        case r'deferral_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deferralStatus = valueDes;
          break;
        case r'deferred_until':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deferredUntil = valueDes;
          break;
        case r'deferral_ended':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deferralEnded = valueDes;
          break;
        case r'deferral_facility':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deferralFacility = valueDes;
          break;
        case r'days_since_donation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.daysSinceDonation = valueDes;
          break;
        case r'visit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DonorEligibilityResourceVisit),
          ) as DonorEligibilityResourceVisit?;
          if (valueDes == null) continue;
          result.visit.replace(valueDes);
          break;
        case r'suggestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DonorEligibilityResourceSuggestions),
          ) as DonorEligibilityResourceSuggestions?;
          if (valueDes == null) continue;
          result.suggestions.replace(valueDes);
          break;
        case r'show_donation_locations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.showDonationLocations = valueDes;
          break;
        case r'help':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DonorEligibilityResourceHelpInner)]),
          ) as BuiltList<DonorEligibilityResourceHelpInner>;
          result.help.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorEligibilityResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorEligibilityResourceBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


