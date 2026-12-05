//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'stop_using_data_request.g.dart';

/// R2.11: the current password, to prove it is the person at the keyboard before their profile is blocked. Wrong guesses are counted per person, five a minute, with the same key as the donor panel's confirmation (`self-block`), so the web and the app count together.
///
/// Properties:
/// * [password] 
@BuiltValue()
abstract class StopUsingDataRequest implements Built<StopUsingDataRequest, StopUsingDataRequestBuilder> {
  @BuiltValueField(wireName: r'password')
  String get password;

  StopUsingDataRequest._();

  factory StopUsingDataRequest([void updates(StopUsingDataRequestBuilder b)]) = _$StopUsingDataRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StopUsingDataRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StopUsingDataRequest> get serializer => _$StopUsingDataRequestSerializer();
}

class _$StopUsingDataRequestSerializer implements PrimitiveSerializer<StopUsingDataRequest> {
  @override
  final Iterable<Type> types = const [StopUsingDataRequest, _$StopUsingDataRequest];

  @override
  final String wireName = r'StopUsingDataRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StopUsingDataRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    StopUsingDataRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StopUsingDataRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StopUsingDataRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StopUsingDataRequestBuilder();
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


