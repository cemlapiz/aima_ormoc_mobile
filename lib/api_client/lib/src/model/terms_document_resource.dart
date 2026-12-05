//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/terms_block_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'terms_document_resource.g.dart';

/// TermsDocumentResource
///
/// Properties:
/// * [version] - A short name for this exact text; it changes when the Terms change.
/// * [blocks] 
@BuiltValue()
abstract class TermsDocumentResource implements Built<TermsDocumentResource, TermsDocumentResourceBuilder> {
  /// A short name for this exact text; it changes when the Terms change.
  @BuiltValueField(wireName: r'version')
  String get version;

  @BuiltValueField(wireName: r'blocks')
  BuiltList<TermsBlockResource> get blocks;

  TermsDocumentResource._();

  factory TermsDocumentResource([void updates(TermsDocumentResourceBuilder b)]) = _$TermsDocumentResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TermsDocumentResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TermsDocumentResource> get serializer => _$TermsDocumentResourceSerializer();
}

class _$TermsDocumentResourceSerializer implements PrimitiveSerializer<TermsDocumentResource> {
  @override
  final Iterable<Type> types = const [TermsDocumentResource, _$TermsDocumentResource];

  @override
  final String wireName = r'TermsDocumentResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TermsDocumentResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(String),
    );
    yield r'blocks';
    yield serializers.serialize(
      object.blocks,
      specifiedType: const FullType(BuiltList, [FullType(TermsBlockResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TermsDocumentResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TermsDocumentResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.version = valueDes;
          break;
        case r'blocks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TermsBlockResource)]),
          ) as BuiltList<TermsBlockResource>;
          result.blocks.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TermsDocumentResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TermsDocumentResourceBuilder();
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


