// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_proof_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasswordResetProofResource extends PasswordResetProofResource {
  @override
  final String proof;

  factory _$PasswordResetProofResource([
    void Function(PasswordResetProofResourceBuilder)? updates,
  ]) => (PasswordResetProofResourceBuilder()..update(updates))._build();

  _$PasswordResetProofResource._({required this.proof}) : super._();
  @override
  PasswordResetProofResource rebuild(
    void Function(PasswordResetProofResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasswordResetProofResourceBuilder toBuilder() =>
      PasswordResetProofResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasswordResetProofResource && proof == other.proof;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, proof.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PasswordResetProofResource',
    )..add('proof', proof)).toString();
  }
}

class PasswordResetProofResourceBuilder
    implements
        Builder<PasswordResetProofResource, PasswordResetProofResourceBuilder> {
  _$PasswordResetProofResource? _$v;

  String? _proof;
  String? get proof => _$this._proof;
  set proof(String? proof) => _$this._proof = proof;

  PasswordResetProofResourceBuilder() {
    PasswordResetProofResource._defaults(this);
  }

  PasswordResetProofResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _proof = $v.proof;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasswordResetProofResource other) {
    _$v = other as _$PasswordResetProofResource;
  }

  @override
  void update(void Function(PasswordResetProofResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasswordResetProofResource build() => _build();

  _$PasswordResetProofResource _build() {
    final _$result =
        _$v ??
        _$PasswordResetProofResource._(
          proof: BuiltValueNullFieldError.checkNotNull(
            proof,
            r'PasswordResetProofResource',
            'proof',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
