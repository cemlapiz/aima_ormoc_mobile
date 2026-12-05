//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'password_reset_requested_resource.g.dart';

/// PasswordResetRequestedResource
///
/// Properties:
/// * [message] 
/// * [method] - `code` when a 6-digit code was texted to a mobile number or emailed to an address (enter it in the app); `link` when a link was emailed (open it in a browser).
@BuiltValue()
abstract class PasswordResetRequestedResource implements Built<PasswordResetRequestedResource, PasswordResetRequestedResourceBuilder> {
  @BuiltValueField(wireName: r'message')
  String get message;

  /// `code` when a 6-digit code was texted to a mobile number or emailed to an address (enter it in the app); `link` when a link was emailed (open it in a browser).
  @BuiltValueField(wireName: r'method')
  String get method;

  PasswordResetRequestedResource._();

  factory PasswordResetRequestedResource([void updates(PasswordResetRequestedResourceBuilder b)]) = _$PasswordResetRequestedResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasswordResetRequestedResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasswordResetRequestedResource> get serializer => _$PasswordResetRequestedResourceSerializer();
}

class _$PasswordResetRequestedResourceSerializer implements PrimitiveSerializer<PasswordResetRequestedResource> {
  @override
  final Iterable<Type> types = const [PasswordResetRequestedResource, _$PasswordResetRequestedResource];

  @override
  final String wireName = r'PasswordResetRequestedResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasswordResetRequestedResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    yield r'method';
    yield serializers.serialize(
      object.method,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasswordResetRequestedResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasswordResetRequestedResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.method = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasswordResetRequestedResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasswordResetRequestedResourceBuilder();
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


