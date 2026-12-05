//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/facility_resource.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facility_index200_response.g.dart';

/// FacilityIndex200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class FacilityIndex200Response implements Built<FacilityIndex200Response, FacilityIndex200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<FacilityResource> get data;

  FacilityIndex200Response._();

  factory FacilityIndex200Response([void updates(FacilityIndex200ResponseBuilder b)]) = _$FacilityIndex200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacilityIndex200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FacilityIndex200Response> get serializer => _$FacilityIndex200ResponseSerializer();
}

class _$FacilityIndex200ResponseSerializer implements PrimitiveSerializer<FacilityIndex200Response> {
  @override
  final Iterable<Type> types = const [FacilityIndex200Response, _$FacilityIndex200Response];

  @override
  final String wireName = r'FacilityIndex200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacilityIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(FacilityResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FacilityIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacilityIndex200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FacilityResource)]),
          ) as BuiltList<FacilityResource>;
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
  FacilityIndex200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacilityIndex200ResponseBuilder();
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


