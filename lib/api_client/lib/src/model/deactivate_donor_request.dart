//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'deactivate_donor_request.g.dart';

/// R2.1: leaving donor access asks for the current password, as the web's confirmation does, and its failed guesses count with the web's (same action prefix).
///
/// Properties:
/// * [password] 
/// * [version] - The donor access version the app last read (`donor_access_version`); a mismatch is a conflict.
@BuiltValue()
abstract class DeactivateDonorRequest implements Built<DeactivateDonorRequest, DeactivateDonorRequestBuilder> {
  @BuiltValueField(wireName: r'password')
  String get password;

  /// The donor access version the app last read (`donor_access_version`); a mismatch is a conflict.
  @BuiltValueField(wireName: r'version')
  int? get version;

  DeactivateDonorRequest._();

  factory DeactivateDonorRequest([void updates(DeactivateDonorRequestBuilder b)]) = _$DeactivateDonorRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeactivateDonorRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeactivateDonorRequest> get serializer => _$DeactivateDonorRequestSerializer();
}

class _$DeactivateDonorRequestSerializer implements PrimitiveSerializer<DeactivateDonorRequest> {
  @override
  final Iterable<Type> types = const [DeactivateDonorRequest, _$DeactivateDonorRequest];

  @override
  final String wireName = r'DeactivateDonorRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeactivateDonorRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
    if (object.version != null) {
      yield r'version';
      yield serializers.serialize(
        object.version,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DeactivateDonorRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DeactivateDonorRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeactivateDonorRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeactivateDonorRequestBuilder();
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


