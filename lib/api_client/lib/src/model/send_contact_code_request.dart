//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'send_contact_code_request.g.dart';

/// R1.23: ask for a code to be sent to a contact the donor wants to add, or to one of their own that is not verified. The current password is asked before anything is sent, so a stolen session cannot add a way in.
///
/// Properties:
/// * [contact] - An email address or a Philippine mobile number.
/// * [password] - The donor's current password.
@BuiltValue()
abstract class SendContactCodeRequest implements Built<SendContactCodeRequest, SendContactCodeRequestBuilder> {
  /// An email address or a Philippine mobile number.
  @BuiltValueField(wireName: r'contact')
  String get contact;

  /// The donor's current password.
  @BuiltValueField(wireName: r'password')
  String get password;

  SendContactCodeRequest._();

  factory SendContactCodeRequest([void updates(SendContactCodeRequestBuilder b)]) = _$SendContactCodeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SendContactCodeRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SendContactCodeRequest> get serializer => _$SendContactCodeRequestSerializer();
}

class _$SendContactCodeRequestSerializer implements PrimitiveSerializer<SendContactCodeRequest> {
  @override
  final Iterable<Type> types = const [SendContactCodeRequest, _$SendContactCodeRequest];

  @override
  final String wireName = r'SendContactCodeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SendContactCodeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'contact';
    yield serializers.serialize(
      object.contact,
      specifiedType: const FullType(String),
    );
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SendContactCodeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SendContactCodeRequestBuilder result,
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
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SendContactCodeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SendContactCodeRequestBuilder();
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


