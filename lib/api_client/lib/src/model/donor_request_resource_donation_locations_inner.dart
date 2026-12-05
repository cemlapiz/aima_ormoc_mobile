//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner_contacts_inner.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner_donation_days_and_hrs_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_request_resource_donation_locations_inner.g.dart';

/// DonorRequestResourceDonationLocationsInner
///
/// Properties:
/// * [slug] 
/// * [name] 
/// * [address] 
/// * [mapsQuery] 
/// * [distanceKm] 
/// * [isRequestingFacility] 
/// * [hoursToday] 
/// * [donationDaysAndHrs] 
/// * [contacts] 
@BuiltValue()
abstract class DonorRequestResourceDonationLocationsInner implements Built<DonorRequestResourceDonationLocationsInner, DonorRequestResourceDonationLocationsInnerBuilder> {
  @BuiltValueField(wireName: r'slug')
  String get slug;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'address')
  String? get address;

  @BuiltValueField(wireName: r'maps_query')
  String get mapsQuery;

  @BuiltValueField(wireName: r'distance_km')
  num? get distanceKm;

  @BuiltValueField(wireName: r'is_requesting_facility')
  bool get isRequestingFacility;

  @BuiltValueField(wireName: r'hours_today')
  String get hoursToday;

  @BuiltValueField(wireName: r'donation_days_and_hrs')
  BuiltList<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner> get donationDaysAndHrs;

  @BuiltValueField(wireName: r'contacts')
  BuiltList<DonorRequestResourceDonationLocationsInnerContactsInner> get contacts;

  DonorRequestResourceDonationLocationsInner._();

  factory DonorRequestResourceDonationLocationsInner([void updates(DonorRequestResourceDonationLocationsInnerBuilder b)]) = _$DonorRequestResourceDonationLocationsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorRequestResourceDonationLocationsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorRequestResourceDonationLocationsInner> get serializer => _$DonorRequestResourceDonationLocationsInnerSerializer();
}

class _$DonorRequestResourceDonationLocationsInnerSerializer implements PrimitiveSerializer<DonorRequestResourceDonationLocationsInner> {
  @override
  final Iterable<Type> types = const [DonorRequestResourceDonationLocationsInner, _$DonorRequestResourceDonationLocationsInner];

  @override
  final String wireName = r'DonorRequestResourceDonationLocationsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorRequestResourceDonationLocationsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'slug';
    yield serializers.serialize(
      object.slug,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'address';
    yield object.address == null ? null : serializers.serialize(
      object.address,
      specifiedType: const FullType.nullable(String),
    );
    yield r'maps_query';
    yield serializers.serialize(
      object.mapsQuery,
      specifiedType: const FullType(String),
    );
    yield r'distance_km';
    yield object.distanceKm == null ? null : serializers.serialize(
      object.distanceKm,
      specifiedType: const FullType.nullable(num),
    );
    yield r'is_requesting_facility';
    yield serializers.serialize(
      object.isRequestingFacility,
      specifiedType: const FullType(bool),
    );
    yield r'hours_today';
    yield serializers.serialize(
      object.hoursToday,
      specifiedType: const FullType(String),
    );
    yield r'donation_days_and_hrs';
    yield serializers.serialize(
      object.donationDaysAndHrs,
      specifiedType: const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner)]),
    );
    yield r'contacts';
    yield serializers.serialize(
      object.contacts,
      specifiedType: const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerContactsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorRequestResourceDonationLocationsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorRequestResourceDonationLocationsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'slug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.slug = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address = valueDes;
          break;
        case r'maps_query':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mapsQuery = valueDes;
          break;
        case r'distance_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.distanceKm = valueDes;
          break;
        case r'is_requesting_facility':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isRequestingFacility = valueDes;
          break;
        case r'hours_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hoursToday = valueDes;
          break;
        case r'donation_days_and_hrs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner)]),
          ) as BuiltList<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner>;
          result.donationDaysAndHrs.replace(valueDes);
          break;
        case r'contacts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerContactsInner)]),
          ) as BuiltList<DonorRequestResourceDonationLocationsInnerContactsInner>;
          result.contacts.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorRequestResourceDonationLocationsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorRequestResourceDonationLocationsInnerBuilder();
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


