// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'help_resource_requirements_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HelpResourceRequirementsInner extends HelpResourceRequirementsInner {
  @override
  final String title;
  @override
  final String description;

  factory _$HelpResourceRequirementsInner([
    void Function(HelpResourceRequirementsInnerBuilder)? updates,
  ]) => (HelpResourceRequirementsInnerBuilder()..update(updates))._build();

  _$HelpResourceRequirementsInner._({
    required this.title,
    required this.description,
  }) : super._();
  @override
  HelpResourceRequirementsInner rebuild(
    void Function(HelpResourceRequirementsInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  HelpResourceRequirementsInnerBuilder toBuilder() =>
      HelpResourceRequirementsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HelpResourceRequirementsInner &&
        title == other.title &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HelpResourceRequirementsInner')
          ..add('title', title)
          ..add('description', description))
        .toString();
  }
}

class HelpResourceRequirementsInnerBuilder
    implements
        Builder<
          HelpResourceRequirementsInner,
          HelpResourceRequirementsInnerBuilder
        > {
  _$HelpResourceRequirementsInner? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  HelpResourceRequirementsInnerBuilder() {
    HelpResourceRequirementsInner._defaults(this);
  }

  HelpResourceRequirementsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HelpResourceRequirementsInner other) {
    _$v = other as _$HelpResourceRequirementsInner;
  }

  @override
  void update(void Function(HelpResourceRequirementsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HelpResourceRequirementsInner build() => _build();

  _$HelpResourceRequirementsInner _build() {
    final _$result =
        _$v ??
        _$HelpResourceRequirementsInner._(
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'HelpResourceRequirementsInner',
            'title',
          ),
          description: BuiltValueNullFieldError.checkNotNull(
            description,
            r'HelpResourceRequirementsInner',
            'description',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
