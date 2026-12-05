// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_location_consent_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LiveLocationConsentResource extends LiveLocationConsentResource {
  @override
  final bool liveLocationConsented;
  @override
  final String message;

  factory _$LiveLocationConsentResource([
    void Function(LiveLocationConsentResourceBuilder)? updates,
  ]) => (LiveLocationConsentResourceBuilder()..update(updates))._build();

  _$LiveLocationConsentResource._({
    required this.liveLocationConsented,
    required this.message,
  }) : super._();
  @override
  LiveLocationConsentResource rebuild(
    void Function(LiveLocationConsentResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LiveLocationConsentResourceBuilder toBuilder() =>
      LiveLocationConsentResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LiveLocationConsentResource &&
        liveLocationConsented == other.liveLocationConsented &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, liveLocationConsented.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LiveLocationConsentResource')
          ..add('liveLocationConsented', liveLocationConsented)
          ..add('message', message))
        .toString();
  }
}

class LiveLocationConsentResourceBuilder
    implements
        Builder<
          LiveLocationConsentResource,
          LiveLocationConsentResourceBuilder
        > {
  _$LiveLocationConsentResource? _$v;

  bool? _liveLocationConsented;
  bool? get liveLocationConsented => _$this._liveLocationConsented;
  set liveLocationConsented(bool? liveLocationConsented) =>
      _$this._liveLocationConsented = liveLocationConsented;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  LiveLocationConsentResourceBuilder() {
    LiveLocationConsentResource._defaults(this);
  }

  LiveLocationConsentResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _liveLocationConsented = $v.liveLocationConsented;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LiveLocationConsentResource other) {
    _$v = other as _$LiveLocationConsentResource;
  }

  @override
  void update(void Function(LiveLocationConsentResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LiveLocationConsentResource build() => _build();

  _$LiveLocationConsentResource _build() {
    final _$result =
        _$v ??
        _$LiveLocationConsentResource._(
          liveLocationConsented: BuiltValueNullFieldError.checkNotNull(
            liveLocationConsented,
            r'LiveLocationConsentResource',
            'liveLocationConsented',
          ),
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'LiveLocationConsentResource',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
