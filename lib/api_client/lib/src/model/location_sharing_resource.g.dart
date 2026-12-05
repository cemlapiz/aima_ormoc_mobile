// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_sharing_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationSharingResource extends LocationSharingResource {
  @override
  final bool consented;

  factory _$LocationSharingResource([
    void Function(LocationSharingResourceBuilder)? updates,
  ]) => (LocationSharingResourceBuilder()..update(updates))._build();

  _$LocationSharingResource._({required this.consented}) : super._();
  @override
  LocationSharingResource rebuild(
    void Function(LocationSharingResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LocationSharingResourceBuilder toBuilder() =>
      LocationSharingResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationSharingResource && consented == other.consented;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, consented.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'LocationSharingResource',
    )..add('consented', consented)).toString();
  }
}

class LocationSharingResourceBuilder
    implements
        Builder<LocationSharingResource, LocationSharingResourceBuilder> {
  _$LocationSharingResource? _$v;

  bool? _consented;
  bool? get consented => _$this._consented;
  set consented(bool? consented) => _$this._consented = consented;

  LocationSharingResourceBuilder() {
    LocationSharingResource._defaults(this);
  }

  LocationSharingResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _consented = $v.consented;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationSharingResource other) {
    _$v = other as _$LocationSharingResource;
  }

  @override
  void update(void Function(LocationSharingResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationSharingResource build() => _build();

  _$LocationSharingResource _build() {
    final _$result =
        _$v ??
        _$LocationSharingResource._(
          consented: BuiltValueNullFieldError.checkNotNull(
            consented,
            r'LocationSharingResource',
            'consented',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
