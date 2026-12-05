//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/contact_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contact_index200_response.g.dart';

/// ContactIndex200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class ContactIndex200Response implements Built<ContactIndex200Response, ContactIndex200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<ContactResource> get data;

  ContactIndex200Response._();

  factory ContactIndex200Response([void updates(ContactIndex200ResponseBuilder b)]) = _$ContactIndex200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContactIndex200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContactIndex200Response> get serializer => _$ContactIndex200ResponseSerializer();
}

class _$ContactIndex200ResponseSerializer implements PrimitiveSerializer<ContactIndex200Response> {
  @override
  final Iterable<Type> types = const [ContactIndex200Response, _$ContactIndex200Response];

  @override
  final String wireName = r'ContactIndex200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContactIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(ContactResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContactIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContactIndex200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ContactResource)]),
          ) as BuiltList<ContactResource>;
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
  ContactIndex200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContactIndex200ResponseBuilder();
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


