// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_visit_resource_stages_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrentVisitResourceStagesInner
    extends CurrentVisitResourceStagesInner {
  @override
  final String stageName;
  @override
  final String description;
  @override
  final String occurredAt;

  factory _$CurrentVisitResourceStagesInner([
    void Function(CurrentVisitResourceStagesInnerBuilder)? updates,
  ]) => (CurrentVisitResourceStagesInnerBuilder()..update(updates))._build();

  _$CurrentVisitResourceStagesInner._({
    required this.stageName,
    required this.description,
    required this.occurredAt,
  }) : super._();
  @override
  CurrentVisitResourceStagesInner rebuild(
    void Function(CurrentVisitResourceStagesInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CurrentVisitResourceStagesInnerBuilder toBuilder() =>
      CurrentVisitResourceStagesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrentVisitResourceStagesInner &&
        stageName == other.stageName &&
        description == other.description &&
        occurredAt == other.occurredAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, stageName.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, occurredAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrentVisitResourceStagesInner')
          ..add('stageName', stageName)
          ..add('description', description)
          ..add('occurredAt', occurredAt))
        .toString();
  }
}

class CurrentVisitResourceStagesInnerBuilder
    implements
        Builder<
          CurrentVisitResourceStagesInner,
          CurrentVisitResourceStagesInnerBuilder
        > {
  _$CurrentVisitResourceStagesInner? _$v;

  String? _stageName;
  String? get stageName => _$this._stageName;
  set stageName(String? stageName) => _$this._stageName = stageName;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _occurredAt;
  String? get occurredAt => _$this._occurredAt;
  set occurredAt(String? occurredAt) => _$this._occurredAt = occurredAt;

  CurrentVisitResourceStagesInnerBuilder() {
    CurrentVisitResourceStagesInner._defaults(this);
  }

  CurrentVisitResourceStagesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _stageName = $v.stageName;
      _description = $v.description;
      _occurredAt = $v.occurredAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrentVisitResourceStagesInner other) {
    _$v = other as _$CurrentVisitResourceStagesInner;
  }

  @override
  void update(void Function(CurrentVisitResourceStagesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrentVisitResourceStagesInner build() => _build();

  _$CurrentVisitResourceStagesInner _build() {
    final _$result =
        _$v ??
        _$CurrentVisitResourceStagesInner._(
          stageName: BuiltValueNullFieldError.checkNotNull(
            stageName,
            r'CurrentVisitResourceStagesInner',
            'stageName',
          ),
          description: BuiltValueNullFieldError.checkNotNull(
            description,
            r'CurrentVisitResourceStagesInner',
            'description',
          ),
          occurredAt: BuiltValueNullFieldError.checkNotNull(
            occurredAt,
            r'CurrentVisitResourceStagesInner',
            'occurredAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
