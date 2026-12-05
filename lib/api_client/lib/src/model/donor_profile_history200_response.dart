//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/donor_profile_history200_response_meta.dart';
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/donation_visit_resource.dart';
import 'package:aima_api_client/src/model/donor_profile_history200_response_links.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_profile_history200_response.g.dart';

/// DonorProfileHistory200Response
///
/// Properties:
/// * [data] 
/// * [links] 
/// * [meta] 
@BuiltValue()
abstract class DonorProfileHistory200Response implements Built<DonorProfileHistory200Response, DonorProfileHistory200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<DonationVisitResource> get data;

  @BuiltValueField(wireName: r'links')
  DonorProfileHistory200ResponseLinks get links;

  @BuiltValueField(wireName: r'meta')
  DonorProfileHistory200ResponseMeta get meta;

  DonorProfileHistory200Response._();

  factory DonorProfileHistory200Response([void updates(DonorProfileHistory200ResponseBuilder b)]) = _$DonorProfileHistory200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorProfileHistory200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorProfileHistory200Response> get serializer => _$DonorProfileHistory200ResponseSerializer();
}

class _$DonorProfileHistory200ResponseSerializer implements PrimitiveSerializer<DonorProfileHistory200Response> {
  @override
  final Iterable<Type> types = const [DonorProfileHistory200Response, _$DonorProfileHistory200Response];

  @override
  final String wireName = r'DonorProfileHistory200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorProfileHistory200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(DonationVisitResource)]),
    );
    yield r'links';
    yield serializers.serialize(
      object.links,
      specifiedType: const FullType(DonorProfileHistory200ResponseLinks),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(DonorProfileHistory200ResponseMeta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorProfileHistory200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorProfileHistory200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DonationVisitResource)]),
          ) as BuiltList<DonationVisitResource>;
          result.data.replace(valueDes);
          break;
        case r'links':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DonorProfileHistory200ResponseLinks),
          ) as DonorProfileHistory200ResponseLinks;
          result.links.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DonorProfileHistory200ResponseMeta),
          ) as DonorProfileHistory200ResponseMeta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorProfileHistory200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorProfileHistory200ResponseBuilder();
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


