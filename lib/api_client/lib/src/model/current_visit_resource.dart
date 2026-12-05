//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/current_visit_resource_stages_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'current_visit_resource.g.dart';

/// CurrentVisitResource
///
/// Properties:
/// * [id] 
/// * [facilityName] 
/// * [startedAt] 
/// * [status] 
/// * [statusLabel] - Display text; it may change wording, so the contract is a plain string.
/// * [waitingFor] - The step the donor is waiting for, for example `interview`; null when no step is named.
/// * [instruction] - What to expect from this step, in words for the donor.
/// * [source_] - Display text, `Blood drive` or `Facility visit`.
/// * [stages] - The steps staff recorded, in order. `stage_name` is display text; new stages are added over time, so it is a plain string.
@BuiltValue()
abstract class CurrentVisitResource implements Built<CurrentVisitResource, CurrentVisitResourceBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'facility_name')
  String get facilityName;

  @BuiltValueField(wireName: r'started_at')
  String get startedAt;

  @BuiltValueField(wireName: r'status')
  String get status;

  /// Display text; it may change wording, so the contract is a plain string.
  @BuiltValueField(wireName: r'status_label')
  String get statusLabel;

  /// The step the donor is waiting for, for example `interview`; null when no step is named.
  @BuiltValueField(wireName: r'waiting_for')
  String? get waitingFor;

  /// What to expect from this step, in words for the donor.
  @BuiltValueField(wireName: r'instruction')
  String get instruction;

  /// Display text, `Blood drive` or `Facility visit`.
  @BuiltValueField(wireName: r'source')
  String get source_;

  /// The steps staff recorded, in order. `stage_name` is display text; new stages are added over time, so it is a plain string.
  @BuiltValueField(wireName: r'stages')
  BuiltList<CurrentVisitResourceStagesInner> get stages;

  CurrentVisitResource._();

  factory CurrentVisitResource([void updates(CurrentVisitResourceBuilder b)]) = _$CurrentVisitResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrentVisitResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrentVisitResource> get serializer => _$CurrentVisitResourceSerializer();
}

class _$CurrentVisitResourceSerializer implements PrimitiveSerializer<CurrentVisitResource> {
  @override
  final Iterable<Type> types = const [CurrentVisitResource, _$CurrentVisitResource];

  @override
  final String wireName = r'CurrentVisitResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrentVisitResource object, {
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
    yield r'started_at';
    yield serializers.serialize(
      object.startedAt,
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
    yield r'waiting_for';
    yield object.waitingFor == null ? null : serializers.serialize(
      object.waitingFor,
      specifiedType: const FullType.nullable(String),
    );
    yield r'instruction';
    yield serializers.serialize(
      object.instruction,
      specifiedType: const FullType(String),
    );
    yield r'source';
    yield serializers.serialize(
      object.source_,
      specifiedType: const FullType(String),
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
    CurrentVisitResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrentVisitResourceBuilder result,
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
        case r'started_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startedAt = valueDes;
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
        case r'waiting_for':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.waitingFor = valueDes;
          break;
        case r'instruction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.instruction = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.source_ = valueDes;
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
  CurrentVisitResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrentVisitResourceBuilder();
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


