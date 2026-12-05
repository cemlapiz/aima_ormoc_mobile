// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_resource_scarcity_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FacilityResourceScarcityInner extends FacilityResourceScarcityInner {
  @override
  final String label;
  @override
  final String text;
  @override
  final bool critical;
  @override
  final bool alert;

  factory _$FacilityResourceScarcityInner([
    void Function(FacilityResourceScarcityInnerBuilder)? updates,
  ]) => (FacilityResourceScarcityInnerBuilder()..update(updates))._build();

  _$FacilityResourceScarcityInner._({
    required this.label,
    required this.text,
    required this.critical,
    required this.alert,
  }) : super._();
  @override
  FacilityResourceScarcityInner rebuild(
    void Function(FacilityResourceScarcityInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FacilityResourceScarcityInnerBuilder toBuilder() =>
      FacilityResourceScarcityInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FacilityResourceScarcityInner &&
        label == other.label &&
        text == other.text &&
        critical == other.critical &&
        alert == other.alert;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, critical.hashCode);
    _$hash = $jc(_$hash, alert.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FacilityResourceScarcityInner')
          ..add('label', label)
          ..add('text', text)
          ..add('critical', critical)
          ..add('alert', alert))
        .toString();
  }
}

class FacilityResourceScarcityInnerBuilder
    implements
        Builder<
          FacilityResourceScarcityInner,
          FacilityResourceScarcityInnerBuilder
        > {
  _$FacilityResourceScarcityInner? _$v;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  bool? _critical;
  bool? get critical => _$this._critical;
  set critical(bool? critical) => _$this._critical = critical;

  bool? _alert;
  bool? get alert => _$this._alert;
  set alert(bool? alert) => _$this._alert = alert;

  FacilityResourceScarcityInnerBuilder() {
    FacilityResourceScarcityInner._defaults(this);
  }

  FacilityResourceScarcityInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _label = $v.label;
      _text = $v.text;
      _critical = $v.critical;
      _alert = $v.alert;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FacilityResourceScarcityInner other) {
    _$v = other as _$FacilityResourceScarcityInner;
  }

  @override
  void update(void Function(FacilityResourceScarcityInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FacilityResourceScarcityInner build() => _build();

  _$FacilityResourceScarcityInner _build() {
    final _$result =
        _$v ??
        _$FacilityResourceScarcityInner._(
          label: BuiltValueNullFieldError.checkNotNull(
            label,
            r'FacilityResourceScarcityInner',
            'label',
          ),
          text: BuiltValueNullFieldError.checkNotNull(
            text,
            r'FacilityResourceScarcityInner',
            'text',
          ),
          critical: BuiltValueNullFieldError.checkNotNull(
            critical,
            r'FacilityResourceScarcityInner',
            'critical',
          ),
          alert: BuiltValueNullFieldError.checkNotNull(
            alert,
            r'FacilityResourceScarcityInner',
            'alert',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
