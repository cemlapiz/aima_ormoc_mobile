//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/facility_resource_scarcity_groups_inner_components_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facility_resource_scarcity_groups_inner.g.dart';

/// FacilityResourceScarcityGroupsInner
///
/// Properties:
/// * [bloodType] 
/// * [critical] 
/// * [components] 
@BuiltValue()
abstract class FacilityResourceScarcityGroupsInner implements Built<FacilityResourceScarcityGroupsInner, FacilityResourceScarcityGroupsInnerBuilder> {
  @BuiltValueField(wireName: r'blood_type')
  String get bloodType;

  @BuiltValueField(wireName: r'critical')
  bool get critical;

  @BuiltValueField(wireName: r'components')
  BuiltList<FacilityResourceScarcityGroupsInnerComponentsInner> get components;

  FacilityResourceScarcityGroupsInner._();

  factory FacilityResourceScarcityGroupsInner([void updates(FacilityResourceScarcityGroupsInnerBuilder b)]) = _$FacilityResourceScarcityGroupsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacilityResourceScarcityGroupsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FacilityResourceScarcityGroupsInner> get serializer => _$FacilityResourceScarcityGroupsInnerSerializer();
}

class _$FacilityResourceScarcityGroupsInnerSerializer implements PrimitiveSerializer<FacilityResourceScarcityGroupsInner> {
  @override
  final Iterable<Type> types = const [FacilityResourceScarcityGroupsInner, _$FacilityResourceScarcityGroupsInner];

  @override
  final String wireName = r'FacilityResourceScarcityGroupsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacilityResourceScarcityGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'blood_type';
    yield serializers.serialize(
      object.bloodType,
      specifiedType: const FullType(String),
    );
    yield r'critical';
    yield serializers.serialize(
      object.critical,
      specifiedType: const FullType(bool),
    );
    yield r'components';
    yield serializers.serialize(
      object.components,
      specifiedType: const FullType(BuiltList, [FullType(FacilityResourceScarcityGroupsInnerComponentsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FacilityResourceScarcityGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacilityResourceScarcityGroupsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'blood_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bloodType = valueDes;
          break;
        case r'critical':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.critical = valueDes;
          break;
        case r'components':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FacilityResourceScarcityGroupsInnerComponentsInner)]),
          ) as BuiltList<FacilityResourceScarcityGroupsInnerComponentsInner>;
          result.components.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FacilityResourceScarcityGroupsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacilityResourceScarcityGroupsInnerBuilder();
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


