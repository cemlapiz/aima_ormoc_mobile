// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_resource_scarcity_groups_inner_components_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FacilityResourceScarcityGroupsInnerComponentsInner
    extends FacilityResourceScarcityGroupsInnerComponentsInner {
  @override
  final String component;
  @override
  final int? units;
  @override
  final String text;
  @override
  final bool critical;
  @override
  final bool alert;

  factory _$FacilityResourceScarcityGroupsInnerComponentsInner([
    void Function(FacilityResourceScarcityGroupsInnerComponentsInnerBuilder)?
    updates,
  ]) =>
      (FacilityResourceScarcityGroupsInnerComponentsInnerBuilder()
            ..update(updates))
          ._build();

  _$FacilityResourceScarcityGroupsInnerComponentsInner._({
    required this.component,
    this.units,
    required this.text,
    required this.critical,
    required this.alert,
  }) : super._();
  @override
  FacilityResourceScarcityGroupsInnerComponentsInner rebuild(
    void Function(FacilityResourceScarcityGroupsInnerComponentsInnerBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FacilityResourceScarcityGroupsInnerComponentsInnerBuilder toBuilder() =>
      FacilityResourceScarcityGroupsInnerComponentsInnerBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FacilityResourceScarcityGroupsInnerComponentsInner &&
        component == other.component &&
        units == other.units &&
        text == other.text &&
        critical == other.critical &&
        alert == other.alert;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, component.hashCode);
    _$hash = $jc(_$hash, units.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, critical.hashCode);
    _$hash = $jc(_$hash, alert.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'FacilityResourceScarcityGroupsInnerComponentsInner',
          )
          ..add('component', component)
          ..add('units', units)
          ..add('text', text)
          ..add('critical', critical)
          ..add('alert', alert))
        .toString();
  }
}

class FacilityResourceScarcityGroupsInnerComponentsInnerBuilder
    implements
        Builder<
          FacilityResourceScarcityGroupsInnerComponentsInner,
          FacilityResourceScarcityGroupsInnerComponentsInnerBuilder
        > {
  _$FacilityResourceScarcityGroupsInnerComponentsInner? _$v;

  String? _component;
  String? get component => _$this._component;
  set component(String? component) => _$this._component = component;

  int? _units;
  int? get units => _$this._units;
  set units(int? units) => _$this._units = units;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  bool? _critical;
  bool? get critical => _$this._critical;
  set critical(bool? critical) => _$this._critical = critical;

  bool? _alert;
  bool? get alert => _$this._alert;
  set alert(bool? alert) => _$this._alert = alert;

  FacilityResourceScarcityGroupsInnerComponentsInnerBuilder() {
    FacilityResourceScarcityGroupsInnerComponentsInner._defaults(this);
  }

  FacilityResourceScarcityGroupsInnerComponentsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _component = $v.component;
      _units = $v.units;
      _text = $v.text;
      _critical = $v.critical;
      _alert = $v.alert;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FacilityResourceScarcityGroupsInnerComponentsInner other) {
    _$v = other as _$FacilityResourceScarcityGroupsInnerComponentsInner;
  }

  @override
  void update(
    void Function(FacilityResourceScarcityGroupsInnerComponentsInnerBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  FacilityResourceScarcityGroupsInnerComponentsInner build() => _build();

  _$FacilityResourceScarcityGroupsInnerComponentsInner _build() {
    final _$result =
        _$v ??
        _$FacilityResourceScarcityGroupsInnerComponentsInner._(
          component: BuiltValueNullFieldError.checkNotNull(
            component,
            r'FacilityResourceScarcityGroupsInnerComponentsInner',
            'component',
          ),
          units: units,
          text: BuiltValueNullFieldError.checkNotNull(
            text,
            r'FacilityResourceScarcityGroupsInnerComponentsInner',
            'text',
          ),
          critical: BuiltValueNullFieldError.checkNotNull(
            critical,
            r'FacilityResourceScarcityGroupsInnerComponentsInner',
            'critical',
          ),
          alert: BuiltValueNullFieldError.checkNotNull(
            alert,
            r'FacilityResourceScarcityGroupsInnerComponentsInner',
            'alert',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
