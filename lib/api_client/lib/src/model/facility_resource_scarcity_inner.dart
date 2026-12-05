//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facility_resource_scarcity_inner.g.dart';

/// FacilityResourceScarcityInner
///
/// Properties:
/// * [label] 
/// * [text] 
/// * [critical] 
/// * [alert] 
@BuiltValue()
abstract class FacilityResourceScarcityInner implements Built<FacilityResourceScarcityInner, FacilityResourceScarcityInnerBuilder> {
  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'text')
  String get text;

  @BuiltValueField(wireName: r'critical')
  bool get critical;

  @BuiltValueField(wireName: r'alert')
  bool get alert;

  FacilityResourceScarcityInner._();

  factory FacilityResourceScarcityInner([void updates(FacilityResourceScarcityInnerBuilder b)]) = _$FacilityResourceScarcityInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacilityResourceScarcityInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FacilityResourceScarcityInner> get serializer => _$FacilityResourceScarcityInnerSerializer();
}

class _$FacilityResourceScarcityInnerSerializer implements PrimitiveSerializer<FacilityResourceScarcityInner> {
  @override
  final Iterable<Type> types = const [FacilityResourceScarcityInner, _$FacilityResourceScarcityInner];

  @override
  final String wireName = r'FacilityResourceScarcityInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacilityResourceScarcityInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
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
    FacilityResourceScarcityInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacilityResourceScarcityInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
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
  FacilityResourceScarcityInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacilityResourceScarcityInnerBuilder();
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


