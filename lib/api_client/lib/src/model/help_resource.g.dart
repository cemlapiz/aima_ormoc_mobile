// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'help_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HelpResource extends HelpResource {
  @override
  final String notice;
  @override
  final BuiltList<String> categories;
  @override
  final BuiltList<HelpResourceFaqsInner> faqs;
  @override
  final BuiltList<HelpResourceRequirementsInner> requirements;
  @override
  final BuiltList<HelpResourceStepsInner> steps;

  factory _$HelpResource([void Function(HelpResourceBuilder)? updates]) =>
      (HelpResourceBuilder()..update(updates))._build();

  _$HelpResource._({
    required this.notice,
    required this.categories,
    required this.faqs,
    required this.requirements,
    required this.steps,
  }) : super._();
  @override
  HelpResource rebuild(void Function(HelpResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HelpResourceBuilder toBuilder() => HelpResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HelpResource &&
        notice == other.notice &&
        categories == other.categories &&
        faqs == other.faqs &&
        requirements == other.requirements &&
        steps == other.steps;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, notice.hashCode);
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jc(_$hash, faqs.hashCode);
    _$hash = $jc(_$hash, requirements.hashCode);
    _$hash = $jc(_$hash, steps.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HelpResource')
          ..add('notice', notice)
          ..add('categories', categories)
          ..add('faqs', faqs)
          ..add('requirements', requirements)
          ..add('steps', steps))
        .toString();
  }
}

class HelpResourceBuilder
    implements Builder<HelpResource, HelpResourceBuilder> {
  _$HelpResource? _$v;

  String? _notice;
  String? get notice => _$this._notice;
  set notice(String? notice) => _$this._notice = notice;

  ListBuilder<String>? _categories;
  ListBuilder<String> get categories =>
      _$this._categories ??= ListBuilder<String>();
  set categories(ListBuilder<String>? categories) =>
      _$this._categories = categories;

  ListBuilder<HelpResourceFaqsInner>? _faqs;
  ListBuilder<HelpResourceFaqsInner> get faqs =>
      _$this._faqs ??= ListBuilder<HelpResourceFaqsInner>();
  set faqs(ListBuilder<HelpResourceFaqsInner>? faqs) => _$this._faqs = faqs;

  ListBuilder<HelpResourceRequirementsInner>? _requirements;
  ListBuilder<HelpResourceRequirementsInner> get requirements =>
      _$this._requirements ??= ListBuilder<HelpResourceRequirementsInner>();
  set requirements(ListBuilder<HelpResourceRequirementsInner>? requirements) =>
      _$this._requirements = requirements;

  ListBuilder<HelpResourceStepsInner>? _steps;
  ListBuilder<HelpResourceStepsInner> get steps =>
      _$this._steps ??= ListBuilder<HelpResourceStepsInner>();
  set steps(ListBuilder<HelpResourceStepsInner>? steps) =>
      _$this._steps = steps;

  HelpResourceBuilder() {
    HelpResource._defaults(this);
  }

  HelpResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _notice = $v.notice;
      _categories = $v.categories.toBuilder();
      _faqs = $v.faqs.toBuilder();
      _requirements = $v.requirements.toBuilder();
      _steps = $v.steps.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HelpResource other) {
    _$v = other as _$HelpResource;
  }

  @override
  void update(void Function(HelpResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HelpResource build() => _build();

  _$HelpResource _build() {
    _$HelpResource _$result;
    try {
      _$result =
          _$v ??
          _$HelpResource._(
            notice: BuiltValueNullFieldError.checkNotNull(
              notice,
              r'HelpResource',
              'notice',
            ),
            categories: categories.build(),
            faqs: faqs.build(),
            requirements: requirements.build(),
            steps: steps.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        categories.build();
        _$failedField = 'faqs';
        faqs.build();
        _$failedField = 'requirements';
        requirements.build();
        _$failedField = 'steps';
        steps.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'HelpResource',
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
