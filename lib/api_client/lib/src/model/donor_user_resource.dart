//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_user_resource.g.dart';

/// DonorUserResource
///
/// Properties:
/// * [id] 
/// * [email] 
/// * [firstName] 
/// * [lastName] 
/// * [displayName] 
/// * [donorId] 
/// * [bloodType] - Null until a blood type has been recorded for the donor.
/// * [totalDonations] 
/// * [firstDonationOn] - The day of the first donation recorded here, as the donor panel's donation record shows it; null before any.
/// * [lastDonationOn] - The day of the last donation recorded here; null before any.
/// * [nextDonation] - What comes next, in the donor panel's Overview wording, for example `Ready for screening`. Staff screening decides whether a donation goes ahead.
/// * [eligibleDate] 
/// * [eligibilityStatus] - One of `first_donation`, `waiting` (until `eligible_date`), `eligible`, `deferred`, or `age_limit` (past the oldest age to donate, R4.1), as the donor panel's home names it.
/// * [liveLocationConsented] 
/// * [activeStatus] 
/// * [donorAccessVersion] - Sent back when leaving donor access, so a change made elsewhere in the meantime is a conflict (OCC).
/// * [termsconditionsConsented] 
/// * [requirePwChange] 
@BuiltValue()
abstract class DonorUserResource implements Built<DonorUserResource, DonorUserResourceBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'email')
  String? get email;

  @BuiltValueField(wireName: r'first_name')
  String get firstName;

  @BuiltValueField(wireName: r'last_name')
  String get lastName;

  @BuiltValueField(wireName: r'display_name')
  String get displayName;

  @BuiltValueField(wireName: r'donor_id')
  String get donorId;

  /// Null until a blood type has been recorded for the donor.
  @BuiltValueField(wireName: r'blood_type')
  String? get bloodType;

  @BuiltValueField(wireName: r'total_donations')
  int get totalDonations;

  /// The day of the first donation recorded here, as the donor panel's donation record shows it; null before any.
  @BuiltValueField(wireName: r'first_donation_on')
  String? get firstDonationOn;

  /// The day of the last donation recorded here; null before any.
  @BuiltValueField(wireName: r'last_donation_on')
  String? get lastDonationOn;

  /// What comes next, in the donor panel's Overview wording, for example `Ready for screening`. Staff screening decides whether a donation goes ahead.
  @BuiltValueField(wireName: r'next_donation')
  String get nextDonation;

  @BuiltValueField(wireName: r'eligible_date')
  String? get eligibleDate;

  /// One of `first_donation`, `waiting` (until `eligible_date`), `eligible`, `deferred`, or `age_limit` (past the oldest age to donate, R4.1), as the donor panel's home names it.
  @BuiltValueField(wireName: r'eligibility_status')
  String get eligibilityStatus;

  @BuiltValueField(wireName: r'live_location_consented')
  bool get liveLocationConsented;

  @BuiltValueField(wireName: r'active_status')
  String get activeStatus;

  /// Sent back when leaving donor access, so a change made elsewhere in the meantime is a conflict (OCC).
  @BuiltValueField(wireName: r'donor_access_version')
  int get donorAccessVersion;

  @BuiltValueField(wireName: r'termsconditions_consented')
  bool get termsconditionsConsented;

  @BuiltValueField(wireName: r'require_pw_change')
  bool get requirePwChange;

  DonorUserResource._();

  factory DonorUserResource([void updates(DonorUserResourceBuilder b)]) = _$DonorUserResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorUserResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorUserResource> get serializer => _$DonorUserResourceSerializer();
}

class _$DonorUserResourceSerializer implements PrimitiveSerializer<DonorUserResource> {
  @override
  final Iterable<Type> types = const [DonorUserResource, _$DonorUserResource];

  @override
  final String wireName = r'DonorUserResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorUserResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'email';
    yield object.email == null ? null : serializers.serialize(
      object.email,
      specifiedType: const FullType.nullable(String),
    );
    yield r'first_name';
    yield serializers.serialize(
      object.firstName,
      specifiedType: const FullType(String),
    );
    yield r'last_name';
    yield serializers.serialize(
      object.lastName,
      specifiedType: const FullType(String),
    );
    yield r'display_name';
    yield serializers.serialize(
      object.displayName,
      specifiedType: const FullType(String),
    );
    yield r'donor_id';
    yield serializers.serialize(
      object.donorId,
      specifiedType: const FullType(String),
    );
    yield r'blood_type';
    yield object.bloodType == null ? null : serializers.serialize(
      object.bloodType,
      specifiedType: const FullType.nullable(String),
    );
    yield r'total_donations';
    yield serializers.serialize(
      object.totalDonations,
      specifiedType: const FullType(int),
    );
    yield r'first_donation_on';
    yield object.firstDonationOn == null ? null : serializers.serialize(
      object.firstDonationOn,
      specifiedType: const FullType.nullable(String),
    );
    yield r'last_donation_on';
    yield object.lastDonationOn == null ? null : serializers.serialize(
      object.lastDonationOn,
      specifiedType: const FullType.nullable(String),
    );
    yield r'next_donation';
    yield serializers.serialize(
      object.nextDonation,
      specifiedType: const FullType(String),
    );
    yield r'eligible_date';
    yield object.eligibleDate == null ? null : serializers.serialize(
      object.eligibleDate,
      specifiedType: const FullType.nullable(String),
    );
    yield r'eligibility_status';
    yield serializers.serialize(
      object.eligibilityStatus,
      specifiedType: const FullType(String),
    );
    yield r'live_location_consented';
    yield serializers.serialize(
      object.liveLocationConsented,
      specifiedType: const FullType(bool),
    );
    yield r'active_status';
    yield serializers.serialize(
      object.activeStatus,
      specifiedType: const FullType(String),
    );
    yield r'donor_access_version';
    yield serializers.serialize(
      object.donorAccessVersion,
      specifiedType: const FullType(int),
    );
    yield r'termsconditions_consented';
    yield serializers.serialize(
      object.termsconditionsConsented,
      specifiedType: const FullType(bool),
    );
    yield r'require_pw_change';
    yield serializers.serialize(
      object.requirePwChange,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorUserResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorUserResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.email = valueDes;
          break;
        case r'first_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.firstName = valueDes;
          break;
        case r'last_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.lastName = valueDes;
          break;
        case r'display_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.displayName = valueDes;
          break;
        case r'donor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.donorId = valueDes;
          break;
        case r'blood_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bloodType = valueDes;
          break;
        case r'total_donations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalDonations = valueDes;
          break;
        case r'first_donation_on':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.firstDonationOn = valueDes;
          break;
        case r'last_donation_on':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lastDonationOn = valueDes;
          break;
        case r'next_donation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.nextDonation = valueDes;
          break;
        case r'eligible_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.eligibleDate = valueDes;
          break;
        case r'eligibility_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.eligibilityStatus = valueDes;
          break;
        case r'live_location_consented':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.liveLocationConsented = valueDes;
          break;
        case r'active_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.activeStatus = valueDes;
          break;
        case r'donor_access_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.donorAccessVersion = valueDes;
          break;
        case r'termsconditions_consented':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.termsconditionsConsented = valueDes;
          break;
        case r'require_pw_change':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requirePwChange = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorUserResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorUserResourceBuilder();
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


