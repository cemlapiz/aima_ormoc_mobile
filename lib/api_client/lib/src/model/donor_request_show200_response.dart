//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/donor_request_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_request_show200_response.g.dart';

/// DonorRequestShow200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class DonorRequestShow200Response implements Built<DonorRequestShow200Response, DonorRequestShow200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  DonorRequestResource get data;

  DonorRequestShow200Response._();

  factory DonorRequestShow200Response([void updates(DonorRequestShow200ResponseBuilder b)]) = _$DonorRequestShow200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorRequestShow200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorRequestShow200Response> get serializer => _$DonorRequestShow200ResponseSerializer();
}

class _$DonorRequestShow200ResponseSerializer implements PrimitiveSerializer<DonorRequestShow200Response> {
  @override
  final Iterable<Type> types = const [DonorRequestShow200Response, _$DonorRequestShow200Response];

  @override
  final String wireName = r'DonorRequestShow200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorRequestShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(DonorRequestResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorRequestShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorRequestShow200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DonorRequestResource),
          ) as DonorRequestResource;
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
  DonorRequestShow200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorRequestShow200ResponseBuilder();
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


