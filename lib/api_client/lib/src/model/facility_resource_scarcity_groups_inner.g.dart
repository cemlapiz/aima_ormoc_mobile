// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_resource_scarcity_groups_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FacilityResourceScarcityGroupsInner
    extends FacilityResourceScarcityGroupsInner {
  @override
  final String bloodType;
  @override
  final bool critical;
  @override
  final BuiltList<FacilityResourceScarcityGroupsInnerComponentsInner>
  components;

  factory _$FacilityResourceScarcityGroupsInner([
    void Function(FacilityResourceScarcityGroupsInnerBuilder)? updates,
  ]) =>
      (FacilityResourceScarcityGroupsInnerBuilder()..update(updates))._build();

  _$FacilityResourceScarcityGroupsInner._({
    required this.bloodType,
    required this.critical,
    required this.components,
  }) : super._();
  @override
  FacilityResourceScarcityGroupsInner rebuild(
    void Function(FacilityResourceScarcityGroupsInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FacilityResourceScarcityGroupsInnerBuilder toBuilder() =>
      FacilityResourceScarcityGroupsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FacilityResourceScarcityGroupsInner &&
        bloodType == other.bloodType &&
        critical == other.critical &&
        components == other.components;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bloodType.hashCode);
    _$hash = $jc(_$hash, critical.hashCode);
    _$hash = $jc(_$hash, components.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FacilityResourceScarcityGroupsInner')
          ..add('bloodType', bloodType)
          ..add('critical', critical)
          ..add('components', components))
        .toString();
  }
}

class FacilityResourceScarcityGroupsInnerBuilder
    implements
        Builder<
          FacilityResourceScarcityGroupsInner,
          FacilityResourceScarcityGroupsInnerBuilder
        > {
  _$FacilityResourceScarcityGroupsInner? _$v;

  String? _bloodType;
  String? get bloodType => _$this._bloodType;
  set bloodType(String? bloodType) => _$this._bloodType = bloodType;

  bool? _critical;
  bool? get critical => _$this._critical;
  set critical(bool? critical) => _$this._critical = critical;

  ListBuilder<FacilityResourceScarcityGroupsInnerComponentsInner>? _components;
  ListBuilder<FacilityResourceScarcityGroupsInnerComponentsInner>
  get components => _$this._components ??=
      ListBuilder<FacilityResourceScarcityGroupsInnerComponentsInner>();
  set components(
    ListBuilder<FacilityResourceScarcityGroupsInnerComponentsInner>? components,
  ) => _$this._components = components;

  FacilityResourceScarcityGroupsInnerBuilder() {
    FacilityResourceScarcityGroupsInner._defaults(this);
  }

  FacilityResourceScarcityGroupsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bloodType = $v.bloodType;
      _critical = $v.critical;
      _components = $v.components.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FacilityResourceScarcityGroupsInner other) {
    _$v = other as _$FacilityResourceScarcityGroupsInner;
  }

  @override
  void update(
    void Function(FacilityResourceScarcityGroupsInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  FacilityResourceScarcityGroupsInner build() => _build();

  _$FacilityResourceScarcityGroupsInner _build() {
    _$FacilityResourceScarcityGroupsInner _$result;
    try {
      _$result =
          _$v ??
          _$FacilityResourceScarcityGroupsInner._(
            bloodType: BuiltValueNullFieldError.checkNotNull(
              bloodType,
              r'FacilityResourceScarcityGroupsInner',
              'bloodType',
            ),
            critical: BuiltValueNullFieldError.checkNotNull(
              critical,
              r'FacilityResourceScarcityGroupsInner',
              'critical',
            ),
            components: components.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'components';
        components.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FacilityResourceScarcityGroupsInner',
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
