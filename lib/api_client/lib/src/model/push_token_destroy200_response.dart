//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'push_token_destroy200_response.g.dart';

/// PushTokenDestroy200Response
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class PushTokenDestroy200Response implements Built<PushTokenDestroy200Response, PushTokenDestroy200ResponseBuilder> {
  @BuiltValueField(wireName: r'message')
  PushTokenDestroy200ResponseMessageEnum get message;
  // enum messageEnum {  Push notifications are off for this device.,  };

  PushTokenDestroy200Response._();

  factory PushTokenDestroy200Response([void updates(PushTokenDestroy200ResponseBuilder b)]) = _$PushTokenDestroy200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PushTokenDestroy200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PushTokenDestroy200Response> get serializer => _$PushTokenDestroy200ResponseSerializer();
}

class _$PushTokenDestroy200ResponseSerializer implements PrimitiveSerializer<PushTokenDestroy200Response> {
  @override
  final Iterable<Type> types = const [PushTokenDestroy200Response, _$PushTokenDestroy200Response];

  @override
  final String wireName = r'PushTokenDestroy200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PushTokenDestroy200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(PushTokenDestroy200ResponseMessageEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PushTokenDestroy200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PushTokenDestroy200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PushTokenDestroy200ResponseMessageEnum),
          ) as PushTokenDestroy200ResponseMessageEnum;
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
  PushTokenDestroy200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PushTokenDestroy200ResponseBuilder();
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


class PushTokenDestroy200ResponseMessageEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'Push notifications are off for this device.')
  static const PushTokenDestroy200ResponseMessageEnum pushNotificationsAreOffForThisDevicePeriod = _$pushTokenDestroy200ResponseMessageEnum_pushNotificationsAreOffForThisDevicePeriod;

  static Serializer<PushTokenDestroy200ResponseMessageEnum> get serializer => _$pushTokenDestroy200ResponseMessageEnumSerializer;

  const PushTokenDestroy200ResponseMessageEnum._(String name): super(name);

  static BuiltSet<PushTokenDestroy200ResponseMessageEnum> get values => _$pushTokenDestroy200ResponseMessageEnumValues;
  static PushTokenDestroy200ResponseMessageEnum valueOf(String name) => _$pushTokenDestroy200ResponseMessageEnumValueOf(name);
}

