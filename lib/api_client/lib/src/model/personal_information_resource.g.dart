// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_information_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PersonalInformationResource extends PersonalInformationResource {
  @override
  final String fullName;
  @override
  final String? birthdate;
  @override
  final String? sex;
  @override
  final String? address;

  factory _$PersonalInformationResource([
    void Function(PersonalInformationResourceBuilder)? updates,
  ]) => (PersonalInformationResourceBuilder()..update(updates))._build();

  _$PersonalInformationResource._({
    required this.fullName,
    this.birthdate,
    this.sex,
    this.address,
  }) : super._();
  @override
  PersonalInformationResource rebuild(
    void Function(PersonalInformationResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PersonalInformationResourceBuilder toBuilder() =>
      PersonalInformationResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PersonalInformationResource &&
        fullName == other.fullName &&
        birthdate == other.birthdate &&
        sex == other.sex &&
        address == other.address;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, birthdate.hashCode);
    _$hash = $jc(_$hash, sex.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PersonalInformationResource')
          ..add('fullName', fullName)
          ..add('birthdate', birthdate)
          ..add('sex', sex)
          ..add('address', address))
        .toString();
  }
}

class PersonalInformationResourceBuilder
    implements
        Builder<
          PersonalInformationResource,
          PersonalInformationResourceBuilder
        > {
  _$PersonalInformationResource? _$v;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(String? fullName) => _$this._fullName = fullName;

  String? _birthdate;
  String? get birthdate => _$this._birthdate;
  set birthdate(String? birthdate) => _$this._birthdate = birthdate;

  String? _sex;
  String? get sex => _$this._sex;
  set sex(String? sex) => _$this._sex = sex;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  PersonalInformationResourceBuilder() {
    PersonalInformationResource._defaults(this);
  }

  PersonalInformationResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fullName = $v.fullName;
      _birthdate = $v.birthdate;
      _sex = $v.sex;
      _address = $v.address;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PersonalInformationResource other) {
    _$v = other as _$PersonalInformationResource;
  }

  @override
  void update(void Function(PersonalInformationResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PersonalInformationResource build() => _build();

  _$PersonalInformationResource _build() {
    final _$result =
        _$v ??
        _$PersonalInformationResource._(
          fullName: BuiltValueNullFieldError.checkNotNull(
            fullName,
            r'PersonalInformationResource',
            'fullName',
          ),
          birthdate: birthdate,
          sex: sex,
          address: address,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
