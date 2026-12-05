//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/donor_user_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_session_resource.g.dart';

/// AuthSessionResource
///
/// Properties:
/// * [accessToken] 
/// * [tokenType] 
/// * [user] 
@BuiltValue()
abstract class AuthSessionResource implements Built<AuthSessionResource, AuthSessionResourceBuilder> {
  @BuiltValueField(wireName: r'access_token')
  String get accessToken;

  @BuiltValueField(wireName: r'token_type')
  AuthSessionResourceTokenTypeEnum get tokenType;
  // enum tokenTypeEnum {  Bearer,  };

  @BuiltValueField(wireName: r'user')
  DonorUserResource get user;

  AuthSessionResource._();

  factory AuthSessionResource([void updates(AuthSessionResourceBuilder b)]) = _$AuthSessionResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthSessionResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthSessionResource> get serializer => _$AuthSessionResourceSerializer();
}

class _$AuthSessionResourceSerializer implements PrimitiveSerializer<AuthSessionResource> {
  @override
  final Iterable<Type> types = const [AuthSessionResource, _$AuthSessionResource];

  @override
  final String wireName = r'AuthSessionResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthSessionResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'access_token';
    yield serializers.serialize(
      object.accessToken,
      specifiedType: const FullType(String),
    );
    yield r'token_type';
    yield serializers.serialize(
      object.tokenType,
      specifiedType: const FullType(AuthSessionResourceTokenTypeEnum),
    );
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(DonorUserResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthSessionResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthSessionResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'access_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.accessToken = valueDes;
          break;
        case r'token_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthSessionResourceTokenTypeEnum),
          ) as AuthSessionResourceTokenTypeEnum;
          result.tokenType = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DonorUserResource),
          ) as DonorUserResource;
          result.user.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthSessionResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthSessionResourceBuilder();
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


class AuthSessionResourceTokenTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'Bearer')
  static const AuthSessionResourceTokenTypeEnum bearer = _$authSessionResourceTokenTypeEnum_bearer;

  static Serializer<AuthSessionResourceTokenTypeEnum> get serializer => _$authSessionResourceTokenTypeEnumSerializer;

  const AuthSessionResourceTokenTypeEnum._(String name): super(name);

  static BuiltSet<AuthSessionResourceTokenTypeEnum> get values => _$authSessionResourceTokenTypeEnumValues;
  static AuthSessionResourceTokenTypeEnum valueOf(String name) => _$authSessionResourceTokenTypeEnumValueOf(name);
}

