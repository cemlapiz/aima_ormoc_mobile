//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_profile_toggle_live_location_request.g.dart';

/// DonorProfileToggleLiveLocationRequest
///
/// Properties:
/// * [consented] 
@BuiltValue()
abstract class DonorProfileToggleLiveLocationRequest implements Built<DonorProfileToggleLiveLocationRequest, DonorProfileToggleLiveLocationRequestBuilder> {
  @BuiltValueField(wireName: r'consented')
  bool get consented;

  DonorProfileToggleLiveLocationRequest._();

  factory DonorProfileToggleLiveLocationRequest([void updates(DonorProfileToggleLiveLocationRequestBuilder b)]) = _$DonorProfileToggleLiveLocationRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorProfileToggleLiveLocationRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorProfileToggleLiveLocationRequest> get serializer => _$DonorProfileToggleLiveLocationRequestSerializer();
}

class _$DonorProfileToggleLiveLocationRequestSerializer implements PrimitiveSerializer<DonorProfileToggleLiveLocationRequest> {
  @override
  final Iterable<Type> types = const [DonorProfileToggleLiveLocationRequest, _$DonorProfileToggleLiveLocationRequest];

  @override
  final String wireName = r'DonorProfileToggleLiveLocationRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorProfileToggleLiveLocationRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'consented';
    yield serializers.serialize(
      object.consented,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorProfileToggleLiveLocationRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorProfileToggleLiveLocationRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'consented':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.consented = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorProfileToggleLiveLocationRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorProfileToggleLiveLocationRequestBuilder();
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


