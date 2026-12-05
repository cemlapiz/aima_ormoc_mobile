//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'password_reset_complete_request.g.dart';

/// R1.9: the proof that the code was right, the new password (the system's own rule, as every password page applies it) and the device the donor is on, which is trusted when the password is set (R1.13). The password is checked here, before the code is touched, so a weak one does not use the code up.
///
/// Properties:
/// * [proof] 
/// * [password] 
/// * [deviceId] 
/// * [passwordConfirmation] 
@BuiltValue()
abstract class PasswordResetCompleteRequest implements Built<PasswordResetCompleteRequest, PasswordResetCompleteRequestBuilder> {
  @BuiltValueField(wireName: r'proof')
  String get proof;

  @BuiltValueField(wireName: r'password')
  String get password;

  @BuiltValueField(wireName: r'device_id')
  String get deviceId;

  @BuiltValueField(wireName: r'password_confirmation')
  String get passwordConfirmation;

  PasswordResetCompleteRequest._();

  factory PasswordResetCompleteRequest([void updates(PasswordResetCompleteRequestBuilder b)]) = _$PasswordResetCompleteRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasswordResetCompleteRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasswordResetCompleteRequest> get serializer => _$PasswordResetCompleteRequestSerializer();
}

class _$PasswordResetCompleteRequestSerializer implements PrimitiveSerializer<PasswordResetCompleteRequest> {
  @override
  final Iterable<Type> types = const [PasswordResetCompleteRequest, _$PasswordResetCompleteRequest];

  @override
  final String wireName = r'PasswordResetCompleteRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasswordResetCompleteRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'proof';
    yield serializers.serialize(
      object.proof,
      specifiedType: const FullType(String),
    );
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
    yield r'device_id';
    yield serializers.serialize(
      object.deviceId,
      specifiedType: const FullType(String),
    );
    yield r'password_confirmation';
    yield serializers.serialize(
      object.passwordConfirmation,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasswordResetCompleteRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasswordResetCompleteRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'proof':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.proof = valueDes;
          break;
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        case r'device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deviceId = valueDes;
          break;
        case r'password_confirmation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.passwordConfirmation = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasswordResetCompleteRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasswordResetCompleteRequestBuilder();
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


