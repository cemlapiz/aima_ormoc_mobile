//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/terms_row_resource.dart';
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/terms_span_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'terms_block_resource.g.dart';

/// TermsBlockResource
///
/// Properties:
/// * [type] - `heading`, `paragraph`, `list_item`, `quote`, `rule` or `table`.
/// * [level] - A heading's level (1 to 6) or a list item's depth (0 is the top); 0 otherwise.
/// * [ordered] - True for an item of a numbered list.
/// * [number] - A numbered list item's number.
/// * [anchor] - A heading's id on the web page (the target of a `#section` link, such as `part-b--data-privacy-notice`); null for any other block.
/// * [spans] 
/// * [rows] 
@BuiltValue()
abstract class TermsBlockResource implements Built<TermsBlockResource, TermsBlockResourceBuilder> {
  /// `heading`, `paragraph`, `list_item`, `quote`, `rule` or `table`.
  @BuiltValueField(wireName: r'type')
  String get type;

  /// A heading's level (1 to 6) or a list item's depth (0 is the top); 0 otherwise.
  @BuiltValueField(wireName: r'level')
  int get level;

  /// True for an item of a numbered list.
  @BuiltValueField(wireName: r'ordered')
  bool get ordered;

  /// A numbered list item's number.
  @BuiltValueField(wireName: r'number')
  int? get number;

  /// A heading's id on the web page (the target of a `#section` link, such as `part-b--data-privacy-notice`); null for any other block.
  @BuiltValueField(wireName: r'anchor')
  String? get anchor;

  @BuiltValueField(wireName: r'spans')
  BuiltList<TermsSpanResource> get spans;

  @BuiltValueField(wireName: r'rows')
  BuiltList<TermsRowResource> get rows;

  TermsBlockResource._();

  factory TermsBlockResource([void updates(TermsBlockResourceBuilder b)]) = _$TermsBlockResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TermsBlockResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TermsBlockResource> get serializer => _$TermsBlockResourceSerializer();
}

class _$TermsBlockResourceSerializer implements PrimitiveSerializer<TermsBlockResource> {
  @override
  final Iterable<Type> types = const [TermsBlockResource, _$TermsBlockResource];

  @override
  final String wireName = r'TermsBlockResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TermsBlockResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'level';
    yield serializers.serialize(
      object.level,
      specifiedType: const FullType(int),
    );
    yield r'ordered';
    yield serializers.serialize(
      object.ordered,
      specifiedType: const FullType(bool),
    );
    yield r'number';
    yield object.number == null ? null : serializers.serialize(
      object.number,
      specifiedType: const FullType.nullable(int),
    );
    yield r'anchor';
    yield object.anchor == null ? null : serializers.serialize(
      object.anchor,
      specifiedType: const FullType.nullable(String),
    );
    yield r'spans';
    yield serializers.serialize(
      object.spans,
      specifiedType: const FullType(BuiltList, [FullType(TermsSpanResource)]),
    );
    yield r'rows';
    yield serializers.serialize(
      object.rows,
      specifiedType: const FullType(BuiltList, [FullType(TermsRowResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TermsBlockResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TermsBlockResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.level = valueDes;
          break;
        case r'ordered':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ordered = valueDes;
          break;
        case r'number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.number = valueDes;
          break;
        case r'anchor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.anchor = valueDes;
          break;
        case r'spans':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TermsSpanResource)]),
          ) as BuiltList<TermsSpanResource>;
          result.spans.replace(valueDes);
          break;
        case r'rows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TermsRowResource)]),
          ) as BuiltList<TermsRowResource>;
          result.rows.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TermsBlockResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TermsBlockResourceBuilder();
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


