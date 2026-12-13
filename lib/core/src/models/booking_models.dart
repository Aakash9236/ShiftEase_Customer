import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_models.freezed.dart';
part 'booking_models.g.dart';

double _toDouble(Object? v) =>
    v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

double? _toNullableDouble(Object? v) =>
    v == null ? null : (v is num ? v.toDouble() : double.tryParse(v.toString()));

@freezed
class FareBreakdownModel with _$FareBreakdownModel {
  const factory FareBreakdownModel({
    required String id,
    @JsonKey(fromJson: _toDouble) @Default(0) double baseFare,
    @JsonKey(fromJson: _toDouble) @Default(0) double distanceFare,
    @JsonKey(fromJson: _toDouble) @Default(0) double itemsFare,
    @JsonKey(fromJson: _toDouble) @Default(0) double inventoryVolumeFare,
    @JsonKey(fromJson: _toDouble) @Default(0) double laborCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double floorCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double packingCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double waitingCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double surgeCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double discountAmount,
    @JsonKey(fromJson: _toDouble) @Default(0) double taxesAndFees,
    @JsonKey(fromJson: _toDouble) @Default(0) double totalFare,
  }) = _FareBreakdownModel;

  factory FareBreakdownModel.fromJson(Map<String, dynamic> json) =>
      _$FareBreakdownModelFromJson(json);
}

@freezed
class BookingItemModel with _$BookingItemModel {
  const factory BookingItemModel({
    required String id,
    required String serviceId,
    required int quantity,
    @JsonKey(fromJson: _toDouble) @Default(0) double unitPrice,
    @JsonKey(fromJson: _toDouble) @Default(0) double totalPrice,
  }) = _BookingItemModel;

  factory BookingItemModel.fromJson(Map<String, dynamic> json) =>
      _$BookingItemModelFromJson(json);
}

@freezed
class BookingInventoryItemModel with _$BookingInventoryItemModel {
  const factory BookingInventoryItemModel({
    required String id,
    required String inventoryItemId,
    required int quantity,
    @Default(true) bool needsPacking,
    @Default(false) bool needsDismantling,
    @JsonKey(fromJson: _toDouble) @Default(0) double itemVolumeCuft,
    @JsonKey(fromJson: _toDouble) @Default(0) double packingCharge,
  }) = _BookingInventoryItemModel;

  factory BookingInventoryItemModel.fromJson(Map<String, dynamic> json) =>
      _$BookingInventoryItemModelFromJson(json);
}

@freezed
class BookingLaborModel with _$BookingLaborModel {
  const factory BookingLaborModel({
    @Default(0) int pickupFloor,
    @Default(false) bool pickupHasElevator,
    @Default(0) int dropFloor,
    @Default(false) bool dropHasElevator,
    @Default(0) int helpersCountRequested,
    @JsonKey(fromJson: _toDouble) @Default(0) double laborCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double floorCharge,
    @JsonKey(fromJson: _toDouble) @Default(0) double packingCharge,
  }) = _BookingLaborModel;

  factory BookingLaborModel.fromJson(Map<String, dynamic> json) =>
      _$BookingLaborModelFromJson(json);
}

@freezed
class BookingAssignmentModel with _$BookingAssignmentModel {
  const factory BookingAssignmentModel({
    required String id,
    String? partnerId,
    String? workerId,
    required String roleAssigned,
    required String assignmentStatus,
    required String assignedAt,
    String? respondedAt,
  }) = _BookingAssignmentModel;

  factory BookingAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$BookingAssignmentModelFromJson(json);
}

@freezed
class BookingStatusHistoryModel with _$BookingStatusHistoryModel {
  const factory BookingStatusHistoryModel({
    required String id,
    String? fromStatus,
    required String toStatus,
    String? changedBy,
    String? comment,
    required String changedAt,
  }) = _BookingStatusHistoryModel;

  factory BookingStatusHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$BookingStatusHistoryModelFromJson(json);
}

@freezed
class BookingModel with _$BookingModel {
  const factory BookingModel({
    required String id,
    required String bookingNumber,
    required String customerId,
    required String serviceCategoryId,
    required String cityId,
    required String bookingType,
    required String bookingStatus,
    required String scheduledAt,
    required String pickupAddressId,
    String? dropAddressId,
    String? vehicleTypeId,
    String? couponId,
    String? specialInstructions,
    int? estimatedDurationMinutes,
    String? cancellationReason,
    String? cancelledAt,
    String? completedAt,
    required String createdAt,
    required String updatedAt,
    FareBreakdownModel? fareBreakdown,
    @Default(<BookingItemModel>[]) List<BookingItemModel> bookingItems,
    @Default(<BookingInventoryItemModel>[]) List<BookingInventoryItemModel> inventoryItems,
    BookingLaborModel? laborDetails,
    @Default(<BookingAssignmentModel>[]) List<BookingAssignmentModel> assignments,
    @Default(<BookingStatusHistoryModel>[]) List<BookingStatusHistoryModel> statusHistory,
  }) = _BookingModel;

  factory BookingModel.fromJson(Map<String, dynamic> json) =>
      _$BookingModelFromJson(json);
}

@freezed
class DispatchOfferModel with _$DispatchOfferModel {
  const factory DispatchOfferModel({
    required String assignmentId,
    required String bookingId,
    required String bookingNumber,
    required String bookingType,
    required String scheduledAt,
    required String assignmentStatus,
    @JsonKey(fromJson: _toNullableDouble) double? totalFare,
    required String assignedAt,
  }) = _DispatchOfferModel;

  factory DispatchOfferModel.fromJson(Map<String, dynamic> json) =>
      _$DispatchOfferModelFromJson(json);
}
