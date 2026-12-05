//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_eligibility_resource_help_inner.g.dart';

/// DonorEligibilityResourceHelpInner
///
/// Properties:
/// * [title] 
/// * [text] 
@BuiltValue()
abstract class DonorEligibilityResourceHelpInner implements Built<DonorEligibilityResourceHelpInner, DonorEligibilityResourceHelpInnerBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'text')
  String get text;

  DonorEligibilityResourceHelpInner._();

  factory DonorEligibilityResourceHelpInner([void updates(DonorEligibilityResourceHelpInnerBuilder b)]) = _$DonorEligibilityResourceHelpInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorEligibilityResourceHelpInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorEligibilityResourceHelpInner> get serializer => _$DonorEligibilityResourceHelpInnerSerializer();
}

class _$DonorEligibilityResourceHelpInnerSerializer implements PrimitiveSerializer<DonorEligibilityResourceHelpInner> {
  @override
  final Iterable<Type> types = const [DonorEligibilityResourceHelpInner, _$DonorEligibilityResourceHelpInner];

  @override
  final String wireName = r'DonorEligibilityResourceHelpInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorEligibilityResourceHelpInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorEligibilityResourceHelpInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorEligibilityResourceHelpInnerBuilder result,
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
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorEligibilityResourceHelpInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorEligibilityResourceHelpInnerBuilder();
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


