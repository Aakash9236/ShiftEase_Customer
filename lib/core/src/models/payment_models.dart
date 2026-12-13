import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_models.freezed.dart';
part 'payment_models.g.dart';

double _toDouble(Object? v) =>
    v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

@freezed
class RefundModel with _$RefundModel {
  const factory RefundModel({
    required String id,
    @JsonKey(fromJson: _toDouble) required double refundAmount,
    required String refundReason,
    required String refundStatus,
    String? processedAt,
  }) = _RefundModel;

  factory RefundModel.fromJson(Map<String, dynamic> json) =>
      _$RefundModelFromJson(json);
}

@freezed
class PaymentModel with _$PaymentModel {
  const factory PaymentModel({
    required String id,
    required String bookingId,
    required String paymentMethod,
    required String paymentStatus,
    @JsonKey(fromJson: _toDouble) required double amount,
    @Default('INR') String currency,
    String? gatewayName,
    String? gatewayOrderId,
    String? gatewayPaymentId,
    required String idempotencyKey,
    String? paidAt,
    required String createdAt,
    @Default(<RefundModel>[]) List<RefundModel> refunds,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);
}

@freezed
class WalletTransactionModel with _$WalletTransactionModel {
  const factory WalletTransactionModel({
    required String id,
    String? bookingId,
    required String transactionType,
    @JsonKey(fromJson: _toDouble) required double amount,
    @JsonKey(fromJson: _toDouble) required double openingBalance,
    @JsonKey(fromJson: _toDouble) required double closingBalance,
    String? referenceId,
    String? description,
    required String createdAt,
  }) = _WalletTransactionModel;

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$WalletTransactionModelFromJson(json);
}

@freezed
class PartnerWalletModel with _$PartnerWalletModel {
  const factory PartnerWalletModel({
    required String id,
    required String partnerId,
    @JsonKey(fromJson: _toDouble) @Default(0) double availableBalance,
    @JsonKey(fromJson: _toDouble) @Default(0) double lockedBalance,
    @JsonKey(fromJson: _toDouble) @Default(0) double totalEarned,
    @JsonKey(fromJson: _toDouble) @Default(0) double totalWithdrawn,
    @Default('INR') String currency,
    @Default(<WalletTransactionModel>[]) List<WalletTransactionModel> transactions,
  }) = _PartnerWalletModel;

  factory PartnerWalletModel.fromJson(Map<String, dynamic> json) =>
      _$PartnerWalletModelFromJson(json);
}
