//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_request_resource_donation_locations_inner_contacts_inner.g.dart';

/// DonorRequestResourceDonationLocationsInnerContactsInner
///
/// Properties:
/// * [kind] 
/// * [value] 
@BuiltValue()
abstract class DonorRequestResourceDonationLocationsInnerContactsInner implements Built<DonorRequestResourceDonationLocationsInnerContactsInner, DonorRequestResourceDonationLocationsInnerContactsInnerBuilder> {
  @BuiltValueField(wireName: r'kind')
  String get kind;

  @BuiltValueField(wireName: r'value')
  String get value;

  DonorRequestResourceDonationLocationsInnerContactsInner._();

  factory DonorRequestResourceDonationLocationsInnerContactsInner([void updates(DonorRequestResourceDonationLocationsInnerContactsInnerBuilder b)]) = _$DonorRequestResourceDonationLocationsInnerContactsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorRequestResourceDonationLocationsInnerContactsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorRequestResourceDonationLocationsInnerContactsInner> get serializer => _$DonorRequestResourceDonationLocationsInnerContactsInnerSerializer();
}

class _$DonorRequestResourceDonationLocationsInnerContactsInnerSerializer implements PrimitiveSerializer<DonorRequestResourceDonationLocationsInnerContactsInner> {
  @override
  final Iterable<Type> types = const [DonorRequestResourceDonationLocationsInnerContactsInner, _$DonorRequestResourceDonationLocationsInnerContactsInner];

  @override
  final String wireName = r'DonorRequestResourceDonationLocationsInnerContactsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorRequestResourceDonationLocationsInnerContactsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorRequestResourceDonationLocationsInnerContactsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorRequestResourceDonationLocationsInnerContactsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorRequestResourceDonationLocationsInnerContactsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorRequestResourceDonationLocationsInnerContactsInnerBuilder();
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


