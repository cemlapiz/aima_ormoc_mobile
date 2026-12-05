//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/contact_code_sent_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contact_send_code200_response.g.dart';

/// ContactSendCode200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class ContactSendCode200Response implements Built<ContactSendCode200Response, ContactSendCode200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  ContactCodeSentResource get data;

  ContactSendCode200Response._();

  factory ContactSendCode200Response([void updates(ContactSendCode200ResponseBuilder b)]) = _$ContactSendCode200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContactSendCode200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContactSendCode200Response> get serializer => _$ContactSendCode200ResponseSerializer();
}

class _$ContactSendCode200ResponseSerializer implements PrimitiveSerializer<ContactSendCode200Response> {
  @override
  final Iterable<Type> types = const [ContactSendCode200Response, _$ContactSendCode200Response];

  @override
  final String wireName = r'ContactSendCode200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContactSendCode200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(ContactCodeSentResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContactSendCode200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContactSendCode200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContactCodeSentResource),
          ) as ContactCodeSentResource;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContactSendCode200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContactSendCode200ResponseBuilder();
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


