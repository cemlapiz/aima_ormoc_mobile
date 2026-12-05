//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/location_sharing_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'location_sharing_show200_response.g.dart';

/// LocationSharingShow200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class LocationSharingShow200Response implements Built<LocationSharingShow200Response, LocationSharingShow200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  LocationSharingResource get data;

  LocationSharingShow200Response._();

  factory LocationSharingShow200Response([void updates(LocationSharingShow200ResponseBuilder b)]) = _$LocationSharingShow200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocationSharingShow200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocationSharingShow200Response> get serializer => _$LocationSharingShow200ResponseSerializer();
}

class _$LocationSharingShow200ResponseSerializer implements PrimitiveSerializer<LocationSharingShow200Response> {
  @override
  final Iterable<Type> types = const [LocationSharingShow200Response, _$LocationSharingShow200Response];

  @override
  final String wireName = r'LocationSharingShow200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocationSharingShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(LocationSharingResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LocationSharingShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocationSharingShow200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LocationSharingResource),
          ) as LocationSharingResource;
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
  LocationSharingShow200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocationSharingShow200ResponseBuilder();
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


