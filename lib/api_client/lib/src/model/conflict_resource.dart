//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conflict_resource.g.dart';

/// ConflictResource
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class ConflictResource implements Built<ConflictResource, ConflictResourceBuilder> {
  @BuiltValueField(wireName: r'message')
  String get message;

  ConflictResource._();

  factory ConflictResource([void updates(ConflictResourceBuilder b)]) = _$ConflictResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConflictResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConflictResource> get serializer => _$ConflictResourceSerializer();
}

class _$ConflictResourceSerializer implements PrimitiveSerializer<ConflictResource> {
  @override
  final Iterable<Type> types = const [ConflictResource, _$ConflictResource];

  @override
  final String wireName = r'ConflictResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConflictResource object, {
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
    ConflictResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConflictResourceBuilder result,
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
  ConflictResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConflictResourceBuilder();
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


