//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/contact_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contact_store201_response.g.dart';

/// ContactStore201Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class ContactStore201Response implements Built<ContactStore201Response, ContactStore201ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  ContactResource get data;

  ContactStore201Response._();

  factory ContactStore201Response([void updates(ContactStore201ResponseBuilder b)]) = _$ContactStore201Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContactStore201ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContactStore201Response> get serializer => _$ContactStore201ResponseSerializer();
}

class _$ContactStore201ResponseSerializer implements PrimitiveSerializer<ContactStore201Response> {
  @override
  final Iterable<Type> types = const [ContactStore201Response, _$ContactStore201Response];

  @override
  final String wireName = r'ContactStore201Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContactStore201Response object, {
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
    ContactStore201Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContactStore201ResponseBuilder result,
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
  ContactStore201Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContactStore201ResponseBuilder();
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


