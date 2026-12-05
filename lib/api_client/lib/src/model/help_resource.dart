//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/help_resource_faqs_inner.dart';
import 'package:aima_api_client/src/model/help_resource_requirements_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/help_resource_steps_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'help_resource.g.dart';

/// HelpResource
///
/// Properties:
/// * [notice] - Shown with the help: general information, staff decide eligibility at screening.
/// * [categories] - The FAQ's topics, in the order they are offered.
/// * [faqs] - `category` is one of `categories`.
/// * [requirements] - What a donor needs to be able to donate.
/// * [steps] - The donation journey, in order; `phase` groups the steps.
@BuiltValue()
abstract class HelpResource implements Built<HelpResource, HelpResourceBuilder> {
  /// Shown with the help: general information, staff decide eligibility at screening.
  @BuiltValueField(wireName: r'notice')
  String get notice;

  /// The FAQ's topics, in the order they are offered.
  @BuiltValueField(wireName: r'categories')
  BuiltList<String> get categories;

  /// `category` is one of `categories`.
  @BuiltValueField(wireName: r'faqs')
  BuiltList<HelpResourceFaqsInner> get faqs;

  /// What a donor needs to be able to donate.
  @BuiltValueField(wireName: r'requirements')
  BuiltList<HelpResourceRequirementsInner> get requirements;

  /// The donation journey, in order; `phase` groups the steps.
  @BuiltValueField(wireName: r'steps')
  BuiltList<HelpResourceStepsInner> get steps;

  HelpResource._();

  factory HelpResource([void updates(HelpResourceBuilder b)]) = _$HelpResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HelpResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HelpResource> get serializer => _$HelpResourceSerializer();
}

class _$HelpResourceSerializer implements PrimitiveSerializer<HelpResource> {
  @override
  final Iterable<Type> types = const [HelpResource, _$HelpResource];

  @override
  final String wireName = r'HelpResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HelpResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'notice';
    yield serializers.serialize(
      object.notice,
      specifiedType: const FullType(String),
    );
    yield r'categories';
    yield serializers.serialize(
      object.categories,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'faqs';
    yield serializers.serialize(
      object.faqs,
      specifiedType: const FullType(BuiltList, [FullType(HelpResourceFaqsInner)]),
    );
    yield r'requirements';
    yield serializers.serialize(
      object.requirements,
      specifiedType: const FullType(BuiltList, [FullType(HelpResourceRequirementsInner)]),
    );
    yield r'steps';
    yield serializers.serialize(
      object.steps,
      specifiedType: const FullType(BuiltList, [FullType(HelpResourceStepsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HelpResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HelpResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'notice':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.notice = valueDes;
          break;
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.categories.replace(valueDes);
          break;
        case r'faqs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(HelpResourceFaqsInner)]),
          ) as BuiltList<HelpResourceFaqsInner>;
          result.faqs.replace(valueDes);
          break;
        case r'requirements':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(HelpResourceRequirementsInner)]),
          ) as BuiltList<HelpResourceRequirementsInner>;
          result.requirements.replace(valueDes);
          break;
        case r'steps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(HelpResourceStepsInner)]),
          ) as BuiltList<HelpResourceStepsInner>;
          result.steps.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HelpResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HelpResourceBuilder();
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


