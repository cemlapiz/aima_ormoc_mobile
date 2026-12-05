//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'help_resource_faqs_inner.g.dart';

/// HelpResourceFaqsInner
///
/// Properties:
/// * [id] 
/// * [category] 
/// * [question] 
/// * [answer] 
@BuiltValue()
abstract class HelpResourceFaqsInner implements Built<HelpResourceFaqsInner, HelpResourceFaqsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'category')
  String get category;

  @BuiltValueField(wireName: r'question')
  String get question;

  @BuiltValueField(wireName: r'answer')
  String get answer;

  HelpResourceFaqsInner._();

  factory HelpResourceFaqsInner([void updates(HelpResourceFaqsInnerBuilder b)]) = _$HelpResourceFaqsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HelpResourceFaqsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HelpResourceFaqsInner> get serializer => _$HelpResourceFaqsInnerSerializer();
}

class _$HelpResourceFaqsInnerSerializer implements PrimitiveSerializer<HelpResourceFaqsInner> {
  @override
  final Iterable<Type> types = const [HelpResourceFaqsInner, _$HelpResourceFaqsInner];

  @override
  final String wireName = r'HelpResourceFaqsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HelpResourceFaqsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(String),
    );
    yield r'question';
    yield serializers.serialize(
      object.question,
      specifiedType: const FullType(String),
    );
    yield r'answer';
    yield serializers.serialize(
      object.answer,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HelpResourceFaqsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HelpResourceFaqsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.category = valueDes;
          break;
        case r'question':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.question = valueDes;
          break;
        case r'answer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.answer = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HelpResourceFaqsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HelpResourceFaqsInnerBuilder();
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


