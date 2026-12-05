//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'trusted_device_resource.g.dart';

/// TrustedDeviceResource
///
/// Properties:
/// * [id] 
/// * [label] 
/// * [platform] 
/// * [isCurrentDevice] 
/// * [lastUsed] 
@BuiltValue()
abstract class TrustedDeviceResource implements Built<TrustedDeviceResource, TrustedDeviceResourceBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'platform')
  String get platform;

  @BuiltValueField(wireName: r'is_current_device')
  bool get isCurrentDevice;

  @BuiltValueField(wireName: r'last_used')
  String get lastUsed;

  TrustedDeviceResource._();

  factory TrustedDeviceResource([void updates(TrustedDeviceResourceBuilder b)]) = _$TrustedDeviceResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TrustedDeviceResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TrustedDeviceResource> get serializer => _$TrustedDeviceResourceSerializer();
}

class _$TrustedDeviceResourceSerializer implements PrimitiveSerializer<TrustedDeviceResource> {
  @override
  final Iterable<Type> types = const [TrustedDeviceResource, _$TrustedDeviceResource];

  @override
  final String wireName = r'TrustedDeviceResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TrustedDeviceResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'platform';
    yield serializers.serialize(
      object.platform,
      specifiedType: const FullType(String),
    );
    yield r'is_current_device';
    yield serializers.serialize(
      object.isCurrentDevice,
      specifiedType: const FullType(bool),
    );
    yield r'last_used';
    yield serializers.serialize(
      object.lastUsed,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TrustedDeviceResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TrustedDeviceResourceBuilder result,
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
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'platform':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.platform = valueDes;
          break;
        case r'is_current_device':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isCurrentDevice = valueDes;
          break;
        case r'last_used':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.lastUsed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TrustedDeviceResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TrustedDeviceResourceBuilder();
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


