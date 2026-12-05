//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'password_reset_code_request.g.dart';

/// R1.9: the mobile number and the 6-digit code texted to it. A code is read with the spaces a person may type in it (\"482 913\"), as the web's page does.
///
/// Properties:
/// * [contact] 
/// * [code] 
@BuiltValue()
abstract class PasswordResetCodeRequest implements Built<PasswordResetCodeRequest, PasswordResetCodeRequestBuilder> {
  @BuiltValueField(wireName: r'contact')
  String get contact;

  @BuiltValueField(wireName: r'code')
  String get code;

  PasswordResetCodeRequest._();

  factory PasswordResetCodeRequest([void updates(PasswordResetCodeRequestBuilder b)]) = _$PasswordResetCodeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasswordResetCodeRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasswordResetCodeRequest> get serializer => _$PasswordResetCodeRequestSerializer();
}

class _$PasswordResetCodeRequestSerializer implements PrimitiveSerializer<PasswordResetCodeRequest> {
  @override
  final Iterable<Type> types = const [PasswordResetCodeRequest, _$PasswordResetCodeRequest];

  @override
  final String wireName = r'PasswordResetCodeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasswordResetCodeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'contact';
    yield serializers.serialize(
      object.contact,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasswordResetCodeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasswordResetCodeRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.contact = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasswordResetCodeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasswordResetCodeRequestBuilder();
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


