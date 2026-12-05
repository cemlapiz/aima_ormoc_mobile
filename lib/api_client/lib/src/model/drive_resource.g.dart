// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drive_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DriveResource extends DriveResource {
  @override
  final int id;
  @override
  final String venueName;
  @override
  final String completeAddress;
  @override
  final String mapsQuery;
  @override
  final String startsAt;
  @override
  final String endsAt;
  @override
  final String postedAt;
  @override
  final String hostName;
  @override
  final String? hostLogoUrl;
  @override
  final String hostInitials;
  @override
  final String? bannerUrl;
  @override
  final BuiltList<String> partners;
  @override
  final BuiltList<String> organizationPartners;
  @override
  final String phase;
  @override
  final bool willing;
  @override
  final bool canVote;
  @override
  final String? voteBlockedReason;
  @override
  final String? shareUrl;

  factory _$DriveResource([void Function(DriveResourceBuilder)? updates]) =>
      (DriveResourceBuilder()..update(updates))._build();

  _$DriveResource._({
    required this.id,
    required this.venueName,
    required this.completeAddress,
    required this.mapsQuery,
    required this.startsAt,
    required this.endsAt,
    required this.postedAt,
    required this.hostName,
    this.hostLogoUrl,
    required this.hostInitials,
    this.bannerUrl,
    required this.partners,
    required this.organizationPartners,
    required this.phase,
    required this.willing,
    required this.canVote,
    this.voteBlockedReason,
    this.shareUrl,
  }) : super._();
  @override
  DriveResource rebuild(void Function(DriveResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DriveResourceBuilder toBuilder() => DriveResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DriveResource &&
        id == other.id &&
        venueName == other.venueName &&
        completeAddress == other.completeAddress &&
        mapsQuery == other.mapsQuery &&
        startsAt == other.startsAt &&
        endsAt == other.endsAt &&
        postedAt == other.postedAt &&
        hostName == other.hostName &&
        hostLogoUrl == other.hostLogoUrl &&
        hostInitials == other.hostInitials &&
        bannerUrl == other.bannerUrl &&
        partners == other.partners &&
        organizationPartners == other.organizationPartners &&
        phase == other.phase &&
        willing == other.willing &&
        canVote == other.canVote &&
        voteBlockedReason == other.voteBlockedReason &&
        shareUrl == other.shareUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, venueName.hashCode);
    _$hash = $jc(_$hash, completeAddress.hashCode);
    _$hash = $jc(_$hash, mapsQuery.hashCode);
    _$hash = $jc(_$hash, startsAt.hashCode);
    _$hash = $jc(_$hash, endsAt.hashCode);
    _$hash = $jc(_$hash, postedAt.hashCode);
    _$hash = $jc(_$hash, hostName.hashCode);
    _$hash = $jc(_$hash, hostLogoUrl.hashCode);
    _$hash = $jc(_$hash, hostInitials.hashCode);
    _$hash = $jc(_$hash, bannerUrl.hashCode);
    _$hash = $jc(_$hash, partners.hashCode);
    _$hash = $jc(_$hash, organizationPartners.hashCode);
    _$hash = $jc(_$hash, phase.hashCode);
    _$hash = $jc(_$hash, willing.hashCode);
    _$hash = $jc(_$hash, canVote.hashCode);
    _$hash = $jc(_$hash, voteBlockedReason.hashCode);
    _$hash = $jc(_$hash, shareUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DriveResource')
          ..add('id', id)
          ..add('venueName', venueName)
          ..add('completeAddress', completeAddress)
          ..add('mapsQuery', mapsQuery)
          ..add('startsAt', startsAt)
          ..add('endsAt', endsAt)
          ..add('postedAt', postedAt)
          ..add('hostName', hostName)
          ..add('hostLogoUrl', hostLogoUrl)
          ..add('hostInitials', hostInitials)
          ..add('bannerUrl', bannerUrl)
          ..add('partners', partners)
          ..add('organizationPartners', organizationPartners)
          ..add('phase', phase)
          ..add('willing', willing)
          ..add('canVote', canVote)
          ..add('voteBlockedReason', voteBlockedReason)
          ..add('shareUrl', shareUrl))
        .toString();
  }
}

class DriveResourceBuilder
    implements Builder<DriveResource, DriveResourceBuilder> {
  _$DriveResource? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _venueName;
  String? get venueName => _$this._venueName;
  set venueName(String? venueName) => _$this._venueName = venueName;

  String? _completeAddress;
  String? get completeAddress => _$this._completeAddress;
  set completeAddress(String? completeAddress) =>
      _$this._completeAddress = completeAddress;

  String? _mapsQuery;
  String? get mapsQuery => _$this._mapsQuery;
  set mapsQuery(String? mapsQuery) => _$this._mapsQuery = mapsQuery;

  String? _startsAt;
  String? get startsAt => _$this._startsAt;
  set startsAt(String? startsAt) => _$this._startsAt = startsAt;

  String? _endsAt;
  String? get endsAt => _$this._endsAt;
  set endsAt(String? endsAt) => _$this._endsAt = endsAt;

  String? _postedAt;
  String? get postedAt => _$this._postedAt;
  set postedAt(String? postedAt) => _$this._postedAt = postedAt;

  String? _hostName;
  String? get hostName => _$this._hostName;
  set hostName(String? hostName) => _$this._hostName = hostName;

  String? _hostLogoUrl;
  String? get hostLogoUrl => _$this._hostLogoUrl;
  set hostLogoUrl(String? hostLogoUrl) => _$this._hostLogoUrl = hostLogoUrl;

  String? _hostInitials;
  String? get hostInitials => _$this._hostInitials;
  set hostInitials(String? hostInitials) => _$this._hostInitials = hostInitials;

  String? _bannerUrl;
  String? get bannerUrl => _$this._bannerUrl;
  set bannerUrl(String? bannerUrl) => _$this._bannerUrl = bannerUrl;

  ListBuilder<String>? _partners;
  ListBuilder<String> get partners =>
      _$this._partners ??= ListBuilder<String>();
  set partners(ListBuilder<String>? partners) => _$this._partners = partners;

  ListBuilder<String>? _organizationPartners;
  ListBuilder<String> get organizationPartners =>
      _$this._organizationPartners ??= ListBuilder<String>();
  set organizationPartners(ListBuilder<String>? organizationPartners) =>
      _$this._organizationPartners = organizationPartners;

  String? _phase;
  String? get phase => _$this._phase;
  set phase(String? phase) => _$this._phase = phase;

  bool? _willing;
  bool? get willing => _$this._willing;
  set willing(bool? willing) => _$this._willing = willing;

  bool? _canVote;
  bool? get canVote => _$this._canVote;
  set canVote(bool? canVote) => _$this._canVote = canVote;

  String? _voteBlockedReason;
  String? get voteBlockedReason => _$this._voteBlockedReason;
  set voteBlockedReason(String? voteBlockedReason) =>
      _$this._voteBlockedReason = voteBlockedReason;

  String? _shareUrl;
  String? get shareUrl => _$this._shareUrl;
  set shareUrl(String? shareUrl) => _$this._shareUrl = shareUrl;

  DriveResourceBuilder() {
    DriveResource._defaults(this);
  }

  DriveResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _venueName = $v.venueName;
      _completeAddress = $v.completeAddress;
      _mapsQuery = $v.mapsQuery;
      _startsAt = $v.startsAt;
      _endsAt = $v.endsAt;
      _postedAt = $v.postedAt;
      _hostName = $v.hostName;
      _hostLogoUrl = $v.hostLogoUrl;
      _hostInitials = $v.hostInitials;
      _bannerUrl = $v.bannerUrl;
      _partners = $v.partners.toBuilder();
      _organizationPartners = $v.organizationPartners.toBuilder();
      _phase = $v.phase;
      _willing = $v.willing;
      _canVote = $v.canVote;
      _voteBlockedReason = $v.voteBlockedReason;
      _shareUrl = $v.shareUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DriveResource other) {
    _$v = other as _$DriveResource;
  }

  @override
  void update(void Function(DriveResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DriveResource build() => _build();

  _$DriveResource _build() {
    _$DriveResource _$result;
    try {
      _$result =
          _$v ??
          _$DriveResource._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'DriveResource',
              'id',
            ),
            venueName: BuiltValueNullFieldError.checkNotNull(
              venueName,
              r'DriveResource',
              'venueName',
            ),
            completeAddress: BuiltValueNullFieldError.checkNotNull(
              completeAddress,
              r'DriveResource',
              'completeAddress',
            ),
            mapsQuery: BuiltValueNullFieldError.checkNotNull(
              mapsQuery,
              r'DriveResource',
              'mapsQuery',
            ),
            startsAt: BuiltValueNullFieldError.checkNotNull(
              startsAt,
              r'DriveResource',
              'startsAt',
            ),
            endsAt: BuiltValueNullFieldError.checkNotNull(
              endsAt,
              r'DriveResource',
              'endsAt',
            ),
            postedAt: BuiltValueNullFieldError.checkNotNull(
              postedAt,
              r'DriveResource',
              'postedAt',
            ),
            hostName: BuiltValueNullFieldError.checkNotNull(
              hostName,
              r'DriveResource',
              'hostName',
            ),
            hostLogoUrl: hostLogoUrl,
            hostInitials: BuiltValueNullFieldError.checkNotNull(
              hostInitials,
              r'DriveResource',
              'hostInitials',
            ),
            bannerUrl: bannerUrl,
            partners: partners.build(),
            organizationPartners: organizationPartners.build(),
            phase: BuiltValueNullFieldError.checkNotNull(
              phase,
              r'DriveResource',
              'phase',
            ),
            willing: BuiltValueNullFieldError.checkNotNull(
              willing,
              r'DriveResource',
              'willing',
            ),
            canVote: BuiltValueNullFieldError.checkNotNull(
              canVote,
              r'DriveResource',
              'canVote',
            ),
            voteBlockedReason: voteBlockedReason,
            shareUrl: shareUrl,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'partners';
        partners.build();
        _$failedField = 'organizationPartners';
        organizationPartners.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DriveResource',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
