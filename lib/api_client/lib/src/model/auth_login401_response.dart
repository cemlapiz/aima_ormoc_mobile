//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_login401_response.g.dart';

/// AuthLogin401Response
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class AuthLogin401Response implements Built<AuthLogin401Response, AuthLogin401ResponseBuilder> {
  @BuiltValueField(wireName: r'message')
  AuthLogin401ResponseMessageEnum get message;
  // enum messageEnum {  Invalid email or password.,  };

  AuthLogin401Response._();

  factory AuthLogin401Response([void updates(AuthLogin401ResponseBuilder b)]) = _$AuthLogin401Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthLogin401ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthLogin401Response> get serializer => _$AuthLogin401ResponseSerializer();
}

class _$AuthLogin401ResponseSerializer implements PrimitiveSerializer<AuthLogin401Response> {
  @override
  final Iterable<Type> types = const [AuthLogin401Response, _$AuthLogin401Response];

  @override
  final String wireName = r'AuthLogin401Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthLogin401Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(AuthLogin401ResponseMessageEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthLogin401Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthLogin401ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthLogin401ResponseMessageEnum),
          ) as AuthLogin401ResponseMessageEnum;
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
  AuthLogin401Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthLogin401ResponseBuilder();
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


class AuthLogin401ResponseMessageEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'Invalid email or password.')
  static const AuthLogin401ResponseMessageEnum invalidEmailOrPasswordPeriod = _$authLogin401ResponseMessageEnum_invalidEmailOrPasswordPeriod;

  static Serializer<AuthLogin401ResponseMessageEnum> get serializer => _$authLogin401ResponseMessageEnumSerializer;

  const AuthLogin401ResponseMessageEnum._(String name): super(name);

  static BuiltSet<AuthLogin401ResponseMessageEnum> get values => _$authLogin401ResponseMessageEnumValues;
  static AuthLogin401ResponseMessageEnum valueOf(String name) => _$authLogin401ResponseMessageEnumValueOf(name);
}

