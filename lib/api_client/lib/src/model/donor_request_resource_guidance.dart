//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_request_resource_guidance.g.dart';

/// `state` is `visit` (a visit underway), `profile` (not eligible yet) or `none`; `message` is the sentence to show.
///
/// Properties:
/// * [state] 
/// * [message] 
@BuiltValue()
abstract class DonorRequestResourceGuidance implements Built<DonorRequestResourceGuidance, DonorRequestResourceGuidanceBuilder> {
  @BuiltValueField(wireName: r'state')
  String get state;

  @BuiltValueField(wireName: r'message')
  String? get message;

  DonorRequestResourceGuidance._();

  factory DonorRequestResourceGuidance([void updates(DonorRequestResourceGuidanceBuilder b)]) = _$DonorRequestResourceGuidance;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorRequestResourceGuidanceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorRequestResourceGuidance> get serializer => _$DonorRequestResourceGuidanceSerializer();
}

class _$DonorRequestResourceGuidanceSerializer implements PrimitiveSerializer<DonorRequestResourceGuidance> {
  @override
  final Iterable<Type> types = const [DonorRequestResourceGuidance, _$DonorRequestResourceGuidance];

  @override
  final String wireName = r'DonorRequestResourceGuidance';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorRequestResourceGuidance object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(String),
    );
    yield r'message';
    yield object.message == null ? null : serializers.serialize(
      object.message,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorRequestResourceGuidance object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorRequestResourceGuidanceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.state = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorRequestResourceGuidance deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorRequestResourceGuidanceBuilder();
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


