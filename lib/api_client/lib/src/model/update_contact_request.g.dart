// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_contact_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateContactRequest extends UpdateContactRequest {
  @override
  final bool notify;

  factory _$UpdateContactRequest([
    void Function(UpdateContactRequestBuilder)? updates,
  ]) => (UpdateContactRequestBuilder()..update(updates))._build();

  _$UpdateContactRequest._({required this.notify}) : super._();
  @override
  UpdateContactRequest rebuild(
    void Function(UpdateContactRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateContactRequestBuilder toBuilder() =>
      UpdateContactRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateContactRequest && notify == other.notify;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, notify.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'UpdateContactRequest',
    )..add('notify', notify)).toString();
  }
}

class UpdateContactRequestBuilder
    implements Builder<UpdateContactRequest, UpdateContactRequestBuilder> {
  _$UpdateContactRequest? _$v;

  bool? _notify;
  bool? get notify => _$this._notify;
  set notify(bool? notify) => _$this._notify = notify;

  UpdateContactRequestBuilder() {
    UpdateContactRequest._defaults(this);
  }

  UpdateContactRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _notify = $v.notify;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateContactRequest other) {
    _$v = other as _$UpdateContactRequest;
  }

  @override
  void update(void Function(UpdateContactRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateContactRequest build() => _build();

  _$UpdateContactRequest _build() {
    final _$result =
        _$v ??
        _$UpdateContactRequest._(
          notify: BuiltValueNullFieldError.checkNotNull(
            notify,
            r'UpdateContactRequest',
            'notify',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
