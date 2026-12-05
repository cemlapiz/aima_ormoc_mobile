// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_visit_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrentVisitResource extends CurrentVisitResource {
  @override
  final String id;
  @override
  final String facilityName;
  @override
  final String startedAt;
  @override
  final String status;
  @override
  final String statusLabel;
  @override
  final String? waitingFor;
  @override
  final String instruction;
  @override
  final String source_;
  @override
  final BuiltList<CurrentVisitResourceStagesInner> stages;

  factory _$CurrentVisitResource([
    void Function(CurrentVisitResourceBuilder)? updates,
  ]) => (CurrentVisitResourceBuilder()..update(updates))._build();

  _$CurrentVisitResource._({
    required this.id,
    required this.facilityName,
    required this.startedAt,
    required this.status,
    required this.statusLabel,
    this.waitingFor,
    required this.instruction,
    required this.source_,
    required this.stages,
  }) : super._();
  @override
  CurrentVisitResource rebuild(
    void Function(CurrentVisitResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CurrentVisitResourceBuilder toBuilder() =>
      CurrentVisitResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrentVisitResource &&
        id == other.id &&
        facilityName == other.facilityName &&
        startedAt == other.startedAt &&
        status == other.status &&
        statusLabel == other.statusLabel &&
        waitingFor == other.waitingFor &&
        instruction == other.instruction &&
        source_ == other.source_ &&
        stages == other.stages;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, facilityName.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, statusLabel.hashCode);
    _$hash = $jc(_$hash, waitingFor.hashCode);
    _$hash = $jc(_$hash, instruction.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, stages.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrentVisitResource')
          ..add('id', id)
          ..add('facilityName', facilityName)
          ..add('startedAt', startedAt)
          ..add('status', status)
          ..add('statusLabel', statusLabel)
          ..add('waitingFor', waitingFor)
          ..add('instruction', instruction)
          ..add('source_', source_)
          ..add('stages', stages))
        .toString();
  }
}

class CurrentVisitResourceBuilder
    implements Builder<CurrentVisitResource, CurrentVisitResourceBuilder> {
  _$CurrentVisitResource? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _facilityName;
  String? get facilityName => _$this._facilityName;
  set facilityName(String? facilityName) => _$this._facilityName = facilityName;

  String? _startedAt;
  String? get startedAt => _$this._startedAt;
  set startedAt(String? startedAt) => _$this._startedAt = startedAt;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _statusLabel;
  String? get statusLabel => _$this._statusLabel;
  set statusLabel(String? statusLabel) => _$this._statusLabel = statusLabel;

  String? _waitingFor;
  String? get waitingFor => _$this._waitingFor;
  set waitingFor(String? waitingFor) => _$this._waitingFor = waitingFor;

  String? _instruction;
  String? get instruction => _$this._instruction;
  set instruction(String? instruction) => _$this._instruction = instruction;

  String? _source_;
  String? get source_ => _$this._source_;
  set source_(String? source_) => _$this._source_ = source_;

  ListBuilder<CurrentVisitResourceStagesInner>? _stages;
  ListBuilder<CurrentVisitResourceStagesInner> get stages =>
      _$this._stages ??= ListBuilder<CurrentVisitResourceStagesInner>();
  set stages(ListBuilder<CurrentVisitResourceStagesInner>? stages) =>
      _$this._stages = stages;

  CurrentVisitResourceBuilder() {
    CurrentVisitResource._defaults(this);
  }

  CurrentVisitResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _facilityName = $v.facilityName;
      _startedAt = $v.startedAt;
      _status = $v.status;
      _statusLabel = $v.statusLabel;
      _waitingFor = $v.waitingFor;
      _instruction = $v.instruction;
      _source_ = $v.source_;
      _stages = $v.stages.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrentVisitResource other) {
    _$v = other as _$CurrentVisitResource;
  }

  @override
  void update(void Function(CurrentVisitResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrentVisitResource build() => _build();

  _$CurrentVisitResource _build() {
    _$CurrentVisitResource _$result;
    try {
      _$result =
          _$v ??
          _$CurrentVisitResource._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'CurrentVisitResource',
              'id',
            ),
            facilityName: BuiltValueNullFieldError.checkNotNull(
              facilityName,
              r'CurrentVisitResource',
              'facilityName',
            ),
            startedAt: BuiltValueNullFieldError.checkNotNull(
              startedAt,
              r'CurrentVisitResource',
              'startedAt',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'CurrentVisitResource',
              'status',
            ),
            statusLabel: BuiltValueNullFieldError.checkNotNull(
              statusLabel,
              r'CurrentVisitResource',
              'statusLabel',
            ),
            waitingFor: waitingFor,
            instruction: BuiltValueNullFieldError.checkNotNull(
              instruction,
              r'CurrentVisitResource',
              'instruction',
            ),
            source_: BuiltValueNullFieldError.checkNotNull(
              source_,
              r'CurrentVisitResource',
              'source_',
            ),
            stages: stages.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'stages';
        stages.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CurrentVisitResource',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
