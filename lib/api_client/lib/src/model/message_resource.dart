//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'message_resource.g.dart';

/// MessageResource
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class MessageResource implements Built<MessageResource, MessageResourceBuilder> {
  @BuiltValueField(wireName: r'message')
  String get message;

  MessageResource._();

  factory MessageResource([void updates(MessageResourceBuilder b)]) = _$MessageResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MessageResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MessageResource> get serializer => _$MessageResourceSerializer();
}

class _$MessageResourceSerializer implements PrimitiveSerializer<MessageResource> {
  @override
  final Iterable<Type> types = const [MessageResource, _$MessageResource];

  @override
  final String wireName = r'MessageResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MessageResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MessageResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MessageResourceBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MessageResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MessageResourceBuilder();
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


