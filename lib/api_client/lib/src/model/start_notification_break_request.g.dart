// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_notification_break_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const StartNotificationBreakRequestUnitEnum
_$startNotificationBreakRequestUnitEnum_days =
    const StartNotificationBreakRequestUnitEnum._('days');
const StartNotificationBreakRequestUnitEnum
_$startNotificationBreakRequestUnitEnum_weeks =
    const StartNotificationBreakRequestUnitEnum._('weeks');
const StartNotificationBreakRequestUnitEnum
_$startNotificationBreakRequestUnitEnum_months =
    const StartNotificationBreakRequestUnitEnum._('months');

StartNotificationBreakRequestUnitEnum
_$startNotificationBreakRequestUnitEnumValueOf(String name) {
  switch (name) {
    case 'days':
      return _$startNotificationBreakRequestUnitEnum_days;
    case 'weeks':
      return _$startNotificationBreakRequestUnitEnum_weeks;
    case 'months':
      return _$startNotificationBreakRequestUnitEnum_months;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<StartNotificationBreakRequestUnitEnum>
_$startNotificationBreakRequestUnitEnumValues =
    BuiltSet<StartNotificationBreakRequestUnitEnum>(
      const <StartNotificationBreakRequestUnitEnum>[
        _$startNotificationBreakRequestUnitEnum_days,
        _$startNotificationBreakRequestUnitEnum_weeks,
        _$startNotificationBreakRequestUnitEnum_months,
      ],
    );

Serializer<StartNotificationBreakRequestUnitEnum>
_$startNotificationBreakRequestUnitEnumSerializer =
    _$StartNotificationBreakRequestUnitEnumSerializer();

class _$StartNotificationBreakRequestUnitEnumSerializer
    implements PrimitiveSerializer<StartNotificationBreakRequestUnitEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'days': 'days',
    'weeks': 'weeks',
    'months': 'months',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'days': 'days',
    'weeks': 'weeks',
    'months': 'months',
  };

  @override
  final Iterable<Type> types = const <Type>[
    StartNotificationBreakRequestUnitEnum,
  ];
  @override
  final String wireName = 'StartNotificationBreakRequestUnitEnum';

  @override
  Object serialize(
    Serializers serializers,
    StartNotificationBreakRequestUnitEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  StartNotificationBreakRequestUnitEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => StartNotificationBreakRequestUnitEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$StartNotificationBreakRequest extends StartNotificationBreakRequest {
  @override
  final int amount;
  @override
  final StartNotificationBreakRequestUnitEnum unit;

  factory _$StartNotificationBreakRequest([
    void Function(StartNotificationBreakRequestBuilder)? updates,
  ]) => (StartNotificationBreakRequestBuilder()..update(updates))._build();

  _$StartNotificationBreakRequest._({required this.amount, required this.unit})
    : super._();
  @override
  StartNotificationBreakRequest rebuild(
    void Function(StartNotificationBreakRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StartNotificationBreakRequestBuilder toBuilder() =>
      StartNotificationBreakRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StartNotificationBreakRequest &&
        amount == other.amount &&
        unit == other.unit;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, unit.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StartNotificationBreakRequest')
          ..add('amount', amount)
          ..add('unit', unit))
        .toString();
  }
}

class StartNotificationBreakRequestBuilder
    implements
        Builder<
          StartNotificationBreakRequest,
          StartNotificationBreakRequestBuilder
        > {
  _$StartNotificationBreakRequest? _$v;

  int? _amount;
  int? get amount => _$this._amount;
  set amount(int? amount) => _$this._amount = amount;

  StartNotificationBreakRequestUnitEnum? _unit;
  StartNotificationBreakRequestUnitEnum? get unit => _$this._unit;
  set unit(StartNotificationBreakRequestUnitEnum? unit) => _$this._unit = unit;

  StartNotificationBreakRequestBuilder() {
    StartNotificationBreakRequest._defaults(this);
  }

  StartNotificationBreakRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _unit = $v.unit;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StartNotificationBreakRequest other) {
    _$v = other as _$StartNotificationBreakRequest;
  }

  @override
  void update(void Function(StartNotificationBreakRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StartNotificationBreakRequest build() => _build();

  _$StartNotificationBreakRequest _build() {
    final _$result =
        _$v ??
        _$StartNotificationBreakRequest._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'StartNotificationBreakRequest',
            'amount',
          ),
          unit: BuiltValueNullFieldError.checkNotNull(
            unit,
            r'StartNotificationBreakRequest',
            'unit',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
