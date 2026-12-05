//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'drive_resource.g.dart';

/// DriveResource
///
/// Properties:
/// * [id] 
/// * [venueName] 
/// * [completeAddress] 
/// * [mapsQuery] - The venue's coordinates (`lat,lng`) or its address: the target for the phone's maps app.
/// * [startsAt] 
/// * [endsAt] 
/// * [postedAt] - When the drive was announced.
/// * [hostName] - The hosting facility.
/// * [hostLogoUrl] - The hosting facility's uploaded logo URL, or null when none is available.
/// * [hostInitials] - Up to two capitals from the host's name, to draw when it has no logo or the file will not load.
/// * [bannerUrl] - The drive's cover photo URL, or null when the host added none.
/// * [partners] - Partner facilities that accepted.
/// * [organizationPartners] - Named organizations, no account.
/// * [phase] - `Upcoming` or `Ongoing`; a finished drive is not listed.
/// * [willing] - Whether this donor is on the list for the drive.
/// * [canVote] - Whether this donor can mark themselves willing now.
/// * [voteBlockedReason] - Why not, in words for the donor, when they cannot vote.
/// * [shareUrl] - Facebook's share dialog with the public drive URL in its `u` parameter. Null when the host is inactive.
@BuiltValue()
abstract class DriveResource implements Built<DriveResource, DriveResourceBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'venue_name')
  String get venueName;

  @BuiltValueField(wireName: r'complete_address')
  String get completeAddress;

  /// The venue's coordinates (`lat,lng`) or its address: the target for the phone's maps app.
  @BuiltValueField(wireName: r'maps_query')
  String get mapsQuery;

  @BuiltValueField(wireName: r'starts_at')
  String get startsAt;

  @BuiltValueField(wireName: r'ends_at')
  String get endsAt;

  /// When the drive was announced.
  @BuiltValueField(wireName: r'posted_at')
  String get postedAt;

  /// The hosting facility.
  @BuiltValueField(wireName: r'host_name')
  String get hostName;

  /// The hosting facility's uploaded logo URL, or null when none is available.
  @BuiltValueField(wireName: r'host_logo_url')
  String? get hostLogoUrl;

  /// Up to two capitals from the host's name, to draw when it has no logo or the file will not load.
  @BuiltValueField(wireName: r'host_initials')
  String get hostInitials;

  /// The drive's cover photo URL, or null when the host added none.
  @BuiltValueField(wireName: r'banner_url')
  String? get bannerUrl;

  /// Partner facilities that accepted.
  @BuiltValueField(wireName: r'partners')
  BuiltList<String> get partners;

  /// Named organizations, no account.
  @BuiltValueField(wireName: r'organization_partners')
  BuiltList<String> get organizationPartners;

  /// `Upcoming` or `Ongoing`; a finished drive is not listed.
  @BuiltValueField(wireName: r'phase')
  String get phase;

  /// Whether this donor is on the list for the drive.
  @BuiltValueField(wireName: r'willing')
  bool get willing;

  /// Whether this donor can mark themselves willing now.
  @BuiltValueField(wireName: r'can_vote')
  bool get canVote;

  /// Why not, in words for the donor, when they cannot vote.
  @BuiltValueField(wireName: r'vote_blocked_reason')
  String? get voteBlockedReason;

  /// Facebook's share dialog with the public drive URL in its `u` parameter. Null when the host is inactive.
  @BuiltValueField(wireName: r'share_url')
  String? get shareUrl;

  DriveResource._();

  factory DriveResource([void updates(DriveResourceBuilder b)]) = _$DriveResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DriveResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DriveResource> get serializer => _$DriveResourceSerializer();
}

class _$DriveResourceSerializer implements PrimitiveSerializer<DriveResource> {
  @override
  final Iterable<Type> types = const [DriveResource, _$DriveResource];

  @override
  final String wireName = r'DriveResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DriveResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'venue_name';
    yield serializers.serialize(
      object.venueName,
      specifiedType: const FullType(String),
    );
    yield r'complete_address';
    yield serializers.serialize(
      object.completeAddress,
      specifiedType: const FullType(String),
    );
    yield r'maps_query';
    yield serializers.serialize(
      object.mapsQuery,
      specifiedType: const FullType(String),
    );
    yield r'starts_at';
    yield serializers.serialize(
      object.startsAt,
      specifiedType: const FullType(String),
    );
    yield r'ends_at';
    yield serializers.serialize(
      object.endsAt,
      specifiedType: const FullType(String),
    );
    yield r'posted_at';
    yield serializers.serialize(
      object.postedAt,
      specifiedType: const FullType(String),
    );
    yield r'host_name';
    yield serializers.serialize(
      object.hostName,
      specifiedType: const FullType(String),
    );
    yield r'host_logo_url';
    yield object.hostLogoUrl == null ? null : serializers.serialize(
      object.hostLogoUrl,
      specifiedType: const FullType.nullable(String),
    );
    yield r'host_initials';
    yield serializers.serialize(
      object.hostInitials,
      specifiedType: const FullType(String),
    );
    yield r'banner_url';
    yield object.bannerUrl == null ? null : serializers.serialize(
      object.bannerUrl,
      specifiedType: const FullType.nullable(String),
    );
    yield r'partners';
    yield serializers.serialize(
      object.partners,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'organization_partners';
    yield serializers.serialize(
      object.organizationPartners,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'phase';
    yield serializers.serialize(
      object.phase,
      specifiedType: const FullType(String),
    );
    yield r'willing';
    yield serializers.serialize(
      object.willing,
      specifiedType: const FullType(bool),
    );
    yield r'can_vote';
    yield serializers.serialize(
      object.canVote,
      specifiedType: const FullType(bool),
    );
    yield r'vote_blocked_reason';
    yield object.voteBlockedReason == null ? null : serializers.serialize(
      object.voteBlockedReason,
      specifiedType: const FullType.nullable(String),
    );
    yield r'share_url';
    yield object.shareUrl == null ? null : serializers.serialize(
      object.shareUrl,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DriveResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DriveResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'venue_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.venueName = valueDes;
          break;
        case r'complete_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.completeAddress = valueDes;
          break;
        case r'maps_query':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mapsQuery = valueDes;
          break;
        case r'starts_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startsAt = valueDes;
          break;
        case r'ends_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endsAt = valueDes;
          break;
        case r'posted_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.postedAt = valueDes;
          break;
        case r'host_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hostName = valueDes;
          break;
        case r'host_logo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.hostLogoUrl = valueDes;
          break;
        case r'host_initials':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hostInitials = valueDes;
          break;
        case r'banner_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bannerUrl = valueDes;
          break;
        case r'partners':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.partners.replace(valueDes);
          break;
        case r'organization_partners':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.organizationPartners.replace(valueDes);
          break;
        case r'phase':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phase = valueDes;
          break;
        case r'willing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.willing = valueDes;
          break;
        case r'can_vote':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canVote = valueDes;
          break;
        case r'vote_blocked_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.voteBlockedReason = valueDes;
          break;
        case r'share_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shareUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DriveResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DriveResourceBuilder();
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


