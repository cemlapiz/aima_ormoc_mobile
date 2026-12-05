//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'login_challenge_resource.g.dart';

/// LoginChallengeResource
///
/// Properties:
/// * [challengeRequired] 
/// * [otpReason] - Why the code is asked for. Display text.
/// * [tempToken] 
@BuiltValue()
abstract class LoginChallengeResource implements Built<LoginChallengeResource, LoginChallengeResourceBuilder> {
  @BuiltValueField(wireName: r'challenge_required')
  bool get challengeRequired;

  /// Why the code is asked for. Display text.
  @BuiltValueField(wireName: r'otp_reason')
  String get otpReason;

  @BuiltValueField(wireName: r'temp_token')
  String get tempToken;

  LoginChallengeResource._();

  factory LoginChallengeResource([void updates(LoginChallengeResourceBuilder b)]) = _$LoginChallengeResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoginChallengeResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LoginChallengeResource> get serializer => _$LoginChallengeResourceSerializer();
}

class _$LoginChallengeResourceSerializer implements PrimitiveSerializer<LoginChallengeResource> {
  @override
  final Iterable<Type> types = const [LoginChallengeResource, _$LoginChallengeResource];

  @override
  final String wireName = r'LoginChallengeResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoginChallengeResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'challenge_required';
    yield serializers.serialize(
      object.challengeRequired,
      specifiedType: const FullType(bool),
    );
    yield r'otp_reason';
    yield serializers.serialize(
      object.otpReason,
      specifiedType: const FullType(String),
    );
    yield r'temp_token';
    yield serializers.serialize(
      object.tempToken,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LoginChallengeResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoginChallengeResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'challenge_required':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.challengeRequired = valueDes;
          break;
        case r'otp_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.otpReason = valueDes;
          break;
        case r'temp_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tempToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoginChallengeResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoginChallengeResourceBuilder();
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


