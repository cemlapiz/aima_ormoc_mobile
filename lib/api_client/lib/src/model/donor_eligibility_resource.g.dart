// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_eligibility_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorEligibilityResource extends DonorEligibilityResource {
  @override
  final String status;
  @override
  final String summary;
  @override
  final String? eligibleDate;
  @override
  final String deferral;
  @override
  final String? deferralStatus;
  @override
  final String? deferredUntil;
  @override
  final bool deferralEnded;
  @override
  final String? deferralFacility;
  @override
  final int? daysSinceDonation;
  @override
  final DonorEligibilityResourceVisit? visit;
  @override
  final DonorEligibilityResourceSuggestions? suggestions;
  @override
  final bool showDonationLocations;
  @override
  final BuiltList<DonorEligibilityResourceHelpInner> help;

  factory _$DonorEligibilityResource([
    void Function(DonorEligibilityResourceBuilder)? updates,
  ]) => (DonorEligibilityResourceBuilder()..update(updates))._build();

  _$DonorEligibilityResource._({
    required this.status,
    required this.summary,
    this.eligibleDate,
    required this.deferral,
    this.deferralStatus,
    this.deferredUntil,
    required this.deferralEnded,
    this.deferralFacility,
    this.daysSinceDonation,
    this.visit,
    this.suggestions,
    required this.showDonationLocations,
    required this.help,
  }) : super._();
  @override
  DonorEligibilityResource rebuild(
    void Function(DonorEligibilityResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorEligibilityResourceBuilder toBuilder() =>
      DonorEligibilityResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorEligibilityResource &&
        status == other.status &&
        summary == other.summary &&
        eligibleDate == other.eligibleDate &&
        deferral == other.deferral &&
        deferralStatus == other.deferralStatus &&
        deferredUntil == other.deferredUntil &&
        deferralEnded == other.deferralEnded &&
        deferralFacility == other.deferralFacility &&
        daysSinceDonation == other.daysSinceDonation &&
        visit == other.visit &&
        suggestions == other.suggestions &&
        showDonationLocations == other.showDonationLocations &&
        help == other.help;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, summary.hashCode);
    _$hash = $jc(_$hash, eligibleDate.hashCode);
    _$hash = $jc(_$hash, deferral.hashCode);
    _$hash = $jc(_$hash, deferralStatus.hashCode);
    _$hash = $jc(_$hash, deferredUntil.hashCode);
    _$hash = $jc(_$hash, deferralEnded.hashCode);
    _$hash = $jc(_$hash, deferralFacility.hashCode);
    _$hash = $jc(_$hash, daysSinceDonation.hashCode);
    _$hash = $jc(_$hash, visit.hashCode);
    _$hash = $jc(_$hash, suggestions.hashCode);
    _$hash = $jc(_$hash, showDonationLocations.hashCode);
    _$hash = $jc(_$hash, help.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorEligibilityResource')
          ..add('status', status)
          ..add('summary', summary)
          ..add('eligibleDate', eligibleDate)
          ..add('deferral', deferral)
          ..add('deferralStatus', deferralStatus)
          ..add('deferredUntil', deferredUntil)
          ..add('deferralEnded', deferralEnded)
          ..add('deferralFacility', deferralFacility)
          ..add('daysSinceDonation', daysSinceDonation)
          ..add('visit', visit)
          ..add('suggestions', suggestions)
          ..add('showDonationLocations', showDonationLocations)
          ..add('help', help))
        .toString();
  }
}

class DonorEligibilityResourceBuilder
    implements
        Builder<DonorEligibilityResource, DonorEligibilityResourceBuilder> {
  _$DonorEligibilityResource? _$v;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _summary;
  String? get summary => _$this._summary;
  set summary(String? summary) => _$this._summary = summary;

  String? _eligibleDate;
  String? get eligibleDate => _$this._eligibleDate;
  set eligibleDate(String? eligibleDate) => _$this._eligibleDate = eligibleDate;

  String? _deferral;
  String? get deferral => _$this._deferral;
  set deferral(String? deferral) => _$this._deferral = deferral;

  String? _deferralStatus;
  String? get deferralStatus => _$this._deferralStatus;
  set deferralStatus(String? deferralStatus) =>
      _$this._deferralStatus = deferralStatus;

  String? _deferredUntil;
  String? get deferredUntil => _$this._deferredUntil;
  set deferredUntil(String? deferredUntil) =>
      _$this._deferredUntil = deferredUntil;

  bool? _deferralEnded;
  bool? get deferralEnded => _$this._deferralEnded;
  set deferralEnded(bool? deferralEnded) =>
      _$this._deferralEnded = deferralEnded;

  String? _deferralFacility;
  String? get deferralFacility => _$this._deferralFacility;
  set deferralFacility(String? deferralFacility) =>
      _$this._deferralFacility = deferralFacility;

  int? _daysSinceDonation;
  int? get daysSinceDonation => _$this._daysSinceDonation;
  set daysSinceDonation(int? daysSinceDonation) =>
      _$this._daysSinceDonation = daysSinceDonation;

  DonorEligibilityResourceVisitBuilder? _visit;
  DonorEligibilityResourceVisitBuilder get visit =>
      _$this._visit ??= DonorEligibilityResourceVisitBuilder();
  set visit(DonorEligibilityResourceVisitBuilder? visit) =>
      _$this._visit = visit;

  DonorEligibilityResourceSuggestionsBuilder? _suggestions;
  DonorEligibilityResourceSuggestionsBuilder get suggestions =>
      _$this._suggestions ??= DonorEligibilityResourceSuggestionsBuilder();
  set suggestions(DonorEligibilityResourceSuggestionsBuilder? suggestions) =>
      _$this._suggestions = suggestions;

  bool? _showDonationLocations;
  bool? get showDonationLocations => _$this._showDonationLocations;
  set showDonationLocations(bool? showDonationLocations) =>
      _$this._showDonationLocations = showDonationLocations;

  ListBuilder<DonorEligibilityResourceHelpInner>? _help;
  ListBuilder<DonorEligibilityResourceHelpInner> get help =>
      _$this._help ??= ListBuilder<DonorEligibilityResourceHelpInner>();
  set help(ListBuilder<DonorEligibilityResourceHelpInner>? help) =>
      _$this._help = help;

  DonorEligibilityResourceBuilder() {
    DonorEligibilityResource._defaults(this);
  }

  DonorEligibilityResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _summary = $v.summary;
      _eligibleDate = $v.eligibleDate;
      _deferral = $v.deferral;
      _deferralStatus = $v.deferralStatus;
      _deferredUntil = $v.deferredUntil;
      _deferralEnded = $v.deferralEnded;
      _deferralFacility = $v.deferralFacility;
      _daysSinceDonation = $v.daysSinceDonation;
      _visit = $v.visit?.toBuilder();
      _suggestions = $v.suggestions?.toBuilder();
      _showDonationLocations = $v.showDonationLocations;
      _help = $v.help.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorEligibilityResource other) {
    _$v = other as _$DonorEligibilityResource;
  }

  @override
  void update(void Function(DonorEligibilityResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorEligibilityResource build() => _build();

  _$DonorEligibilityResource _build() {
    _$DonorEligibilityResource _$result;
    try {
      _$result =
          _$v ??
          _$DonorEligibilityResource._(
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'DonorEligibilityResource',
              'status',
            ),
            summary: BuiltValueNullFieldError.checkNotNull(
              summary,
              r'DonorEligibilityResource',
              'summary',
            ),
            eligibleDate: eligibleDate,
            deferral: BuiltValueNullFieldError.checkNotNull(
              deferral,
              r'DonorEligibilityResource',
              'deferral',
            ),
            deferralStatus: deferralStatus,
            deferredUntil: deferredUntil,
            deferralEnded: BuiltValueNullFieldError.checkNotNull(
              deferralEnded,
              r'DonorEligibilityResource',
              'deferralEnded',
            ),
            deferralFacility: deferralFacility,
            daysSinceDonation: daysSinceDonation,
            visit: _visit?.build(),
            suggestions: _suggestions?.build(),
            showDonationLocations: BuiltValueNullFieldError.checkNotNull(
              showDonationLocations,
              r'DonorEligibilityResource',
              'showDonationLocations',
            ),
            help: help.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'visit';
        _visit?.build();
        _$failedField = 'suggestions';
        _suggestions?.build();

        _$failedField = 'help';
        help.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonorEligibilityResource',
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
