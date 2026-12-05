//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'register_push_token_request.g.dart';

/// R6.1: the push service's address for the phone, as the app received it.
///
/// Properties:
/// * [token] 
@BuiltValue()
abstract class RegisterPushTokenRequest implements Built<RegisterPushTokenRequest, RegisterPushTokenRequestBuilder> {
  @BuiltValueField(wireName: r'token')
  String get token;

  RegisterPushTokenRequest._();

  factory RegisterPushTokenRequest([void updates(RegisterPushTokenRequestBuilder b)]) = _$RegisterPushTokenRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RegisterPushTokenRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RegisterPushTokenRequest> get serializer => _$RegisterPushTokenRequestSerializer();
}

class _$RegisterPushTokenRequestSerializer implements PrimitiveSerializer<RegisterPushTokenRequest> {
  @override
  final Iterable<Type> types = const [RegisterPushTokenRequest, _$RegisterPushTokenRequest];

  @override
  final String wireName = r'RegisterPushTokenRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RegisterPushTokenRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'token';
    yield serializers.serialize(
      object.token,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RegisterPushTokenRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RegisterPushTokenRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.token = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RegisterPushTokenRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RegisterPushTokenRequestBuilder();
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


