//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_verify403_response.g.dart';

/// AuthVerify403Response
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class AuthVerify403Response implements Built<AuthVerify403Response, AuthVerify403ResponseBuilder> {
  @BuiltValueField(wireName: r'message')
  AuthVerify403ResponseMessageEnum get message;
  // enum messageEnum {  This account can no longer sign in.,  };

  AuthVerify403Response._();

  factory AuthVerify403Response([void updates(AuthVerify403ResponseBuilder b)]) = _$AuthVerify403Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthVerify403ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthVerify403Response> get serializer => _$AuthVerify403ResponseSerializer();
}

class _$AuthVerify403ResponseSerializer implements PrimitiveSerializer<AuthVerify403Response> {
  @override
  final Iterable<Type> types = const [AuthVerify403Response, _$AuthVerify403Response];

  @override
  final String wireName = r'AuthVerify403Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthVerify403Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(AuthVerify403ResponseMessageEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthVerify403Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthVerify403ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthVerify403ResponseMessageEnum),
          ) as AuthVerify403ResponseMessageEnum;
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
  AuthVerify403Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthVerify403ResponseBuilder();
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


class AuthVerify403ResponseMessageEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'This account can no longer sign in.')
  static const AuthVerify403ResponseMessageEnum thisAccountCanNoLongerSignInPeriod = _$authVerify403ResponseMessageEnum_thisAccountCanNoLongerSignInPeriod;

  static Serializer<AuthVerify403ResponseMessageEnum> get serializer => _$authVerify403ResponseMessageEnumSerializer;

  const AuthVerify403ResponseMessageEnum._(String name): super(name);

  static BuiltSet<AuthVerify403ResponseMessageEnum> get values => _$authVerify403ResponseMessageEnumValues;
  static AuthVerify403ResponseMessageEnum valueOf(String name) => _$authVerify403ResponseMessageEnumValueOf(name);
}

