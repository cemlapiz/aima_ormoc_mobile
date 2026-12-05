//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_request_resource_donation_locations_inner_donation_days_and_hrs_inner.g.dart';

/// DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
///
/// Properties:
/// * [day] 
/// * [is24h] 
/// * [open] 
/// * [close] 
@BuiltValue()
abstract class DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner implements Built<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner, DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder> {
  @BuiltValueField(wireName: r'day')
  String get day;

  @BuiltValueField(wireName: r'is_24h')
  bool get is24h;

  @BuiltValueField(wireName: r'open')
  String? get open;

  @BuiltValueField(wireName: r'close')
  String? get close;

  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner._();

  factory DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner([void updates(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder b)]) = _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner> get serializer => _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerSerializer();
}

class _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerSerializer implements PrimitiveSerializer<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner> {
  @override
  final Iterable<Type> types = const [DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner, _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner];

  @override
  final String wireName = r'DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'day';
    yield serializers.serialize(
      object.day,
      specifiedType: const FullType(String),
    );
    yield r'is_24h';
    yield serializers.serialize(
      object.is24h,
      specifiedType: const FullType(bool),
    );
    yield r'open';
    yield object.open == null ? null : serializers.serialize(
      object.open,
      specifiedType: const FullType.nullable(String),
    );
    yield r'close';
    yield object.close == null ? null : serializers.serialize(
      object.close,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'day':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.day = valueDes;
          break;
        case r'is_24h':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.is24h = valueDes;
          break;
        case r'open':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.open = valueDes;
          break;
        case r'close':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.close = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder();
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


