//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/drive_resource.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'blood_drive_index200_response.g.dart';

/// BloodDriveIndex200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class BloodDriveIndex200Response implements Built<BloodDriveIndex200Response, BloodDriveIndex200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<DriveResource> get data;

  BloodDriveIndex200Response._();

  factory BloodDriveIndex200Response([void updates(BloodDriveIndex200ResponseBuilder b)]) = _$BloodDriveIndex200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BloodDriveIndex200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BloodDriveIndex200Response> get serializer => _$BloodDriveIndex200ResponseSerializer();
}

class _$BloodDriveIndex200ResponseSerializer implements PrimitiveSerializer<BloodDriveIndex200Response> {
  @override
  final Iterable<Type> types = const [BloodDriveIndex200Response, _$BloodDriveIndex200Response];

  @override
  final String wireName = r'BloodDriveIndex200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BloodDriveIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(DriveResource)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BloodDriveIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BloodDriveIndex200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DriveResource)]),
          ) as BuiltList<DriveResource>;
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
  BloodDriveIndex200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BloodDriveIndex200ResponseBuilder();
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


