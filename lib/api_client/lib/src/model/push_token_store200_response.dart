//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'push_token_store200_response.g.dart';

/// PushTokenStore200Response
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class PushTokenStore200Response implements Built<PushTokenStore200Response, PushTokenStore200ResponseBuilder> {
  @BuiltValueField(wireName: r'message')
  PushTokenStore200ResponseMessageEnum get message;
  // enum messageEnum {  Push notifications are on for this device.,  };

  PushTokenStore200Response._();

  factory PushTokenStore200Response([void updates(PushTokenStore200ResponseBuilder b)]) = _$PushTokenStore200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PushTokenStore200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PushTokenStore200Response> get serializer => _$PushTokenStore200ResponseSerializer();
}

class _$PushTokenStore200ResponseSerializer implements PrimitiveSerializer<PushTokenStore200Response> {
  @override
  final Iterable<Type> types = const [PushTokenStore200Response, _$PushTokenStore200Response];

  @override
  final String wireName = r'PushTokenStore200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PushTokenStore200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(PushTokenStore200ResponseMessageEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PushTokenStore200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PushTokenStore200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PushTokenStore200ResponseMessageEnum),
          ) as PushTokenStore200ResponseMessageEnum;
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
  PushTokenStore200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PushTokenStore200ResponseBuilder();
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


class PushTokenStore200ResponseMessageEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'Push notifications are on for this device.')
  static const PushTokenStore200ResponseMessageEnum pushNotificationsAreOnForThisDevicePeriod = _$pushTokenStore200ResponseMessageEnum_pushNotificationsAreOnForThisDevicePeriod;

  static Serializer<PushTokenStore200ResponseMessageEnum> get serializer => _$pushTokenStore200ResponseMessageEnumSerializer;

  const PushTokenStore200ResponseMessageEnum._(String name): super(name);

  static BuiltSet<PushTokenStore200ResponseMessageEnum> get values => _$pushTokenStore200ResponseMessageEnumValues;
  static PushTokenStore200ResponseMessageEnum valueOf(String name) => _$pushTokenStore200ResponseMessageEnumValueOf(name);
}

