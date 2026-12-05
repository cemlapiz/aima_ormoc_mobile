//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'verify_login_request.g.dart';

/// VerifyLoginRequest
///
/// Properties:
/// * [tempToken] 
/// * [code] 
/// * [deviceId] 
@BuiltValue()
abstract class VerifyLoginRequest implements Built<VerifyLoginRequest, VerifyLoginRequestBuilder> {
  @BuiltValueField(wireName: r'temp_token')
  String get tempToken;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'device_id')
  String get deviceId;

  VerifyLoginRequest._();

  factory VerifyLoginRequest([void updates(VerifyLoginRequestBuilder b)]) = _$VerifyLoginRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VerifyLoginRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VerifyLoginRequest> get serializer => _$VerifyLoginRequestSerializer();
}

class _$VerifyLoginRequestSerializer implements PrimitiveSerializer<VerifyLoginRequest> {
  @override
  final Iterable<Type> types = const [VerifyLoginRequest, _$VerifyLoginRequest];

  @override
  final String wireName = r'VerifyLoginRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VerifyLoginRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'temp_token';
    yield serializers.serialize(
      object.tempToken,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'device_id';
    yield serializers.serialize(
      object.deviceId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    VerifyLoginRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VerifyLoginRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'temp_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tempToken = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deviceId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VerifyLoginRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VerifyLoginRequestBuilder();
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


