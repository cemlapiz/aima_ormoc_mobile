//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'location_sharing_resource.g.dart';

/// LocationSharingResource
///
/// Properties:
/// * [consented] 
@BuiltValue()
abstract class LocationSharingResource implements Built<LocationSharingResource, LocationSharingResourceBuilder> {
  @BuiltValueField(wireName: r'consented')
  bool get consented;

  LocationSharingResource._();

  factory LocationSharingResource([void updates(LocationSharingResourceBuilder b)]) = _$LocationSharingResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocationSharingResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocationSharingResource> get serializer => _$LocationSharingResourceSerializer();
}

class _$LocationSharingResourceSerializer implements PrimitiveSerializer<LocationSharingResource> {
  @override
  final Iterable<Type> types = const [LocationSharingResource, _$LocationSharingResource];

  @override
  final String wireName = r'LocationSharingResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocationSharingResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'consented';
    yield serializers.serialize(
      object.consented,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LocationSharingResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocationSharingResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'consented':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.consented = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LocationSharingResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocationSharingResourceBuilder();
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


