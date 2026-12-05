//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/contact_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contact_update200_response.g.dart';

/// ContactUpdate200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class ContactUpdate200Response implements Built<ContactUpdate200Response, ContactUpdate200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  ContactResource get data;

  ContactUpdate200Response._();

  factory ContactUpdate200Response([void updates(ContactUpdate200ResponseBuilder b)]) = _$ContactUpdate200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContactUpdate200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContactUpdate200Response> get serializer => _$ContactUpdate200ResponseSerializer();
}

class _$ContactUpdate200ResponseSerializer implements PrimitiveSerializer<ContactUpdate200Response> {
  @override
  final Iterable<Type> types = const [ContactUpdate200Response, _$ContactUpdate200Response];

  @override
  final String wireName = r'ContactUpdate200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContactUpdate200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(ContactResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContactUpdate200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContactUpdate200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContactResource),
          ) as ContactResource;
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
  ContactUpdate200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContactUpdate200ResponseBuilder();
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


