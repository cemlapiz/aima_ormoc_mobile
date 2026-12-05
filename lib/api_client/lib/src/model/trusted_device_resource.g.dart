// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trusted_device_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TrustedDeviceResource extends TrustedDeviceResource {
  @override
  final String id;
  @override
  final String label;
  @override
  final String platform;
  @override
  final bool isCurrentDevice;
  @override
  final String lastUsed;

  factory _$TrustedDeviceResource([
    void Function(TrustedDeviceResourceBuilder)? updates,
  ]) => (TrustedDeviceResourceBuilder()..update(updates))._build();

  _$TrustedDeviceResource._({
    required this.id,
    required this.label,
    required this.platform,
    required this.isCurrentDevice,
    required this.lastUsed,
  }) : super._();
  @override
  TrustedDeviceResource rebuild(
    void Function(TrustedDeviceResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TrustedDeviceResourceBuilder toBuilder() =>
      TrustedDeviceResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TrustedDeviceResource &&
        id == other.id &&
        label == other.label &&
        platform == other.platform &&
        isCurrentDevice == other.isCurrentDevice &&
        lastUsed == other.lastUsed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, isCurrentDevice.hashCode);
    _$hash = $jc(_$hash, lastUsed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TrustedDeviceResource')
          ..add('id', id)
          ..add('label', label)
          ..add('platform', platform)
          ..add('isCurrentDevice', isCurrentDevice)
          ..add('lastUsed', lastUsed))
        .toString();
  }
}

class TrustedDeviceResourceBuilder
    implements Builder<TrustedDeviceResource, TrustedDeviceResourceBuilder> {
  _$TrustedDeviceResource? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _platform;
  String? get platform => _$this._platform;
  set platform(String? platform) => _$this._platform = platform;

  bool? _isCurrentDevice;
  bool? get isCurrentDevice => _$this._isCurrentDevice;
  set isCurrentDevice(bool? isCurrentDevice) =>
      _$this._isCurrentDevice = isCurrentDevice;

  String? _lastUsed;
  String? get lastUsed => _$this._lastUsed;
  set lastUsed(String? lastUsed) => _$this._lastUsed = lastUsed;

  TrustedDeviceResourceBuilder() {
    TrustedDeviceResource._defaults(this);
  }

  TrustedDeviceResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _label = $v.label;
      _platform = $v.platform;
      _isCurrentDevice = $v.isCurrentDevice;
      _lastUsed = $v.lastUsed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TrustedDeviceResource other) {
    _$v = other as _$TrustedDeviceResource;
  }

  @override
  void update(void Function(TrustedDeviceResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TrustedDeviceResource build() => _build();

  _$TrustedDeviceResource _build() {
    final _$result =
        _$v ??
        _$TrustedDeviceResource._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'TrustedDeviceResource',
            'id',
          ),
          label: BuiltValueNullFieldError.checkNotNull(
            label,
            r'TrustedDeviceResource',
            'label',
          ),
          platform: BuiltValueNullFieldError.checkNotNull(
            platform,
            r'TrustedDeviceResource',
            'platform',
          ),
          isCurrentDevice: BuiltValueNullFieldError.checkNotNull(
            isCurrentDevice,
            r'TrustedDeviceResource',
            'isCurrentDevice',
          ),
          lastUsed: BuiltValueNullFieldError.checkNotNull(
            lastUsed,
            r'TrustedDeviceResource',
            'lastUsed',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
