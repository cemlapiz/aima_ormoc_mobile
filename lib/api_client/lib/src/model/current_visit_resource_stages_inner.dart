//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'current_visit_resource_stages_inner.g.dart';

/// CurrentVisitResourceStagesInner
///
/// Properties:
/// * [stageName] 
/// * [description] 
/// * [occurredAt] 
@BuiltValue()
abstract class CurrentVisitResourceStagesInner implements Built<CurrentVisitResourceStagesInner, CurrentVisitResourceStagesInnerBuilder> {
  @BuiltValueField(wireName: r'stage_name')
  String get stageName;

  @BuiltValueField(wireName: r'description')
  String get description;

  @BuiltValueField(wireName: r'occurred_at')
  String get occurredAt;

  CurrentVisitResourceStagesInner._();

  factory CurrentVisitResourceStagesInner([void updates(CurrentVisitResourceStagesInnerBuilder b)]) = _$CurrentVisitResourceStagesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrentVisitResourceStagesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrentVisitResourceStagesInner> get serializer => _$CurrentVisitResourceStagesInnerSerializer();
}

class _$CurrentVisitResourceStagesInnerSerializer implements PrimitiveSerializer<CurrentVisitResourceStagesInner> {
  @override
  final Iterable<Type> types = const [CurrentVisitResourceStagesInner, _$CurrentVisitResourceStagesInner];

  @override
  final String wireName = r'CurrentVisitResourceStagesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrentVisitResourceStagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'stage_name';
    yield serializers.serialize(
      object.stageName,
      specifiedType: const FullType(String),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'occurred_at';
    yield serializers.serialize(
      object.occurredAt,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrentVisitResourceStagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrentVisitResourceStagesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'stage_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.stageName = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'occurred_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.occurredAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrentVisitResourceStagesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrentVisitResourceStagesInnerBuilder();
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


