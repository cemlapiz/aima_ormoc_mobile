//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'set_drive_willingness_request.g.dart';

/// R5.3-EX14: the state the donor wants, willing or not. Asking for the state they already have changes nothing, so a double tap cannot undo itself the way a toggle would.
///
/// Properties:
/// * [willing] 
@BuiltValue()
abstract class SetDriveWillingnessRequest implements Built<SetDriveWillingnessRequest, SetDriveWillingnessRequestBuilder> {
  @BuiltValueField(wireName: r'willing')
  bool get willing;

  SetDriveWillingnessRequest._();

  factory SetDriveWillingnessRequest([void updates(SetDriveWillingnessRequestBuilder b)]) = _$SetDriveWillingnessRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SetDriveWillingnessRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SetDriveWillingnessRequest> get serializer => _$SetDriveWillingnessRequestSerializer();
}

class _$SetDriveWillingnessRequestSerializer implements PrimitiveSerializer<SetDriveWillingnessRequest> {
  @override
  final Iterable<Type> types = const [SetDriveWillingnessRequest, _$SetDriveWillingnessRequest];

  @override
  final String wireName = r'SetDriveWillingnessRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SetDriveWillingnessRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'willing';
    yield serializers.serialize(
      object.willing,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SetDriveWillingnessRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SetDriveWillingnessRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'willing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.willing = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SetDriveWillingnessRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SetDriveWillingnessRequestBuilder();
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


