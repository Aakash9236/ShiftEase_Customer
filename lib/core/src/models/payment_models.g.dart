// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RefundModelImpl _$$RefundModelImplFromJson(Map<String, dynamic> json) =>
    _$RefundModelImpl(
      id: json['id'] as String,
      refundAmount: _toDouble(json['refundAmount']),
      refundReason: json['refundReason'] as String,
      refundStatus: json['refundStatus'] as String,
      processedAt: json['processedAt'] as String?,
    );

Map<String, dynamic> _$$RefundModelImplToJson(_$RefundModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'refundAmount': instance.refundAmount,
      'refundReason': instance.refundReason,
      'refundStatus': instance.refundStatus,
      'processedAt': instance.processedAt,
    };

_$PaymentModelImpl _$$PaymentModelImplFromJson(Map<String, dynamic> json) =>
    _$PaymentModelImpl(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      paymentMethod: json['paymentMethod'] as String,
      paymentStatus: json['paymentStatus'] as String,
      amount: _toDouble(json['amount']),
      currency: json['currency'] as String? ?? 'INR',
      gatewayName: json['gatewayName'] as String?,
      gatewayOrderId: json['gatewayOrderId'] as String?,
      gatewayPaymentId: json['gatewayPaymentId'] as String?,
      idempotencyKey: json['idempotencyKey'] as String,
      paidAt: json['paidAt'] as String?,
      createdAt: json['createdAt'] as String,
      refunds:
          (json['refunds'] as List<dynamic>?)
              ?.map((e) => RefundModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <RefundModel>[],
    );

Map<String, dynamic> _$$PaymentModelImplToJson(_$PaymentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'paymentMethod': instance.paymentMethod,
      'paymentStatus': instance.paymentStatus,
      'amount': instance.amount,
      'currency': instance.currency,
      'gatewayName': instance.gatewayName,
      'gatewayOrderId': instance.gatewayOrderId,
      'gatewayPaymentId': instance.gatewayPaymentId,
      'idempotencyKey': instance.idempotencyKey,
      'paidAt': instance.paidAt,
      'createdAt': instance.createdAt,
      'refunds': instance.refunds,
    };

_$WalletTransactionModelImpl _$$WalletTransactionModelImplFromJson(
  Map<String, dynamic> json,
) => _$WalletTransactionModelImpl(
  id: json['id'] as String,
  bookingId: json['bookingId'] as String?,
  transactionType: json['transactionType'] as String,
  amount: _toDouble(json['amount']),
  openingBalance: _toDouble(json['openingBalance']),
  closingBalance: _toDouble(json['closingBalance']),
  referenceId: json['referenceId'] as String?,
  description: json['description'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$$WalletTransactionModelImplToJson(
  _$WalletTransactionModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'bookingId': instance.bookingId,
  'transactionType': instance.transactionType,
  'amount': instance.amount,
  'openingBalance': instance.openingBalance,
  'closingBalance': instance.closingBalance,
  'referenceId': instance.referenceId,
  'description': instance.description,
  'createdAt': instance.createdAt,
};

_$PartnerWalletModelImpl _$$PartnerWalletModelImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerWalletModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String,
  availableBalance: json['availableBalance'] == null
      ? 0
      : _toDouble(json['availableBalance']),
  lockedBalance: json['lockedBalance'] == null
      ? 0
      : _toDouble(json['lockedBalance']),
  totalEarned: json['totalEarned'] == null ? 0 : _toDouble(json['totalEarned']),
  totalWithdrawn: json['totalWithdrawn'] == null
      ? 0
      : _toDouble(json['totalWithdrawn']),
  currency: json['currency'] as String? ?? 'INR',
  transactions:
      (json['transactions'] as List<dynamic>?)
          ?.map(
            (e) => WalletTransactionModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WalletTransactionModel>[],
);

Map<String, dynamic> _$$PartnerWalletModelImplToJson(
  _$PartnerWalletModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'availableBalance': instance.availableBalance,
  'lockedBalance': instance.lockedBalance,
  'totalEarned': instance.totalEarned,
  'totalWithdrawn': instance.totalWithdrawn,
  'currency': instance.currency,
  'transactions': instance.transactions,
};
