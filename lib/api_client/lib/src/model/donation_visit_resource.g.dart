// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_visit_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonationVisitResource extends DonationVisitResource {
  @override
  final String id;
  @override
  final String facilityName;
  @override
  final String donationDate;
  @override
  final String startedAt;
  @override
  final String? endedAt;
  @override
  final String status;
  @override
  final String statusLabel;
  @override
  final String? outcome;
  @override
  final String source_;
  @override
  final String? bloodGroup;
  @override
  final BuiltList<CurrentVisitResourceStagesInner> stages;

  factory _$DonationVisitResource([
    void Function(DonationVisitResourceBuilder)? updates,
  ]) => (DonationVisitResourceBuilder()..update(updates))._build();

  _$DonationVisitResource._({
    required this.id,
    required this.facilityName,
    required this.donationDate,
    required this.startedAt,
    this.endedAt,
    required this.status,
    required this.statusLabel,
    this.outcome,
    required this.source_,
    this.bloodGroup,
    required this.stages,
  }) : super._();
  @override
  DonationVisitResource rebuild(
    void Function(DonationVisitResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonationVisitResourceBuilder toBuilder() =>
      DonationVisitResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonationVisitResource &&
        id == other.id &&
        facilityName == other.facilityName &&
        donationDate == other.donationDate &&
        startedAt == other.startedAt &&
        endedAt == other.endedAt &&
        status == other.status &&
        statusLabel == other.statusLabel &&
        outcome == other.outcome &&
        source_ == other.source_ &&
        bloodGroup == other.bloodGroup &&
        stages == other.stages;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, facilityName.hashCode);
    _$hash = $jc(_$hash, donationDate.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, endedAt.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, statusLabel.hashCode);
    _$hash = $jc(_$hash, outcome.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, bloodGroup.hashCode);
    _$hash = $jc(_$hash, stages.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonationVisitResource')
          ..add('id', id)
          ..add('facilityName', facilityName)
          ..add('donationDate', donationDate)
          ..add('startedAt', startedAt)
          ..add('endedAt', endedAt)
          ..add('status', status)
          ..add('statusLabel', statusLabel)
          ..add('outcome', outcome)
          ..add('source_', source_)
          ..add('bloodGroup', bloodGroup)
          ..add('stages', stages))
        .toString();
  }
}

class DonationVisitResourceBuilder
    implements Builder<DonationVisitResource, DonationVisitResourceBuilder> {
  _$DonationVisitResource? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _facilityName;
  String? get facilityName => _$this._facilityName;
  set facilityName(String? facilityName) => _$this._facilityName = facilityName;

  String? _donationDate;
  String? get donationDate => _$this._donationDate;
  set donationDate(String? donationDate) => _$this._donationDate = donationDate;

  String? _startedAt;
  String? get startedAt => _$this._startedAt;
  set startedAt(String? startedAt) => _$this._startedAt = startedAt;

  String? _endedAt;
  String? get endedAt => _$this._endedAt;
  set endedAt(String? endedAt) => _$this._endedAt = endedAt;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _statusLabel;
  String? get statusLabel => _$this._statusLabel;
  set statusLabel(String? statusLabel) => _$this._statusLabel = statusLabel;

  String? _outcome;
  String? get outcome => _$this._outcome;
  set outcome(String? outcome) => _$this._outcome = outcome;

  String? _source_;
  String? get source_ => _$this._source_;
  set source_(String? source_) => _$this._source_ = source_;

  String? _bloodGroup;
  String? get bloodGroup => _$this._bloodGroup;
  set bloodGroup(String? bloodGroup) => _$this._bloodGroup = bloodGroup;

  ListBuilder<CurrentVisitResourceStagesInner>? _stages;
  ListBuilder<CurrentVisitResourceStagesInner> get stages =>
      _$this._stages ??= ListBuilder<CurrentVisitResourceStagesInner>();
  set stages(ListBuilder<CurrentVisitResourceStagesInner>? stages) =>
      _$this._stages = stages;

  DonationVisitResourceBuilder() {
    DonationVisitResource._defaults(this);
  }

  DonationVisitResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _facilityName = $v.facilityName;
      _donationDate = $v.donationDate;
      _startedAt = $v.startedAt;
      _endedAt = $v.endedAt;
      _status = $v.status;
      _statusLabel = $v.statusLabel;
      _outcome = $v.outcome;
      _source_ = $v.source_;
      _bloodGroup = $v.bloodGroup;
      _stages = $v.stages.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonationVisitResource other) {
    _$v = other as _$DonationVisitResource;
  }

  @override
  void update(void Function(DonationVisitResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonationVisitResource build() => _build();

  _$DonationVisitResource _build() {
    _$DonationVisitResource _$result;
    try {
      _$result =
          _$v ??
          _$DonationVisitResource._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'DonationVisitResource',
              'id',
            ),
            facilityName: BuiltValueNullFieldError.checkNotNull(
              facilityName,
              r'DonationVisitResource',
              'facilityName',
            ),
            donationDate: BuiltValueNullFieldError.checkNotNull(
              donationDate,
              r'DonationVisitResource',
              'donationDate',
            ),
            startedAt: BuiltValueNullFieldError.checkNotNull(
              startedAt,
              r'DonationVisitResource',
              'startedAt',
            ),
            endedAt: endedAt,
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'DonationVisitResource',
              'status',
            ),
            statusLabel: BuiltValueNullFieldError.checkNotNull(
              statusLabel,
              r'DonationVisitResource',
              'statusLabel',
            ),
            outcome: outcome,
            source_: BuiltValueNullFieldError.checkNotNull(
              source_,
              r'DonationVisitResource',
              'source_',
            ),
            bloodGroup: bloodGroup,
            stages: stages.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'stages';
        stages.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonationVisitResource',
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
