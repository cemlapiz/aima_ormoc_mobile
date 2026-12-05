//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/current_visit_resource_stages_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donation_visit_resource.g.dart';

/// DonationVisitResource
///
/// Properties:
/// * [id] 
/// * [facilityName] 
/// * [donationDate] 
/// * [startedAt] 
/// * [endedAt] 
/// * [status] 
/// * [statusLabel] - Display text; it may change wording, so the contract is a plain string.
/// * [outcome] - `donated`, `deferred` or `cancelled`; null while the visit has no outcome.
/// * [source_] - Display text, `Blood drive` or `Facility visit`.
/// * [bloodGroup] - Null when no blood type was recorded at that visit.
/// * [stages] - The steps staff recorded, in order. `stage_name` is display text; new stages are added over time, so it is a plain string.
@BuiltValue()
abstract class DonationVisitResource implements Built<DonationVisitResource, DonationVisitResourceBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'facility_name')
  String get facilityName;

  @BuiltValueField(wireName: r'donation_date')
  String get donationDate;

  @BuiltValueField(wireName: r'started_at')
  String get startedAt;

  @BuiltValueField(wireName: r'ended_at')
  String? get endedAt;

  @BuiltValueField(wireName: r'status')
  String get status;

  /// Display text; it may change wording, so the contract is a plain string.
  @BuiltValueField(wireName: r'status_label')
  String get statusLabel;

  /// `donated`, `deferred` or `cancelled`; null while the visit has no outcome.
  @BuiltValueField(wireName: r'outcome')
  String? get outcome;

  /// Display text, `Blood drive` or `Facility visit`.
  @BuiltValueField(wireName: r'source')
  String get source_;

  /// Null when no blood type was recorded at that visit.
  @BuiltValueField(wireName: r'blood_group')
  String? get bloodGroup;

  /// The steps staff recorded, in order. `stage_name` is display text; new stages are added over time, so it is a plain string.
  @BuiltValueField(wireName: r'stages')
  BuiltList<CurrentVisitResourceStagesInner> get stages;

  DonationVisitResource._();

  factory DonationVisitResource([void updates(DonationVisitResourceBuilder b)]) = _$DonationVisitResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonationVisitResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonationVisitResource> get serializer => _$DonationVisitResourceSerializer();
}

class _$DonationVisitResourceSerializer implements PrimitiveSerializer<DonationVisitResource> {
  @override
  final Iterable<Type> types = const [DonationVisitResource, _$DonationVisitResource];

  @override
  final String wireName = r'DonationVisitResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonationVisitResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'facility_name';
    yield serializers.serialize(
      object.facilityName,
      specifiedType: const FullType(String),
    );
    yield r'donation_date';
    yield serializers.serialize(
      object.donationDate,
      specifiedType: const FullType(String),
    );
    yield r'started_at';
    yield serializers.serialize(
      object.startedAt,
      specifiedType: const FullType(String),
    );
    yield r'ended_at';
    yield object.endedAt == null ? null : serializers.serialize(
      object.endedAt,
      specifiedType: const FullType.nullable(String),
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
    yield r'outcome';
    yield object.outcome == null ? null : serializers.serialize(
      object.outcome,
      specifiedType: const FullType.nullable(String),
    );
    yield r'source';
    yield serializers.serialize(
      object.source_,
      specifiedType: const FullType(String),
    );
    yield r'blood_group';
    yield object.bloodGroup == null ? null : serializers.serialize(
      object.bloodGroup,
      specifiedType: const FullType.nullable(String),
    );
    yield r'stages';
    yield serializers.serialize(
      object.stages,
      specifiedType: const FullType(BuiltList, [FullType(CurrentVisitResourceStagesInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonationVisitResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonationVisitResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'facility_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.facilityName = valueDes;
          break;
        case r'donation_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.donationDate = valueDes;
          break;
        case r'started_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startedAt = valueDes;
          break;
        case r'ended_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.endedAt = valueDes;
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
        case r'outcome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.outcome = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.source_ = valueDes;
          break;
        case r'blood_group':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bloodGroup = valueDes;
          break;
        case r'stages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CurrentVisitResourceStagesInner)]),
          ) as BuiltList<CurrentVisitResourceStagesInner>;
          result.stages.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonationVisitResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonationVisitResourceBuilder();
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


