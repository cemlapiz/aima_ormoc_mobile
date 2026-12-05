//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'blood_request_resource.g.dart';

/// BloodRequestResource
///
/// Properties:
/// * [reference] 
/// * [status] - The request's status code, for example `PENDING`.
/// * [statusLabel] - The status in words, as the public page shows it.
/// * [facilityName] - The requesting facility.
/// * [facilityLogoUrl] - The requesting facility's logo URL, or null when it has none.
/// * [facilityInitials] - Up to two capitals from the facility's name, to draw when there is no logo or it will not load.
/// * [bloodGroup] - For example `O+`.
/// * [donationsNeeded] - Donations still needed.
/// * [donationsOngoing] - Donations in progress.
/// * [unitsReadyOnSite] - Units ready on site.
/// * [acceptsDonations] - False for a blood station, which does not collect donations.
/// * [isEmergency] 
/// * [publishedAt] - When the request was published.
@BuiltValue()
abstract class BloodRequestResource implements Built<BloodRequestResource, BloodRequestResourceBuilder> {
  @BuiltValueField(wireName: r'reference')
  String get reference;

  /// The request's status code, for example `PENDING`.
  @BuiltValueField(wireName: r'status')
  String get status;

  /// The status in words, as the public page shows it.
  @BuiltValueField(wireName: r'status_label')
  String get statusLabel;

  /// The requesting facility.
  @BuiltValueField(wireName: r'facility_name')
  String get facilityName;

  /// The requesting facility's logo URL, or null when it has none.
  @BuiltValueField(wireName: r'facility_logo_url')
  String? get facilityLogoUrl;

  /// Up to two capitals from the facility's name, to draw when there is no logo or it will not load.
  @BuiltValueField(wireName: r'facility_initials')
  String? get facilityInitials;

  /// For example `O+`.
  @BuiltValueField(wireName: r'blood_group')
  String get bloodGroup;

  /// Donations still needed.
  @BuiltValueField(wireName: r'donations_needed')
  int get donationsNeeded;

  /// Donations in progress.
  @BuiltValueField(wireName: r'donations_ongoing')
  int get donationsOngoing;

  /// Units ready on site.
  @BuiltValueField(wireName: r'units_ready_on_site')
  int get unitsReadyOnSite;

  /// False for a blood station, which does not collect donations.
  @BuiltValueField(wireName: r'accepts_donations')
  bool get acceptsDonations;

  @BuiltValueField(wireName: r'is_emergency')
  bool get isEmergency;

  /// When the request was published.
  @BuiltValueField(wireName: r'published_at')
  String? get publishedAt;

  BloodRequestResource._();

  factory BloodRequestResource([void updates(BloodRequestResourceBuilder b)]) = _$BloodRequestResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BloodRequestResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BloodRequestResource> get serializer => _$BloodRequestResourceSerializer();
}

class _$BloodRequestResourceSerializer implements PrimitiveSerializer<BloodRequestResource> {
  @override
  final Iterable<Type> types = const [BloodRequestResource, _$BloodRequestResource];

  @override
  final String wireName = r'BloodRequestResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BloodRequestResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'reference';
    yield serializers.serialize(
      object.reference,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
    yield r'status_label';
    yield serializers.serialize(
      object.statusLabel,
      specifiedType: const FullType(String),
    );
    yield r'facility_name';
    yield serializers.serialize(
      object.facilityName,
      specifiedType: const FullType(String),
    );
    yield r'facility_logo_url';
    yield object.facilityLogoUrl == null ? null : serializers.serialize(
      object.facilityLogoUrl,
      specifiedType: const FullType.nullable(String),
    );
    yield r'facility_initials';
    yield object.facilityInitials == null ? null : serializers.serialize(
      object.facilityInitials,
      specifiedType: const FullType.nullable(String),
    );
    yield r'blood_group';
    yield serializers.serialize(
      object.bloodGroup,
      specifiedType: const FullType(String),
    );
    yield r'donations_needed';
    yield serializers.serialize(
      object.donationsNeeded,
      specifiedType: const FullType(int),
    );
    yield r'donations_ongoing';
    yield serializers.serialize(
      object.donationsOngoing,
      specifiedType: const FullType(int),
    );
    yield r'units_ready_on_site';
    yield serializers.serialize(
      object.unitsReadyOnSite,
      specifiedType: const FullType(int),
    );
    yield r'accepts_donations';
    yield serializers.serialize(
      object.acceptsDonations,
      specifiedType: const FullType(bool),
    );
    yield r'is_emergency';
    yield serializers.serialize(
      object.isEmergency,
      specifiedType: const FullType(bool),
    );
    yield r'published_at';
    yield object.publishedAt == null ? null : serializers.serialize(
      object.publishedAt,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BloodRequestResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BloodRequestResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reference':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reference = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
          break;
        case r'status_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.statusLabel = valueDes;
          break;
        case r'facility_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.facilityName = valueDes;
          break;
        case r'facility_logo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.facilityLogoUrl = valueDes;
          break;
        case r'facility_initials':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.facilityInitials = valueDes;
          break;
        case r'blood_group':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bloodGroup = valueDes;
          break;
        case r'donations_needed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.donationsNeeded = valueDes;
          break;
        case r'donations_ongoing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.donationsOngoing = valueDes;
          break;
        case r'units_ready_on_site':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.unitsReadyOnSite = valueDes;
          break;
        case r'accepts_donations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.acceptsDonations = valueDes;
          break;
        case r'is_emergency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isEmergency = valueDes;
          break;
        case r'published_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.publishedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BloodRequestResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BloodRequestResourceBuilder();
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


