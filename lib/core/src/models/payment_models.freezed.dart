// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RefundModel _$RefundModelFromJson(Map<String, dynamic> json) {
  return _RefundModel.fromJson(json);
}

/// @nodoc
mixin _$RefundModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get refundAmount => throw _privateConstructorUsedError;
  String get refundReason => throw _privateConstructorUsedError;
  String get refundStatus => throw _privateConstructorUsedError;
  String? get processedAt => throw _privateConstructorUsedError;

  /// Serializes this RefundModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RefundModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RefundModelCopyWith<RefundModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RefundModelCopyWith<$Res> {
  factory $RefundModelCopyWith(
    RefundModel value,
    $Res Function(RefundModel) then,
  ) = _$RefundModelCopyWithImpl<$Res, RefundModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _toDouble) double refundAmount,
    String refundReason,
    String refundStatus,
    String? processedAt,
  });
}

/// @nodoc
class _$RefundModelCopyWithImpl<$Res, $Val extends RefundModel>
    implements $RefundModelCopyWith<$Res> {
  _$RefundModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RefundModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? refundAmount = null,
    Object? refundReason = null,
    Object? refundStatus = null,
    Object? processedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            refundAmount: null == refundAmount
                ? _value.refundAmount
                : refundAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            refundReason: null == refundReason
                ? _value.refundReason
                : refundReason // ignore: cast_nullable_to_non_nullable
                      as String,
            refundStatus: null == refundStatus
                ? _value.refundStatus
                : refundStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            processedAt: freezed == processedAt
                ? _value.processedAt
                : processedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RefundModelImplCopyWith<$Res>
    implements $RefundModelCopyWith<$Res> {
  factory _$$RefundModelImplCopyWith(
    _$RefundModelImpl value,
    $Res Function(_$RefundModelImpl) then,
  ) = __$$RefundModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _toDouble) double refundAmount,
    String refundReason,
    String refundStatus,
    String? processedAt,
  });
}

/// @nodoc
class __$$RefundModelImplCopyWithImpl<$Res>
    extends _$RefundModelCopyWithImpl<$Res, _$RefundModelImpl>
    implements _$$RefundModelImplCopyWith<$Res> {
  __$$RefundModelImplCopyWithImpl(
    _$RefundModelImpl _value,
    $Res Function(_$RefundModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RefundModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? refundAmount = null,
    Object? refundReason = null,
    Object? refundStatus = null,
    Object? processedAt = freezed,
  }) {
    return _then(
      _$RefundModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        refundAmount: null == refundAmount
            ? _value.refundAmount
            : refundAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        refundReason: null == refundReason
            ? _value.refundReason
            : refundReason // ignore: cast_nullable_to_non_nullable
                  as String,
        refundStatus: null == refundStatus
            ? _value.refundStatus
            : refundStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        processedAt: freezed == processedAt
            ? _value.processedAt
            : processedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RefundModelImpl implements _RefundModel {
  const _$RefundModelImpl({
    required this.id,
    @JsonKey(fromJson: _toDouble) required this.refundAmount,
    required this.refundReason,
    required this.refundStatus,
    this.processedAt,
  });

  factory _$RefundModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RefundModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _toDouble)
  final double refundAmount;
  @override
  final String refundReason;
  @override
  final String refundStatus;
  @override
  final String? processedAt;

  @override
  String toString() {
    return 'RefundModel(id: $id, refundAmount: $refundAmount, refundReason: $refundReason, refundStatus: $refundStatus, processedAt: $processedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefundModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.refundAmount, refundAmount) ||
                other.refundAmount == refundAmount) &&
            (identical(other.refundReason, refundReason) ||
                other.refundReason == refundReason) &&
            (identical(other.refundStatus, refundStatus) ||
                other.refundStatus == refundStatus) &&
            (identical(other.processedAt, processedAt) ||
                other.processedAt == processedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    refundAmount,
    refundReason,
    refundStatus,
    processedAt,
  );

  /// Create a copy of RefundModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefundModelImplCopyWith<_$RefundModelImpl> get copyWith =>
      __$$RefundModelImplCopyWithImpl<_$RefundModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RefundModelImplToJson(this);
  }
}

abstract class _RefundModel implements RefundModel {
  const factory _RefundModel({
    required final String id,
    @JsonKey(fromJson: _toDouble) required final double refundAmount,
    required final String refundReason,
    required final String refundStatus,
    final String? processedAt,
  }) = _$RefundModelImpl;

  factory _RefundModel.fromJson(Map<String, dynamic> json) =
      _$RefundModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _toDouble)
  double get refundAmount;
  @override
  String get refundReason;
  @override
  String get refundStatus;
  @override
  String? get processedAt;

  /// Create a copy of RefundModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefundModelImplCopyWith<_$RefundModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) {
  return _PaymentModel.fromJson(json);
}

/// @nodoc
mixin _$PaymentModel {
  String get id => throw _privateConstructorUsedError;
  String get bookingId => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String get paymentStatus => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String? get gatewayName => throw _privateConstructorUsedError;
  String? get gatewayOrderId => throw _privateConstructorUsedError;
  String? get gatewayPaymentId => throw _privateConstructorUsedError;
  String get idempotencyKey => throw _privateConstructorUsedError;
  String? get paidAt => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  List<RefundModel> get refunds => throw _privateConstructorUsedError;

  /// Serializes this PaymentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentModelCopyWith<PaymentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentModelCopyWith<$Res> {
  factory $PaymentModelCopyWith(
    PaymentModel value,
    $Res Function(PaymentModel) then,
  ) = _$PaymentModelCopyWithImpl<$Res, PaymentModel>;
  @useResult
  $Res call({
    String id,
    String bookingId,
    String paymentMethod,
    String paymentStatus,
    @JsonKey(fromJson: _toDouble) double amount,
    String currency,
    String? gatewayName,
    String? gatewayOrderId,
    String? gatewayPaymentId,
    String idempotencyKey,
    String? paidAt,
    String createdAt,
    List<RefundModel> refunds,
  });
}

/// @nodoc
class _$PaymentModelCopyWithImpl<$Res, $Val extends PaymentModel>
    implements $PaymentModelCopyWith<$Res> {
  _$PaymentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = null,
    Object? paymentMethod = null,
    Object? paymentStatus = null,
    Object? amount = null,
    Object? currency = null,
    Object? gatewayName = freezed,
    Object? gatewayOrderId = freezed,
    Object? gatewayPaymentId = freezed,
    Object? idempotencyKey = null,
    Object? paidAt = freezed,
    Object? createdAt = null,
    Object? refunds = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingId: null == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentMethod: null == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentStatus: null == paymentStatus
                ? _value.paymentStatus
                : paymentStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            gatewayName: freezed == gatewayName
                ? _value.gatewayName
                : gatewayName // ignore: cast_nullable_to_non_nullable
                      as String?,
            gatewayOrderId: freezed == gatewayOrderId
                ? _value.gatewayOrderId
                : gatewayOrderId // ignore: cast_nullable_to_non_nullable
                      as String?,
            gatewayPaymentId: freezed == gatewayPaymentId
                ? _value.gatewayPaymentId
                : gatewayPaymentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            idempotencyKey: null == idempotencyKey
                ? _value.idempotencyKey
                : idempotencyKey // ignore: cast_nullable_to_non_nullable
                      as String,
            paidAt: freezed == paidAt
                ? _value.paidAt
                : paidAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            refunds: null == refunds
                ? _value.refunds
                : refunds // ignore: cast_nullable_to_non_nullable
                      as List<RefundModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentModelImplCopyWith<$Res>
    implements $PaymentModelCopyWith<$Res> {
  factory _$$PaymentModelImplCopyWith(
    _$PaymentModelImpl value,
    $Res Function(_$PaymentModelImpl) then,
  ) = __$$PaymentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String bookingId,
    String paymentMethod,
    String paymentStatus,
    @JsonKey(fromJson: _toDouble) double amount,
    String currency,
    String? gatewayName,
    String? gatewayOrderId,
    String? gatewayPaymentId,
    String idempotencyKey,
    String? paidAt,
    String createdAt,
    List<RefundModel> refunds,
  });
}

/// @nodoc
class __$$PaymentModelImplCopyWithImpl<$Res>
    extends _$PaymentModelCopyWithImpl<$Res, _$PaymentModelImpl>
    implements _$$PaymentModelImplCopyWith<$Res> {
  __$$PaymentModelImplCopyWithImpl(
    _$PaymentModelImpl _value,
    $Res Function(_$PaymentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = null,
    Object? paymentMethod = null,
    Object? paymentStatus = null,
    Object? amount = null,
    Object? currency = null,
    Object? gatewayName = freezed,
    Object? gatewayOrderId = freezed,
    Object? gatewayPaymentId = freezed,
    Object? idempotencyKey = null,
    Object? paidAt = freezed,
    Object? createdAt = null,
    Object? refunds = null,
  }) {
    return _then(
      _$PaymentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingId: null == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentMethod: null == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentStatus: null == paymentStatus
            ? _value.paymentStatus
            : paymentStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        gatewayName: freezed == gatewayName
            ? _value.gatewayName
            : gatewayName // ignore: cast_nullable_to_non_nullable
                  as String?,
        gatewayOrderId: freezed == gatewayOrderId
            ? _value.gatewayOrderId
            : gatewayOrderId // ignore: cast_nullable_to_non_nullable
                  as String?,
        gatewayPaymentId: freezed == gatewayPaymentId
            ? _value.gatewayPaymentId
            : gatewayPaymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        idempotencyKey: null == idempotencyKey
            ? _value.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as String,
        paidAt: freezed == paidAt
            ? _value.paidAt
            : paidAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        refunds: null == refunds
            ? _value._refunds
            : refunds // ignore: cast_nullable_to_non_nullable
                  as List<RefundModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentModelImpl implements _PaymentModel {
  const _$PaymentModelImpl({
    required this.id,
    required this.bookingId,
    required this.paymentMethod,
    required this.paymentStatus,
    @JsonKey(fromJson: _toDouble) required this.amount,
    this.currency = 'INR',
    this.gatewayName,
    this.gatewayOrderId,
    this.gatewayPaymentId,
    required this.idempotencyKey,
    this.paidAt,
    required this.createdAt,
    final List<RefundModel> refunds = const <RefundModel>[],
  }) : _refunds = refunds;

  factory _$PaymentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String bookingId;
  @override
  final String paymentMethod;
  @override
  final String paymentStatus;
  @override
  @JsonKey(fromJson: _toDouble)
  final double amount;
  @override
  @JsonKey()
  final String currency;
  @override
  final String? gatewayName;
  @override
  final String? gatewayOrderId;
  @override
  final String? gatewayPaymentId;
  @override
  final String idempotencyKey;
  @override
  final String? paidAt;
  @override
  final String createdAt;
  final List<RefundModel> _refunds;
  @override
  @JsonKey()
  List<RefundModel> get refunds {
    if (_refunds is EqualUnmodifiableListView) return _refunds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_refunds);
  }

  @override
  String toString() {
    return 'PaymentModel(id: $id, bookingId: $bookingId, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, amount: $amount, currency: $currency, gatewayName: $gatewayName, gatewayOrderId: $gatewayOrderId, gatewayPaymentId: $gatewayPaymentId, idempotencyKey: $idempotencyKey, paidAt: $paidAt, createdAt: $createdAt, refunds: $refunds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.gatewayName, gatewayName) ||
                other.gatewayName == gatewayName) &&
            (identical(other.gatewayOrderId, gatewayOrderId) ||
                other.gatewayOrderId == gatewayOrderId) &&
            (identical(other.gatewayPaymentId, gatewayPaymentId) ||
                other.gatewayPaymentId == gatewayPaymentId) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._refunds, _refunds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    bookingId,
    paymentMethod,
    paymentStatus,
    amount,
    currency,
    gatewayName,
    gatewayOrderId,
    gatewayPaymentId,
    idempotencyKey,
    paidAt,
    createdAt,
    const DeepCollectionEquality().hash(_refunds),
  );

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentModelImplCopyWith<_$PaymentModelImpl> get copyWith =>
      __$$PaymentModelImplCopyWithImpl<_$PaymentModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentModelImplToJson(this);
  }
}

abstract class _PaymentModel implements PaymentModel {
  const factory _PaymentModel({
    required final String id,
    required final String bookingId,
    required final String paymentMethod,
    required final String paymentStatus,
    @JsonKey(fromJson: _toDouble) required final double amount,
    final String currency,
    final String? gatewayName,
    final String? gatewayOrderId,
    final String? gatewayPaymentId,
    required final String idempotencyKey,
    final String? paidAt,
    required final String createdAt,
    final List<RefundModel> refunds,
  }) = _$PaymentModelImpl;

  factory _PaymentModel.fromJson(Map<String, dynamic> json) =
      _$PaymentModelImpl.fromJson;

  @override
  String get id;
  @override
  String get bookingId;
  @override
  String get paymentMethod;
  @override
  String get paymentStatus;
  @override
  @JsonKey(fromJson: _toDouble)
  double get amount;
  @override
  String get currency;
  @override
  String? get gatewayName;
  @override
  String? get gatewayOrderId;
  @override
  String? get gatewayPaymentId;
  @override
  String get idempotencyKey;
  @override
  String? get paidAt;
  @override
  String get createdAt;
  @override
  List<RefundModel> get refunds;

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentModelImplCopyWith<_$PaymentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalletTransactionModel _$WalletTransactionModelFromJson(
  Map<String, dynamic> json,
) {
  return _WalletTransactionModel.fromJson(json);
}

/// @nodoc
mixin _$WalletTransactionModel {
  String get id => throw _privateConstructorUsedError;
  String? get bookingId => throw _privateConstructorUsedError;
  String get transactionType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get openingBalance => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get closingBalance => throw _privateConstructorUsedError;
  String? get referenceId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WalletTransactionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletTransactionModelCopyWith<WalletTransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletTransactionModelCopyWith<$Res> {
  factory $WalletTransactionModelCopyWith(
    WalletTransactionModel value,
    $Res Function(WalletTransactionModel) then,
  ) = _$WalletTransactionModelCopyWithImpl<$Res, WalletTransactionModel>;
  @useResult
  $Res call({
    String id,
    String? bookingId,
    String transactionType,
    @JsonKey(fromJson: _toDouble) double amount,
    @JsonKey(fromJson: _toDouble) double openingBalance,
    @JsonKey(fromJson: _toDouble) double closingBalance,
    String? referenceId,
    String? description,
    String createdAt,
  });
}

/// @nodoc
class _$WalletTransactionModelCopyWithImpl<
  $Res,
  $Val extends WalletTransactionModel
>
    implements $WalletTransactionModelCopyWith<$Res> {
  _$WalletTransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = freezed,
    Object? transactionType = null,
    Object? amount = null,
    Object? openingBalance = null,
    Object? closingBalance = null,
    Object? referenceId = freezed,
    Object? description = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingId: freezed == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String?,
            transactionType: null == transactionType
                ? _value.transactionType
                : transactionType // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            openingBalance: null == openingBalance
                ? _value.openingBalance
                : openingBalance // ignore: cast_nullable_to_non_nullable
                      as double,
            closingBalance: null == closingBalance
                ? _value.closingBalance
                : closingBalance // ignore: cast_nullable_to_non_nullable
                      as double,
            referenceId: freezed == referenceId
                ? _value.referenceId
                : referenceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WalletTransactionModelImplCopyWith<$Res>
    implements $WalletTransactionModelCopyWith<$Res> {
  factory _$$WalletTransactionModelImplCopyWith(
    _$WalletTransactionModelImpl value,
    $Res Function(_$WalletTransactionModelImpl) then,
  ) = __$$WalletTransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? bookingId,
    String transactionType,
    @JsonKey(fromJson: _toDouble) double amount,
    @JsonKey(fromJson: _toDouble) double openingBalance,
    @JsonKey(fromJson: _toDouble) double closingBalance,
    String? referenceId,
    String? description,
    String createdAt,
  });
}

/// @nodoc
class __$$WalletTransactionModelImplCopyWithImpl<$Res>
    extends
        _$WalletTransactionModelCopyWithImpl<$Res, _$WalletTransactionModelImpl>
    implements _$$WalletTransactionModelImplCopyWith<$Res> {
  __$$WalletTransactionModelImplCopyWithImpl(
    _$WalletTransactionModelImpl _value,
    $Res Function(_$WalletTransactionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = freezed,
    Object? transactionType = null,
    Object? amount = null,
    Object? openingBalance = null,
    Object? closingBalance = null,
    Object? referenceId = freezed,
    Object? description = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$WalletTransactionModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingId: freezed == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String?,
        transactionType: null == transactionType
            ? _value.transactionType
            : transactionType // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        openingBalance: null == openingBalance
            ? _value.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as double,
        closingBalance: null == closingBalance
            ? _value.closingBalance
            : closingBalance // ignore: cast_nullable_to_non_nullable
                  as double,
        referenceId: freezed == referenceId
            ? _value.referenceId
            : referenceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletTransactionModelImpl implements _WalletTransactionModel {
  const _$WalletTransactionModelImpl({
    required this.id,
    this.bookingId,
    required this.transactionType,
    @JsonKey(fromJson: _toDouble) required this.amount,
    @JsonKey(fromJson: _toDouble) required this.openingBalance,
    @JsonKey(fromJson: _toDouble) required this.closingBalance,
    this.referenceId,
    this.description,
    required this.createdAt,
  });

  factory _$WalletTransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletTransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? bookingId;
  @override
  final String transactionType;
  @override
  @JsonKey(fromJson: _toDouble)
  final double amount;
  @override
  @JsonKey(fromJson: _toDouble)
  final double openingBalance;
  @override
  @JsonKey(fromJson: _toDouble)
  final double closingBalance;
  @override
  final String? referenceId;
  @override
  final String? description;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'WalletTransactionModel(id: $id, bookingId: $bookingId, transactionType: $transactionType, amount: $amount, openingBalance: $openingBalance, closingBalance: $closingBalance, referenceId: $referenceId, description: $description, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletTransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.closingBalance, closingBalance) ||
                other.closingBalance == closingBalance) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    bookingId,
    transactionType,
    amount,
    openingBalance,
    closingBalance,
    referenceId,
    description,
    createdAt,
  );

  /// Create a copy of WalletTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletTransactionModelImplCopyWith<_$WalletTransactionModelImpl>
  get copyWith =>
      __$$WalletTransactionModelImplCopyWithImpl<_$WalletTransactionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletTransactionModelImplToJson(this);
  }
}

abstract class _WalletTransactionModel implements WalletTransactionModel {
  const factory _WalletTransactionModel({
    required final String id,
    final String? bookingId,
    required final String transactionType,
    @JsonKey(fromJson: _toDouble) required final double amount,
    @JsonKey(fromJson: _toDouble) required final double openingBalance,
    @JsonKey(fromJson: _toDouble) required final double closingBalance,
    final String? referenceId,
    final String? description,
    required final String createdAt,
  }) = _$WalletTransactionModelImpl;

  factory _WalletTransactionModel.fromJson(Map<String, dynamic> json) =
      _$WalletTransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get bookingId;
  @override
  String get transactionType;
  @override
  @JsonKey(fromJson: _toDouble)
  double get amount;
  @override
  @JsonKey(fromJson: _toDouble)
  double get openingBalance;
  @override
  @JsonKey(fromJson: _toDouble)
  double get closingBalance;
  @override
  String? get referenceId;
  @override
  String? get description;
  @override
  String get createdAt;

  /// Create a copy of WalletTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletTransactionModelImplCopyWith<_$WalletTransactionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PartnerWalletModel _$PartnerWalletModelFromJson(Map<String, dynamic> json) {
  return _PartnerWalletModel.fromJson(json);
}

/// @nodoc
mixin _$PartnerWalletModel {
  String get id => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get availableBalance => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get lockedBalance => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get totalEarned => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get totalWithdrawn => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  List<WalletTransactionModel> get transactions =>
      throw _privateConstructorUsedError;

  /// Serializes this PartnerWalletModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerWalletModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerWalletModelCopyWith<PartnerWalletModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerWalletModelCopyWith<$Res> {
  factory $PartnerWalletModelCopyWith(
    PartnerWalletModel value,
    $Res Function(PartnerWalletModel) then,
  ) = _$PartnerWalletModelCopyWithImpl<$Res, PartnerWalletModel>;
  @useResult
  $Res call({
    String id,
    String partnerId,
    @JsonKey(fromJson: _toDouble) double availableBalance,
    @JsonKey(fromJson: _toDouble) double lockedBalance,
    @JsonKey(fromJson: _toDouble) double totalEarned,
    @JsonKey(fromJson: _toDouble) double totalWithdrawn,
    String currency,
    List<WalletTransactionModel> transactions,
  });
}

/// @nodoc
class _$PartnerWalletModelCopyWithImpl<$Res, $Val extends PartnerWalletModel>
    implements $PartnerWalletModelCopyWith<$Res> {
  _$PartnerWalletModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerWalletModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = null,
    Object? availableBalance = null,
    Object? lockedBalance = null,
    Object? totalEarned = null,
    Object? totalWithdrawn = null,
    Object? currency = null,
    Object? transactions = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            availableBalance: null == availableBalance
                ? _value.availableBalance
                : availableBalance // ignore: cast_nullable_to_non_nullable
                      as double,
            lockedBalance: null == lockedBalance
                ? _value.lockedBalance
                : lockedBalance // ignore: cast_nullable_to_non_nullable
                      as double,
            totalEarned: null == totalEarned
                ? _value.totalEarned
                : totalEarned // ignore: cast_nullable_to_non_nullable
                      as double,
            totalWithdrawn: null == totalWithdrawn
                ? _value.totalWithdrawn
                : totalWithdrawn // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            transactions: null == transactions
                ? _value.transactions
                : transactions // ignore: cast_nullable_to_non_nullable
                      as List<WalletTransactionModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartnerWalletModelImplCopyWith<$Res>
    implements $PartnerWalletModelCopyWith<$Res> {
  factory _$$PartnerWalletModelImplCopyWith(
    _$PartnerWalletModelImpl value,
    $Res Function(_$PartnerWalletModelImpl) then,
  ) = __$$PartnerWalletModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String partnerId,
    @JsonKey(fromJson: _toDouble) double availableBalance,
    @JsonKey(fromJson: _toDouble) double lockedBalance,
    @JsonKey(fromJson: _toDouble) double totalEarned,
    @JsonKey(fromJson: _toDouble) double totalWithdrawn,
    String currency,
    List<WalletTransactionModel> transactions,
  });
}

/// @nodoc
class __$$PartnerWalletModelImplCopyWithImpl<$Res>
    extends _$PartnerWalletModelCopyWithImpl<$Res, _$PartnerWalletModelImpl>
    implements _$$PartnerWalletModelImplCopyWith<$Res> {
  __$$PartnerWalletModelImplCopyWithImpl(
    _$PartnerWalletModelImpl _value,
    $Res Function(_$PartnerWalletModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerWalletModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = null,
    Object? availableBalance = null,
    Object? lockedBalance = null,
    Object? totalEarned = null,
    Object? totalWithdrawn = null,
    Object? currency = null,
    Object? transactions = null,
  }) {
    return _then(
      _$PartnerWalletModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        availableBalance: null == availableBalance
            ? _value.availableBalance
            : availableBalance // ignore: cast_nullable_to_non_nullable
                  as double,
        lockedBalance: null == lockedBalance
            ? _value.lockedBalance
            : lockedBalance // ignore: cast_nullable_to_non_nullable
                  as double,
        totalEarned: null == totalEarned
            ? _value.totalEarned
            : totalEarned // ignore: cast_nullable_to_non_nullable
                  as double,
        totalWithdrawn: null == totalWithdrawn
            ? _value.totalWithdrawn
            : totalWithdrawn // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        transactions: null == transactions
            ? _value._transactions
            : transactions // ignore: cast_nullable_to_non_nullable
                  as List<WalletTransactionModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerWalletModelImpl implements _PartnerWalletModel {
  const _$PartnerWalletModelImpl({
    required this.id,
    required this.partnerId,
    @JsonKey(fromJson: _toDouble) this.availableBalance = 0,
    @JsonKey(fromJson: _toDouble) this.lockedBalance = 0,
    @JsonKey(fromJson: _toDouble) this.totalEarned = 0,
    @JsonKey(fromJson: _toDouble) this.totalWithdrawn = 0,
    this.currency = 'INR',
    final List<WalletTransactionModel> transactions =
        const <WalletTransactionModel>[],
  }) : _transactions = transactions;

  factory _$PartnerWalletModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerWalletModelImplFromJson(json);

  @override
  final String id;
  @override
  final String partnerId;
  @override
  @JsonKey(fromJson: _toDouble)
  final double availableBalance;
  @override
  @JsonKey(fromJson: _toDouble)
  final double lockedBalance;
  @override
  @JsonKey(fromJson: _toDouble)
  final double totalEarned;
  @override
  @JsonKey(fromJson: _toDouble)
  final double totalWithdrawn;
  @override
  @JsonKey()
  final String currency;
  final List<WalletTransactionModel> _transactions;
  @override
  @JsonKey()
  List<WalletTransactionModel> get transactions {
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transactions);
  }

  @override
  String toString() {
    return 'PartnerWalletModel(id: $id, partnerId: $partnerId, availableBalance: $availableBalance, lockedBalance: $lockedBalance, totalEarned: $totalEarned, totalWithdrawn: $totalWithdrawn, currency: $currency, transactions: $transactions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerWalletModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.lockedBalance, lockedBalance) ||
                other.lockedBalance == lockedBalance) &&
            (identical(other.totalEarned, totalEarned) ||
                other.totalEarned == totalEarned) &&
            (identical(other.totalWithdrawn, totalWithdrawn) ||
                other.totalWithdrawn == totalWithdrawn) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality().equals(
              other._transactions,
              _transactions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    availableBalance,
    lockedBalance,
    totalEarned,
    totalWithdrawn,
    currency,
    const DeepCollectionEquality().hash(_transactions),
  );

  /// Create a copy of PartnerWalletModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerWalletModelImplCopyWith<_$PartnerWalletModelImpl> get copyWith =>
      __$$PartnerWalletModelImplCopyWithImpl<_$PartnerWalletModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerWalletModelImplToJson(this);
  }
}

abstract class _PartnerWalletModel implements PartnerWalletModel {
  const factory _PartnerWalletModel({
    required final String id,
    required final String partnerId,
    @JsonKey(fromJson: _toDouble) final double availableBalance,
    @JsonKey(fromJson: _toDouble) final double lockedBalance,
    @JsonKey(fromJson: _toDouble) final double totalEarned,
    @JsonKey(fromJson: _toDouble) final double totalWithdrawn,
    final String currency,
    final List<WalletTransactionModel> transactions,
  }) = _$PartnerWalletModelImpl;

  factory _PartnerWalletModel.fromJson(Map<String, dynamic> json) =
      _$PartnerWalletModelImpl.fromJson;

  @override
  String get id;
  @override
  String get partnerId;
  @override
  @JsonKey(fromJson: _toDouble)
  double get availableBalance;
  @override
  @JsonKey(fromJson: _toDouble)
  double get lockedBalance;
  @override
  @JsonKey(fromJson: _toDouble)
  double get totalEarned;
  @override
  @JsonKey(fromJson: _toDouble)
  double get totalWithdrawn;
  @override
  String get currency;
  @override
  List<WalletTransactionModel> get transactions;

  /// Create a copy of PartnerWalletModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerWalletModelImplCopyWith<_$PartnerWalletModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
