// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'help_resource_faqs_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HelpResourceFaqsInner extends HelpResourceFaqsInner {
  @override
  final String id;
  @override
  final String category;
  @override
  final String question;
  @override
  final String answer;

  factory _$HelpResourceFaqsInner([
    void Function(HelpResourceFaqsInnerBuilder)? updates,
  ]) => (HelpResourceFaqsInnerBuilder()..update(updates))._build();

  _$HelpResourceFaqsInner._({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
  }) : super._();
  @override
  HelpResourceFaqsInner rebuild(
    void Function(HelpResourceFaqsInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  HelpResourceFaqsInnerBuilder toBuilder() =>
      HelpResourceFaqsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HelpResourceFaqsInner &&
        id == other.id &&
        category == other.category &&
        question == other.question &&
        answer == other.answer;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, question.hashCode);
    _$hash = $jc(_$hash, answer.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HelpResourceFaqsInner')
          ..add('id', id)
          ..add('category', category)
          ..add('question', question)
          ..add('answer', answer))
        .toString();
  }
}

class HelpResourceFaqsInnerBuilder
    implements Builder<HelpResourceFaqsInner, HelpResourceFaqsInnerBuilder> {
  _$HelpResourceFaqsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _category;
  String? get category => _$this._category;
  set category(String? category) => _$this._category = category;

  String? _question;
  String? get question => _$this._question;
  set question(String? question) => _$this._question = question;

  String? _answer;
  String? get answer => _$this._answer;
  set answer(String? answer) => _$this._answer = answer;

  HelpResourceFaqsInnerBuilder() {
    HelpResourceFaqsInner._defaults(this);
  }

  HelpResourceFaqsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _category = $v.category;
      _question = $v.question;
      _answer = $v.answer;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HelpResourceFaqsInner other) {
    _$v = other as _$HelpResourceFaqsInner;
  }

  @override
  void update(void Function(HelpResourceFaqsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HelpResourceFaqsInner build() => _build();

  _$HelpResourceFaqsInner _build() {
    final _$result =
        _$v ??
        _$HelpResourceFaqsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'HelpResourceFaqsInner',
            'id',
          ),
          category: BuiltValueNullFieldError.checkNotNull(
            category,
            r'HelpResourceFaqsInner',
            'category',
          ),
          question: BuiltValueNullFieldError.checkNotNull(
            question,
            r'HelpResourceFaqsInner',
            'question',
          ),
          answer: BuiltValueNullFieldError.checkNotNull(
            answer,
            r'HelpResourceFaqsInner',
            'answer',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
