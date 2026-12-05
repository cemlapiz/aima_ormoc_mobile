//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contact_resource.g.dart';

/// ContactResource
///
/// Properties:
/// * [id] 
/// * [contact] - The email address or phone number.
/// * [kind] - `EMAIL` or `PHONE_NUMBER`.
/// * [verified] - True once the donor has proved the contact is theirs.
/// * [notify] - True when operational notices are sent to this contact.
/// * [canRemove] - False for the donor's last verified contact, which cannot be removed.
@BuiltValue()
abstract class ContactResource implements Built<ContactResource, ContactResourceBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  /// The email address or phone number.
  @BuiltValueField(wireName: r'contact')
  String get contact;

  /// `EMAIL` or `PHONE_NUMBER`.
  @BuiltValueField(wireName: r'kind')
  String get kind;

  /// True once the donor has proved the contact is theirs.
  @BuiltValueField(wireName: r'verified')
  bool get verified;

  /// True when operational notices are sent to this contact.
  @BuiltValueField(wireName: r'notify')
  bool get notify;

  /// False for the donor's last verified contact, which cannot be removed.
  @BuiltValueField(wireName: r'can_remove')
  bool get canRemove;

  ContactResource._();

  factory ContactResource([void updates(ContactResourceBuilder b)]) = _$ContactResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContactResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContactResource> get serializer => _$ContactResourceSerializer();
}

class _$ContactResourceSerializer implements PrimitiveSerializer<ContactResource> {
  @override
  final Iterable<Type> types = const [ContactResource, _$ContactResource];

  @override
  final String wireName = r'ContactResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContactResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'contact';
    yield serializers.serialize(
      object.contact,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    yield r'verified';
    yield serializers.serialize(
      object.verified,
      specifiedType: const FullType(bool),
    );
    yield r'notify';
    yield serializers.serialize(
      object.notify,
      specifiedType: const FullType(bool),
    );
    yield r'can_remove';
    yield serializers.serialize(
      object.canRemove,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContactResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContactResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.contact = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        case r'verified':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.verified = valueDes;
          break;
        case r'notify':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.notify = valueDes;
          break;
        case r'can_remove':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canRemove = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContactResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContactResourceBuilder();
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


