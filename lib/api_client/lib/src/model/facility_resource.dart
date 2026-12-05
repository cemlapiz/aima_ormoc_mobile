//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/facility_resource_scarcity_inner.dart';
import 'package:aima_api_client/src/model/facility_resource_scarcity_groups_inner.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner_contacts_inner.dart';
import 'package:aima_api_client/src/model/donor_request_resource_donation_locations_inner_donation_days_and_hrs_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facility_resource.g.dart';

/// FacilityResource
///
/// Properties:
/// * [slug] 
/// * [name] 
/// * [logoUrl] - The facility's uploaded logo URL, or null when it has no logo.
/// * [initials] - Up to two capitals from the facility's name, to draw when it has no logo or the file will not load.
/// * [kind] - `Blood bank` or `Blood station`.
/// * [acceptsDonations] - False for a blood station, which does not collect donations.
/// * [address] 
/// * [mapsQuery] - The facility's coordinates (`lat,lng`) or its address: the target for the phone's maps app.
/// * [hoursToday] - Today's published hours, for example `8:00 AM – 4:00 PM`.
/// * [workDaysAndHrs] - The facility's weekly working hours.
/// * [donationDaysAndHrs] - The weekly hours it takes donations; empty for a station.
/// * [contacts] - Verified email addresses and phone numbers only.
/// * [scarcity] - Only the combinations with something to say; `alert` is false for stock shown as stock.
/// * [scarcityGroups] - The same rows, a card to a blood type (`O+`) as the public page shows them: its components with their units, the critical ones first, and `critical` when any is.
@BuiltValue()
abstract class FacilityResource implements Built<FacilityResource, FacilityResourceBuilder> {
  @BuiltValueField(wireName: r'slug')
  String get slug;

  @BuiltValueField(wireName: r'name')
  String get name;

  /// The facility's uploaded logo URL, or null when it has no logo.
  @BuiltValueField(wireName: r'logo_url')
  String? get logoUrl;

  /// Up to two capitals from the facility's name, to draw when it has no logo or the file will not load.
  @BuiltValueField(wireName: r'initials')
  String get initials;

  /// `Blood bank` or `Blood station`.
  @BuiltValueField(wireName: r'kind')
  String get kind;

  /// False for a blood station, which does not collect donations.
  @BuiltValueField(wireName: r'accepts_donations')
  bool get acceptsDonations;

  @BuiltValueField(wireName: r'address')
  String? get address;

  /// The facility's coordinates (`lat,lng`) or its address: the target for the phone's maps app.
  @BuiltValueField(wireName: r'maps_query')
  String get mapsQuery;

  /// Today's published hours, for example `8:00 AM – 4:00 PM`.
  @BuiltValueField(wireName: r'hours_today')
  String get hoursToday;

  /// The facility's weekly working hours.
  @BuiltValueField(wireName: r'work_days_and_hrs')
  BuiltList<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner> get workDaysAndHrs;

  /// The weekly hours it takes donations; empty for a station.
  @BuiltValueField(wireName: r'donation_days_and_hrs')
  BuiltList<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner> get donationDaysAndHrs;

  /// Verified email addresses and phone numbers only.
  @BuiltValueField(wireName: r'contacts')
  BuiltList<DonorRequestResourceDonationLocationsInnerContactsInner> get contacts;

  /// Only the combinations with something to say; `alert` is false for stock shown as stock.
  @BuiltValueField(wireName: r'scarcity')
  BuiltList<FacilityResourceScarcityInner> get scarcity;

  /// The same rows, a card to a blood type (`O+`) as the public page shows them: its components with their units, the critical ones first, and `critical` when any is.
  @BuiltValueField(wireName: r'scarcity_groups')
  BuiltList<FacilityResourceScarcityGroupsInner> get scarcityGroups;

  FacilityResource._();

  factory FacilityResource([void updates(FacilityResourceBuilder b)]) = _$FacilityResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacilityResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FacilityResource> get serializer => _$FacilityResourceSerializer();
}

class _$FacilityResourceSerializer implements PrimitiveSerializer<FacilityResource> {
  @override
  final Iterable<Type> types = const [FacilityResource, _$FacilityResource];

  @override
  final String wireName = r'FacilityResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacilityResource object, {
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
    yield r'logo_url';
    yield object.logoUrl == null ? null : serializers.serialize(
      object.logoUrl,
      specifiedType: const FullType.nullable(String),
    );
    yield r'initials';
    yield serializers.serialize(
      object.initials,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    yield r'accepts_donations';
    yield serializers.serialize(
      object.acceptsDonations,
      specifiedType: const FullType(bool),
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
    yield r'hours_today';
    yield serializers.serialize(
      object.hoursToday,
      specifiedType: const FullType(String),
    );
    yield r'work_days_and_hrs';
    yield serializers.serialize(
      object.workDaysAndHrs,
      specifiedType: const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner)]),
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
    yield r'scarcity';
    yield serializers.serialize(
      object.scarcity,
      specifiedType: const FullType(BuiltList, [FullType(FacilityResourceScarcityInner)]),
    );
    yield r'scarcity_groups';
    yield serializers.serialize(
      object.scarcityGroups,
      specifiedType: const FullType(BuiltList, [FullType(FacilityResourceScarcityGroupsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FacilityResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacilityResourceBuilder result,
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
        case r'logo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.logoUrl = valueDes;
          break;
        case r'initials':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.initials = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        case r'accepts_donations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.acceptsDonations = valueDes;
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
        case r'hours_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hoursToday = valueDes;
          break;
        case r'work_days_and_hrs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner)]),
          ) as BuiltList<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner>;
          result.workDaysAndHrs.replace(valueDes);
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
        case r'scarcity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FacilityResourceScarcityInner)]),
          ) as BuiltList<FacilityResourceScarcityInner>;
          result.scarcity.replace(valueDes);
          break;
        case r'scarcity_groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FacilityResourceScarcityGroupsInner)]),
          ) as BuiltList<FacilityResourceScarcityGroupsInner>;
          result.scarcityGroups.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FacilityResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacilityResourceBuilder();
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


