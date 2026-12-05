//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'add_contact_request.g.dart';

/// R1.23: the six-digit code that was sent to the contact. The contact itself is not sent again: the server kept the one the code was sent for, so a code cannot be used for another contact.
///
/// Properties:
/// * [code] - The six digits sent to the contact.
@BuiltValue()
abstract class AddContactRequest implements Built<AddContactRequest, AddContactRequestBuilder> {
  /// The six digits sent to the contact.
  @BuiltValueField(wireName: r'code')
  String get code;

  AddContactRequest._();

  factory AddContactRequest([void updates(AddContactRequestBuilder b)]) = _$AddContactRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AddContactRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AddContactRequest> get serializer => _$AddContactRequestSerializer();
}

class _$AddContactRequestSerializer implements PrimitiveSerializer<AddContactRequest> {
  @override
  final Iterable<Type> types = const [AddContactRequest, _$AddContactRequest];

  @override
  final String wireName = r'AddContactRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AddContactRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AddContactRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AddContactRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  AddContactRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AddContactRequestBuilder();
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


