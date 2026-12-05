//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'help_resource_requirements_inner.g.dart';

/// HelpResourceRequirementsInner
///
/// Properties:
/// * [title] 
/// * [description] 
@BuiltValue()
abstract class HelpResourceRequirementsInner implements Built<HelpResourceRequirementsInner, HelpResourceRequirementsInnerBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'description')
  String get description;

  HelpResourceRequirementsInner._();

  factory HelpResourceRequirementsInner([void updates(HelpResourceRequirementsInnerBuilder b)]) = _$HelpResourceRequirementsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HelpResourceRequirementsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HelpResourceRequirementsInner> get serializer => _$HelpResourceRequirementsInnerSerializer();
}

class _$HelpResourceRequirementsInnerSerializer implements PrimitiveSerializer<HelpResourceRequirementsInner> {
  @override
  final Iterable<Type> types = const [HelpResourceRequirementsInner, _$HelpResourceRequirementsInner];

  @override
  final String wireName = r'HelpResourceRequirementsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HelpResourceRequirementsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HelpResourceRequirementsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HelpResourceRequirementsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HelpResourceRequirementsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HelpResourceRequirementsInnerBuilder();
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


