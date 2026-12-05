//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/terms_cell_resource.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'terms_row_resource.g.dart';

/// TermsRowResource
///
/// Properties:
/// * [header] 
/// * [cells] 
@BuiltValue()
abstract class TermsRowResource implements Built<TermsRowResource, TermsRowResourceBuilder> {
  @BuiltValueField(wireName: r'header')
  bool get header;

  @BuiltValueField(wireName: r'cells')
  BuiltList<TermsCellResource> get cells;

  TermsRowResource._();

  factory TermsRowResource([void updates(TermsRowResourceBuilder b)]) = _$TermsRowResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TermsRowResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TermsRowResource> get serializer => _$TermsRowResourceSerializer();
}

class _$TermsRowResourceSerializer implements PrimitiveSerializer<TermsRowResource> {
  @override
  final Iterable<Type> types = const [TermsRowResource, _$TermsRowResource];

  @override
  final String wireName = r'TermsRowResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TermsRowResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'header';
    yield serializers.serialize(
      object.header,
      specifiedType: const FullType(bool),
    );
    yield r'cells';
    yield serializers.serialize(
      object.cells,
      specifiedType: const FullType(BuiltList, [FullType(TermsCellResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TermsRowResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TermsRowResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'header':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.header = valueDes;
          break;
        case r'cells':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TermsCellResource)]),
          ) as BuiltList<TermsCellResource>;
          result.cells.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TermsRowResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TermsRowResourceBuilder();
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


