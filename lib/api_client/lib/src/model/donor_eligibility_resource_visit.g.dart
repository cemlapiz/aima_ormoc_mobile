// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_eligibility_resource_visit.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorEligibilityResourceVisit extends DonorEligibilityResourceVisit {
  @override
  final String title;
  @override
  final String siteName;
  @override
  final String message;

  factory _$DonorEligibilityResourceVisit([
    void Function(DonorEligibilityResourceVisitBuilder)? updates,
  ]) => (DonorEligibilityResourceVisitBuilder()..update(updates))._build();

  _$DonorEligibilityResourceVisit._({
    required this.title,
    required this.siteName,
    required this.message,
  }) : super._();
  @override
  DonorEligibilityResourceVisit rebuild(
    void Function(DonorEligibilityResourceVisitBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorEligibilityResourceVisitBuilder toBuilder() =>
      DonorEligibilityResourceVisitBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorEligibilityResourceVisit &&
        title == other.title &&
        siteName == other.siteName &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, siteName.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorEligibilityResourceVisit')
          ..add('title', title)
          ..add('siteName', siteName)
          ..add('message', message))
        .toString();
  }
}

class DonorEligibilityResourceVisitBuilder
    implements
        Builder<
          DonorEligibilityResourceVisit,
          DonorEligibilityResourceVisitBuilder
        > {
  _$DonorEligibilityResourceVisit? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _siteName;
  String? get siteName => _$this._siteName;
  set siteName(String? siteName) => _$this._siteName = siteName;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  DonorEligibilityResourceVisitBuilder() {
    DonorEligibilityResourceVisit._defaults(this);
  }

  DonorEligibilityResourceVisitBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _siteName = $v.siteName;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorEligibilityResourceVisit other) {
    _$v = other as _$DonorEligibilityResourceVisit;
  }

  @override
  void update(void Function(DonorEligibilityResourceVisitBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorEligibilityResourceVisit build() => _build();

  _$DonorEligibilityResourceVisit _build() {
    final _$result =
        _$v ??
        _$DonorEligibilityResourceVisit._(
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'DonorEligibilityResourceVisit',
            'title',
          ),
          siteName: BuiltValueNullFieldError.checkNotNull(
            siteName,
            r'DonorEligibilityResourceVisit',
            'siteName',
          ),
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'DonorEligibilityResourceVisit',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
