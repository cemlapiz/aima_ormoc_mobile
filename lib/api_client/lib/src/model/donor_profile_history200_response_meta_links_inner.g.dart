// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_profile_history200_response_meta_links_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorProfileHistory200ResponseMetaLinksInner
    extends DonorProfileHistory200ResponseMetaLinksInner {
  @override
  final String? url;
  @override
  final String label;
  @override
  final bool active;

  factory _$DonorProfileHistory200ResponseMetaLinksInner([
    void Function(DonorProfileHistory200ResponseMetaLinksInnerBuilder)? updates,
  ]) => (DonorProfileHistory200ResponseMetaLinksInnerBuilder()..update(updates))
      ._build();

  _$DonorProfileHistory200ResponseMetaLinksInner._({
    this.url,
    required this.label,
    required this.active,
  }) : super._();
  @override
  DonorProfileHistory200ResponseMetaLinksInner rebuild(
    void Function(DonorProfileHistory200ResponseMetaLinksInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorProfileHistory200ResponseMetaLinksInnerBuilder toBuilder() =>
      DonorProfileHistory200ResponseMetaLinksInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorProfileHistory200ResponseMetaLinksInner &&
        url == other.url &&
        label == other.label &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'DonorProfileHistory200ResponseMetaLinksInner',
          )
          ..add('url', url)
          ..add('label', label)
          ..add('active', active))
        .toString();
  }
}

class DonorProfileHistory200ResponseMetaLinksInnerBuilder
    implements
        Builder<
          DonorProfileHistory200ResponseMetaLinksInner,
          DonorProfileHistory200ResponseMetaLinksInnerBuilder
        > {
  _$DonorProfileHistory200ResponseMetaLinksInner? _$v;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  DonorProfileHistory200ResponseMetaLinksInnerBuilder() {
    DonorProfileHistory200ResponseMetaLinksInner._defaults(this);
  }

  DonorProfileHistory200ResponseMetaLinksInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _url = $v.url;
      _label = $v.label;
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorProfileHistory200ResponseMetaLinksInner other) {
    _$v = other as _$DonorProfileHistory200ResponseMetaLinksInner;
  }

  @override
  void update(
    void Function(DonorProfileHistory200ResponseMetaLinksInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorProfileHistory200ResponseMetaLinksInner build() => _build();

  _$DonorProfileHistory200ResponseMetaLinksInner _build() {
    final _$result =
        _$v ??
        _$DonorProfileHistory200ResponseMetaLinksInner._(
          url: url,
          label: BuiltValueNullFieldError.checkNotNull(
            label,
            r'DonorProfileHistory200ResponseMetaLinksInner',
            'label',
          ),
          active: BuiltValueNullFieldError.checkNotNull(
            active,
            r'DonorProfileHistory200ResponseMetaLinksInner',
            'active',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
