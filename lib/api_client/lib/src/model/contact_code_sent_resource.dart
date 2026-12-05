//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contact_code_sent_resource.g.dart';

/// ContactCodeSentResource
///
/// Properties:
/// * [contact] - The contact as the donor typed it, tidied (a mobile number in +63 form).
/// * [expiresAt] - When the code stops being good, ISO 8601. A new one can be asked for after it.
@BuiltValue()
abstract class ContactCodeSentResource implements Built<ContactCodeSentResource, ContactCodeSentResourceBuilder> {
  /// The contact as the donor typed it, tidied (a mobile number in +63 form).
  @BuiltValueField(wireName: r'contact')
  String get contact;

  /// When the code stops being good, ISO 8601. A new one can be asked for after it.
  @BuiltValueField(wireName: r'expires_at')
  String get expiresAt;

  ContactCodeSentResource._();

  factory ContactCodeSentResource([void updates(ContactCodeSentResourceBuilder b)]) = _$ContactCodeSentResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContactCodeSentResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContactCodeSentResource> get serializer => _$ContactCodeSentResourceSerializer();
}

class _$ContactCodeSentResourceSerializer implements PrimitiveSerializer<ContactCodeSentResource> {
  @override
  final Iterable<Type> types = const [ContactCodeSentResource, _$ContactCodeSentResource];

  @override
  final String wireName = r'ContactCodeSentResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContactCodeSentResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'contact';
    yield serializers.serialize(
      object.contact,
      specifiedType: const FullType(String),
    );
    yield r'expires_at';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContactCodeSentResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContactCodeSentResourceBuilder result,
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
        case r'expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.expiresAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContactCodeSentResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContactCodeSentResourceBuilder();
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


