//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/trusted_device_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_profile_devices200_response.g.dart';

/// DonorProfileDevices200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class DonorProfileDevices200Response implements Built<DonorProfileDevices200Response, DonorProfileDevices200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<TrustedDeviceResource> get data;

  DonorProfileDevices200Response._();

  factory DonorProfileDevices200Response([void updates(DonorProfileDevices200ResponseBuilder b)]) = _$DonorProfileDevices200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorProfileDevices200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorProfileDevices200Response> get serializer => _$DonorProfileDevices200ResponseSerializer();
}

class _$DonorProfileDevices200ResponseSerializer implements PrimitiveSerializer<DonorProfileDevices200Response> {
  @override
  final Iterable<Type> types = const [DonorProfileDevices200Response, _$DonorProfileDevices200Response];

  @override
  final String wireName = r'DonorProfileDevices200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorProfileDevices200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(TrustedDeviceResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorProfileDevices200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorProfileDevices200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TrustedDeviceResource)]),
          ) as BuiltList<TrustedDeviceResource>;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorProfileDevices200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorProfileDevices200ResponseBuilder();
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


