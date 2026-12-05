// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deactivate_donor_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeactivateDonorRequest extends DeactivateDonorRequest {
  @override
  final String password;
  @override
  final int? version;

  factory _$DeactivateDonorRequest([
    void Function(DeactivateDonorRequestBuilder)? updates,
  ]) => (DeactivateDonorRequestBuilder()..update(updates))._build();

  _$DeactivateDonorRequest._({required this.password, this.version})
    : super._();
  @override
  DeactivateDonorRequest rebuild(
    void Function(DeactivateDonorRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DeactivateDonorRequestBuilder toBuilder() =>
      DeactivateDonorRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeactivateDonorRequest &&
        password == other.password &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeactivateDonorRequest')
          ..add('password', password)
          ..add('version', version))
        .toString();
  }
}

class DeactivateDonorRequestBuilder
    implements Builder<DeactivateDonorRequest, DeactivateDonorRequestBuilder> {
  _$DeactivateDonorRequest? _$v;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  DeactivateDonorRequestBuilder() {
    DeactivateDonorRequest._defaults(this);
  }

  DeactivateDonorRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _password = $v.password;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeactivateDonorRequest other) {
    _$v = other as _$DeactivateDonorRequest;
  }

  @override
  void update(void Function(DeactivateDonorRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeactivateDonorRequest build() => _build();

  _$DeactivateDonorRequest _build() {
    final _$result =
        _$v ??
        _$DeactivateDonorRequest._(
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'DeactivateDonorRequest',
            'password',
          ),
          version: version,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
