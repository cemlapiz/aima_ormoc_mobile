//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_profile_history200_response_meta_links_inner.g.dart';

/// DonorProfileHistory200ResponseMetaLinksInner
///
/// Properties:
/// * [url] 
/// * [label] 
/// * [active] 
@BuiltValue()
abstract class DonorProfileHistory200ResponseMetaLinksInner implements Built<DonorProfileHistory200ResponseMetaLinksInner, DonorProfileHistory200ResponseMetaLinksInnerBuilder> {
  @BuiltValueField(wireName: r'url')
  String? get url;

  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'active')
  bool get active;

  DonorProfileHistory200ResponseMetaLinksInner._();

  factory DonorProfileHistory200ResponseMetaLinksInner([void updates(DonorProfileHistory200ResponseMetaLinksInnerBuilder b)]) = _$DonorProfileHistory200ResponseMetaLinksInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorProfileHistory200ResponseMetaLinksInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorProfileHistory200ResponseMetaLinksInner> get serializer => _$DonorProfileHistory200ResponseMetaLinksInnerSerializer();
}

class _$DonorProfileHistory200ResponseMetaLinksInnerSerializer implements PrimitiveSerializer<DonorProfileHistory200ResponseMetaLinksInner> {
  @override
  final Iterable<Type> types = const [DonorProfileHistory200ResponseMetaLinksInner, _$DonorProfileHistory200ResponseMetaLinksInner];

  @override
  final String wireName = r'DonorProfileHistory200ResponseMetaLinksInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorProfileHistory200ResponseMetaLinksInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'url';
    yield object.url == null ? null : serializers.serialize(
      object.url,
      specifiedType: const FullType.nullable(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'active';
    yield serializers.serialize(
      object.active,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorProfileHistory200ResponseMetaLinksInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorProfileHistory200ResponseMetaLinksInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.active = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorProfileHistory200ResponseMetaLinksInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorProfileHistory200ResponseMetaLinksInnerBuilder();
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


