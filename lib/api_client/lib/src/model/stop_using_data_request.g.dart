// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_using_data_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StopUsingDataRequest extends StopUsingDataRequest {
  @override
  final String password;

  factory _$StopUsingDataRequest([
    void Function(StopUsingDataRequestBuilder)? updates,
  ]) => (StopUsingDataRequestBuilder()..update(updates))._build();

  _$StopUsingDataRequest._({required this.password}) : super._();
  @override
  StopUsingDataRequest rebuild(
    void Function(StopUsingDataRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StopUsingDataRequestBuilder toBuilder() =>
      StopUsingDataRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StopUsingDataRequest && password == other.password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'StopUsingDataRequest',
    )..add('password', password)).toString();
  }
}

class StopUsingDataRequestBuilder
    implements Builder<StopUsingDataRequest, StopUsingDataRequestBuilder> {
  _$StopUsingDataRequest? _$v;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  StopUsingDataRequestBuilder() {
    StopUsingDataRequest._defaults(this);
  }

  StopUsingDataRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StopUsingDataRequest other) {
    _$v = other as _$StopUsingDataRequest;
  }

  @override
  void update(void Function(StopUsingDataRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StopUsingDataRequest build() => _build();

  _$StopUsingDataRequest _build() {
    final _$result =
        _$v ??
        _$StopUsingDataRequest._(
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'StopUsingDataRequest',
            'password',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
