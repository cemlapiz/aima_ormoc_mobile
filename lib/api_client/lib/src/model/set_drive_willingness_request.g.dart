// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_drive_willingness_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SetDriveWillingnessRequest extends SetDriveWillingnessRequest {
  @override
  final bool willing;

  factory _$SetDriveWillingnessRequest([
    void Function(SetDriveWillingnessRequestBuilder)? updates,
  ]) => (SetDriveWillingnessRequestBuilder()..update(updates))._build();

  _$SetDriveWillingnessRequest._({required this.willing}) : super._();
  @override
  SetDriveWillingnessRequest rebuild(
    void Function(SetDriveWillingnessRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SetDriveWillingnessRequestBuilder toBuilder() =>
      SetDriveWillingnessRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SetDriveWillingnessRequest && willing == other.willing;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, willing.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'SetDriveWillingnessRequest',
    )..add('willing', willing)).toString();
  }
}

class SetDriveWillingnessRequestBuilder
    implements
        Builder<SetDriveWillingnessRequest, SetDriveWillingnessRequestBuilder> {
  _$SetDriveWillingnessRequest? _$v;

  bool? _willing;
  bool? get willing => _$this._willing;
  set willing(bool? willing) => _$this._willing = willing;

  SetDriveWillingnessRequestBuilder() {
    SetDriveWillingnessRequest._defaults(this);
  }

  SetDriveWillingnessRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _willing = $v.willing;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SetDriveWillingnessRequest other) {
    _$v = other as _$SetDriveWillingnessRequest;
  }

  @override
  void update(void Function(SetDriveWillingnessRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SetDriveWillingnessRequest build() => _build();

  _$SetDriveWillingnessRequest _build() {
    final _$result =
        _$v ??
        _$SetDriveWillingnessRequest._(
          willing: BuiltValueNullFieldError.checkNotNull(
            willing,
            r'SetDriveWillingnessRequest',
            'willing',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
