//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facility_resource_scarcity_groups_inner_components_inner.g.dart';

/// FacilityResourceScarcityGroupsInnerComponentsInner
///
/// Properties:
/// * [component] 
/// * [units] 
/// * [text] 
/// * [critical] 
/// * [alert] 
@BuiltValue()
abstract class FacilityResourceScarcityGroupsInnerComponentsInner implements Built<FacilityResourceScarcityGroupsInnerComponentsInner, FacilityResourceScarcityGroupsInnerComponentsInnerBuilder> {
  @BuiltValueField(wireName: r'component')
  String get component;

  @BuiltValueField(wireName: r'units')
  int? get units;

  @BuiltValueField(wireName: r'text')
  String get text;

  @BuiltValueField(wireName: r'critical')
  bool get critical;

  @BuiltValueField(wireName: r'alert')
  bool get alert;

  FacilityResourceScarcityGroupsInnerComponentsInner._();

  factory FacilityResourceScarcityGroupsInnerComponentsInner([void updates(FacilityResourceScarcityGroupsInnerComponentsInnerBuilder b)]) = _$FacilityResourceScarcityGroupsInnerComponentsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacilityResourceScarcityGroupsInnerComponentsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FacilityResourceScarcityGroupsInnerComponentsInner> get serializer => _$FacilityResourceScarcityGroupsInnerComponentsInnerSerializer();
}

class _$FacilityResourceScarcityGroupsInnerComponentsInnerSerializer implements PrimitiveSerializer<FacilityResourceScarcityGroupsInnerComponentsInner> {
  @override
  final Iterable<Type> types = const [FacilityResourceScarcityGroupsInnerComponentsInner, _$FacilityResourceScarcityGroupsInnerComponentsInner];

  @override
  final String wireName = r'FacilityResourceScarcityGroupsInnerComponentsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacilityResourceScarcityGroupsInnerComponentsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'component';
    yield serializers.serialize(
      object.component,
      specifiedType: const FullType(String),
    );
    yield r'units';
    yield object.units == null ? null : serializers.serialize(
      object.units,
      specifiedType: const FullType.nullable(int),
    );
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    yield r'critical';
    yield serializers.serialize(
      object.critical,
      specifiedType: const FullType(bool),
    );
    yield r'alert';
    yield serializers.serialize(
      object.alert,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FacilityResourceScarcityGroupsInnerComponentsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacilityResourceScarcityGroupsInnerComponentsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'component':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.component = valueDes;
          break;
        case r'units':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.units = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'critical':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.critical = valueDes;
          break;
        case r'alert':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.alert = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FacilityResourceScarcityGroupsInnerComponentsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacilityResourceScarcityGroupsInnerComponentsInnerBuilder();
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


