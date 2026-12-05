//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/terms_span_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'terms_cell_resource.g.dart';

/// TermsCellResource
///
/// Properties:
/// * [spans] 
@BuiltValue()
abstract class TermsCellResource implements Built<TermsCellResource, TermsCellResourceBuilder> {
  @BuiltValueField(wireName: r'spans')
  BuiltList<TermsSpanResource> get spans;

  TermsCellResource._();

  factory TermsCellResource([void updates(TermsCellResourceBuilder b)]) = _$TermsCellResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TermsCellResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TermsCellResource> get serializer => _$TermsCellResourceSerializer();
}

class _$TermsCellResourceSerializer implements PrimitiveSerializer<TermsCellResource> {
  @override
  final Iterable<Type> types = const [TermsCellResource, _$TermsCellResource];

  @override
  final String wireName = r'TermsCellResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TermsCellResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'spans';
    yield serializers.serialize(
      object.spans,
      specifiedType: const FullType(BuiltList, [FullType(TermsSpanResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TermsCellResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TermsCellResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'spans':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TermsSpanResource)]),
          ) as BuiltList<TermsSpanResource>;
          result.spans.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TermsCellResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TermsCellResourceBuilder();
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


