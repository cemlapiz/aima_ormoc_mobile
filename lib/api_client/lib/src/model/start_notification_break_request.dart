//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'start_notification_break_request.g.dart';

/// R6.4: a break of the length the donor chose: a whole number and a unit (days, weeks or months). The type is checked here; the rules about length (at least 1, up to a year) are the service's, so the donor panel and the API cannot differ.
///
/// Properties:
/// * [amount] 
/// * [unit] 
@BuiltValue()
abstract class StartNotificationBreakRequest implements Built<StartNotificationBreakRequest, StartNotificationBreakRequestBuilder> {
  @BuiltValueField(wireName: r'amount')
  int get amount;

  @BuiltValueField(wireName: r'unit')
  StartNotificationBreakRequestUnitEnum get unit;
  // enum unitEnum {  days,  weeks,  months,  };

  StartNotificationBreakRequest._();

  factory StartNotificationBreakRequest([void updates(StartNotificationBreakRequestBuilder b)]) = _$StartNotificationBreakRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StartNotificationBreakRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StartNotificationBreakRequest> get serializer => _$StartNotificationBreakRequestSerializer();
}

class _$StartNotificationBreakRequestSerializer implements PrimitiveSerializer<StartNotificationBreakRequest> {
  @override
  final Iterable<Type> types = const [StartNotificationBreakRequest, _$StartNotificationBreakRequest];

  @override
  final String wireName = r'StartNotificationBreakRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StartNotificationBreakRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(int),
    );
    yield r'unit';
    yield serializers.serialize(
      object.unit,
      specifiedType: const FullType(StartNotificationBreakRequestUnitEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    StartNotificationBreakRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StartNotificationBreakRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.amount = valueDes;
          break;
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StartNotificationBreakRequestUnitEnum),
          ) as StartNotificationBreakRequestUnitEnum;
          result.unit = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StartNotificationBreakRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StartNotificationBreakRequestBuilder();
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


class StartNotificationBreakRequestUnitEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'days')
  static const StartNotificationBreakRequestUnitEnum days = _$startNotificationBreakRequestUnitEnum_days;
  @BuiltValueEnumConst(wireName: r'weeks')
  static const StartNotificationBreakRequestUnitEnum weeks = _$startNotificationBreakRequestUnitEnum_weeks;
  @BuiltValueEnumConst(wireName: r'months')
  static const StartNotificationBreakRequestUnitEnum months = _$startNotificationBreakRequestUnitEnum_months;

  static Serializer<StartNotificationBreakRequestUnitEnum> get serializer => _$startNotificationBreakRequestUnitEnumSerializer;

  const StartNotificationBreakRequestUnitEnum._(String name): super(name);

  static BuiltSet<StartNotificationBreakRequestUnitEnum> get values => _$startNotificationBreakRequestUnitEnumValues;
  static StartNotificationBreakRequestUnitEnum valueOf(String name) => _$startNotificationBreakRequestUnitEnumValueOf(name);
}

