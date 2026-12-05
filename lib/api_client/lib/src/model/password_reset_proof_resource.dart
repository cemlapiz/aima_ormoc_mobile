//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'password_reset_proof_resource.g.dart';

/// PasswordResetProofResource
///
/// Properties:
/// * [proof] - A sealed, short-lived note that this code was entered right; send it with the new password. It dies with the code (15 minutes), when it is used or when a new code is asked for.
@BuiltValue()
abstract class PasswordResetProofResource implements Built<PasswordResetProofResource, PasswordResetProofResourceBuilder> {
  /// A sealed, short-lived note that this code was entered right; send it with the new password. It dies with the code (15 minutes), when it is used or when a new code is asked for.
  @BuiltValueField(wireName: r'proof')
  String get proof;

  PasswordResetProofResource._();

  factory PasswordResetProofResource([void updates(PasswordResetProofResourceBuilder b)]) = _$PasswordResetProofResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasswordResetProofResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasswordResetProofResource> get serializer => _$PasswordResetProofResourceSerializer();
}

class _$PasswordResetProofResourceSerializer implements PrimitiveSerializer<PasswordResetProofResource> {
  @override
  final Iterable<Type> types = const [PasswordResetProofResource, _$PasswordResetProofResource];

  @override
  final String wireName = r'PasswordResetProofResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasswordResetProofResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'proof';
    yield serializers.serialize(
      object.proof,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasswordResetProofResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasswordResetProofResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'proof':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.proof = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasswordResetProofResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasswordResetProofResourceBuilder();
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


