//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'live_location_consent_resource.g.dart';

/// LiveLocationConsentResource
///
/// Properties:
/// * [liveLocationConsented] 
/// * [message] 
@BuiltValue()
abstract class LiveLocationConsentResource implements Built<LiveLocationConsentResource, LiveLocationConsentResourceBuilder> {
  @BuiltValueField(wireName: r'live_location_consented')
  bool get liveLocationConsented;

  @BuiltValueField(wireName: r'message')
  String get message;

  LiveLocationConsentResource._();

  factory LiveLocationConsentResource([void updates(LiveLocationConsentResourceBuilder b)]) = _$LiveLocationConsentResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LiveLocationConsentResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LiveLocationConsentResource> get serializer => _$LiveLocationConsentResourceSerializer();
}

class _$LiveLocationConsentResourceSerializer implements PrimitiveSerializer<LiveLocationConsentResource> {
  @override
  final Iterable<Type> types = const [LiveLocationConsentResource, _$LiveLocationConsentResource];

  @override
  final String wireName = r'LiveLocationConsentResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LiveLocationConsentResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'live_location_consented';
    yield serializers.serialize(
      object.liveLocationConsented,
      specifiedType: const FullType(bool),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LiveLocationConsentResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LiveLocationConsentResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'live_location_consented':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.liveLocationConsented = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LiveLocationConsentResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LiveLocationConsentResourceBuilder();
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


