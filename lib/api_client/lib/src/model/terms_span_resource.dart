//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'terms_span_resource.g.dart';

/// TermsSpanResource
///
/// Properties:
/// * [text] 
/// * [bold] 
/// * [italic] 
/// * [href] - A web or mail address, or `#section` within the document; null for plain text.
@BuiltValue()
abstract class TermsSpanResource implements Built<TermsSpanResource, TermsSpanResourceBuilder> {
  @BuiltValueField(wireName: r'text')
  String get text;

  @BuiltValueField(wireName: r'bold')
  bool get bold;

  @BuiltValueField(wireName: r'italic')
  bool get italic;

  /// A web or mail address, or `#section` within the document; null for plain text.
  @BuiltValueField(wireName: r'href')
  String? get href;

  TermsSpanResource._();

  factory TermsSpanResource([void updates(TermsSpanResourceBuilder b)]) = _$TermsSpanResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TermsSpanResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TermsSpanResource> get serializer => _$TermsSpanResourceSerializer();
}

class _$TermsSpanResourceSerializer implements PrimitiveSerializer<TermsSpanResource> {
  @override
  final Iterable<Type> types = const [TermsSpanResource, _$TermsSpanResource];

  @override
  final String wireName = r'TermsSpanResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TermsSpanResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    yield r'bold';
    yield serializers.serialize(
      object.bold,
      specifiedType: const FullType(bool),
    );
    yield r'italic';
    yield serializers.serialize(
      object.italic,
      specifiedType: const FullType(bool),
    );
    yield r'href';
    yield object.href == null ? null : serializers.serialize(
      object.href,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TermsSpanResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TermsSpanResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'bold':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.bold = valueDes;
          break;
        case r'italic':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.italic = valueDes;
          break;
        case r'href':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.href = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TermsSpanResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TermsSpanResourceBuilder();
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


