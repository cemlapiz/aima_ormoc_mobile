//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/drive_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'blood_drive_show200_response.g.dart';

/// BloodDriveShow200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class BloodDriveShow200Response implements Built<BloodDriveShow200Response, BloodDriveShow200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  DriveResource get data;

  BloodDriveShow200Response._();

  factory BloodDriveShow200Response([void updates(BloodDriveShow200ResponseBuilder b)]) = _$BloodDriveShow200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BloodDriveShow200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BloodDriveShow200Response> get serializer => _$BloodDriveShow200ResponseSerializer();
}

class _$BloodDriveShow200ResponseSerializer implements PrimitiveSerializer<BloodDriveShow200Response> {
  @override
  final Iterable<Type> types = const [BloodDriveShow200Response, _$BloodDriveShow200Response];

  @override
  final String wireName = r'BloodDriveShow200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BloodDriveShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(DriveResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BloodDriveShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BloodDriveShow200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DriveResource),
          ) as DriveResource;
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
  BloodDriveShow200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BloodDriveShow200ResponseBuilder();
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


