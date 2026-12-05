// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'help_resource_steps_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HelpResourceStepsInner extends HelpResourceStepsInner {
  @override
  final String step;
  @override
  final String phase;
  @override
  final String title;
  @override
  final String description;

  factory _$HelpResourceStepsInner([
    void Function(HelpResourceStepsInnerBuilder)? updates,
  ]) => (HelpResourceStepsInnerBuilder()..update(updates))._build();

  _$HelpResourceStepsInner._({
    required this.step,
    required this.phase,
    required this.title,
    required this.description,
  }) : super._();
  @override
  HelpResourceStepsInner rebuild(
    void Function(HelpResourceStepsInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  HelpResourceStepsInnerBuilder toBuilder() =>
      HelpResourceStepsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HelpResourceStepsInner &&
        step == other.step &&
        phase == other.phase &&
        title == other.title &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, step.hashCode);
    _$hash = $jc(_$hash, phase.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HelpResourceStepsInner')
          ..add('step', step)
          ..add('phase', phase)
          ..add('title', title)
          ..add('description', description))
        .toString();
  }
}

class HelpResourceStepsInnerBuilder
    implements Builder<HelpResourceStepsInner, HelpResourceStepsInnerBuilder> {
  _$HelpResourceStepsInner? _$v;

  String? _step;
  String? get step => _$this._step;
  set step(String? step) => _$this._step = step;

  String? _phase;
  String? get phase => _$this._phase;
  set phase(String? phase) => _$this._phase = phase;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  HelpResourceStepsInnerBuilder() {
    HelpResourceStepsInner._defaults(this);
  }

  HelpResourceStepsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _step = $v.step;
      _phase = $v.phase;
      _title = $v.title;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HelpResourceStepsInner other) {
    _$v = other as _$HelpResourceStepsInner;
  }

  @override
  void update(void Function(HelpResourceStepsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HelpResourceStepsInner build() => _build();

  _$HelpResourceStepsInner _build() {
    final _$result =
        _$v ??
        _$HelpResourceStepsInner._(
          step: BuiltValueNullFieldError.checkNotNull(
            step,
            r'HelpResourceStepsInner',
            'step',
          ),
          phase: BuiltValueNullFieldError.checkNotNull(
            phase,
            r'HelpResourceStepsInner',
            'phase',
          ),
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'HelpResourceStepsInner',
            'title',
          ),
          description: BuiltValueNullFieldError.checkNotNull(
            description,
            r'HelpResourceStepsInner',
            'description',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
