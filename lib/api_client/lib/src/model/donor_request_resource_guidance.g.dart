// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_resource_guidance.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestResourceGuidance extends DonorRequestResourceGuidance {
  @override
  final String state;
  @override
  final String? message;

  factory _$DonorRequestResourceGuidance([
    void Function(DonorRequestResourceGuidanceBuilder)? updates,
  ]) => (DonorRequestResourceGuidanceBuilder()..update(updates))._build();

  _$DonorRequestResourceGuidance._({required this.state, this.message})
    : super._();
  @override
  DonorRequestResourceGuidance rebuild(
    void Function(DonorRequestResourceGuidanceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestResourceGuidanceBuilder toBuilder() =>
      DonorRequestResourceGuidanceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorRequestResourceGuidance &&
        state == other.state &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorRequestResourceGuidance')
          ..add('state', state)
          ..add('message', message))
        .toString();
  }
}

class DonorRequestResourceGuidanceBuilder
    implements
        Builder<
          DonorRequestResourceGuidance,
          DonorRequestResourceGuidanceBuilder
        > {
  _$DonorRequestResourceGuidance? _$v;

  String? _state;
  String? get state => _$this._state;
  set state(String? state) => _$this._state = state;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  DonorRequestResourceGuidanceBuilder() {
    DonorRequestResourceGuidance._defaults(this);
  }

  DonorRequestResourceGuidanceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _state = $v.state;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorRequestResourceGuidance other) {
    _$v = other as _$DonorRequestResourceGuidance;
  }

  @override
  void update(void Function(DonorRequestResourceGuidanceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestResourceGuidance build() => _build();

  _$DonorRequestResourceGuidance _build() {
    final _$result =
        _$v ??
        _$DonorRequestResourceGuidance._(
          state: BuiltValueNullFieldError.checkNotNull(
            state,
            r'DonorRequestResourceGuidance',
            'state',
          ),
          message: message,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
