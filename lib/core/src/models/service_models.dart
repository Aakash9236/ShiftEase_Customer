import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_models.freezed.dart';
part 'service_models.g.dart';

double _numToDouble(Object? v) =>
    v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

double? _numToNullableDouble(Object? v) =>
    v == null ? null : (v is num ? v.toDouble() : double.tryParse(v.toString()));

@freezed
class ServiceCategoryModel with _$ServiceCategoryModel {
  const factory ServiceCategoryModel({
    required String id,
    String? parentCategoryId,
    required String categoryCode,
    required String categoryName,
    String? description,
    @Default(true) bool isActive,
  }) = _ServiceCategoryModel;

  factory ServiceCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryModelFromJson(json);
}

@freezed
class ServiceRateCardModel with _$ServiceRateCardModel {
  const factory ServiceRateCardModel({
    required String id,
    required String cityId,
    @JsonKey(fromJson: _numToDouble) @Default(0) double visitingCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double baseServiceCharge,
    @JsonKey(fromJson: _numToNullableDouble) double? hourlyCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double minimumCharge,
  }) = _ServiceRateCardModel;

  factory ServiceRateCardModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceRateCardModelFromJson(json);
}

@freezed
class ServiceCategoryRef with _$ServiceCategoryRef {
  const factory ServiceCategoryRef({
    required String id,
    required String categoryCode,
    required String categoryName,
  }) = _ServiceCategoryRef;

  factory ServiceCategoryRef.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryRefFromJson(json);
}

@freezed
class ServiceItemModel with _$ServiceItemModel {
  const factory ServiceItemModel({
    required String id,
    required String serviceCategoryId,
    ServiceCategoryRef? category,
    required String serviceCode,
    required String serviceName,
    String? description,
    @Default(60) int durationMinutes,
    @Default(<ServiceRateCardModel>[]) List<ServiceRateCardModel> rateCards,
  }) = _ServiceItemModel;

  factory ServiceItemModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceItemModelFromJson(json);
}

@freezed
class AppliedCouponInfo with _$AppliedCouponInfo {
  const factory AppliedCouponInfo({
    required String id,
    required String couponCode,
    required String discountType,
  }) = _AppliedCouponInfo;

  factory AppliedCouponInfo.fromJson(Map<String, dynamic> json) =>
      _$AppliedCouponInfoFromJson(json);
}

@freezed
class EstimateItemBreakdown with _$EstimateItemBreakdown {
  const factory EstimateItemBreakdown({
    required String serviceId,
    required String serviceName,
    required int quantity,
    @JsonKey(fromJson: _numToDouble) required double unitPrice,
    @JsonKey(fromJson: _numToDouble) required double totalPrice,
  }) = _EstimateItemBreakdown;

  factory EstimateItemBreakdown.fromJson(Map<String, dynamic> json) =>
      _$EstimateItemBreakdownFromJson(json);
}

@freezed
class EstimateInventoryBreakdown with _$EstimateInventoryBreakdown {
  const factory EstimateInventoryBreakdown({
    required String inventoryItemId,
    required String itemName,
    required int quantity,
    @JsonKey(fromJson: _numToDouble) required double itemVolumeCuft,
    @JsonKey(fromJson: _numToDouble) required double packingCharge,
  }) = _EstimateInventoryBreakdown;

  factory EstimateInventoryBreakdown.fromJson(Map<String, dynamic> json) =>
      _$EstimateInventoryBreakdownFromJson(json);
}

@freezed
class FareEstimateModel with _$FareEstimateModel {
  const factory FareEstimateModel({
    required String bookingType,
    @Default('INR') String currency,
    @JsonKey(fromJson: _numToDouble) @Default(0) double baseFare,
    @JsonKey(fromJson: _numToDouble) @Default(0) double distanceFare,
    @JsonKey(fromJson: _numToDouble) @Default(0) double itemsFare,
    @JsonKey(fromJson: _numToDouble) @Default(0) double inventoryVolumeFare,
    @JsonKey(fromJson: _numToDouble) @Default(0) double laborCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double floorCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double packingCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double waitingCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double surgeCharge,
    @JsonKey(fromJson: _numToDouble) @Default(0) double discountAmount,
    @JsonKey(fromJson: _numToDouble) @Default(0) double taxesAndFees,
    @JsonKey(fromJson: _numToDouble) @Default(0) double totalFare,
    AppliedCouponInfo? appliedCoupon,
    @Default(<EstimateItemBreakdown>[]) List<EstimateItemBreakdown> itemBreakdowns,
    @Default(<EstimateInventoryBreakdown>[]) List<EstimateInventoryBreakdown> inventoryBreakdowns,
  }) = _FareEstimateModel;

  factory FareEstimateModel.fromJson(Map<String, dynamic> json) =>
      _$FareEstimateModelFromJson(json);
}

@freezed
class CouponValidationModel with _$CouponValidationModel {
  const factory CouponValidationModel({
    required String couponId,
    required String couponCode,
    required String discountType,
    @JsonKey(fromJson: _numToDouble) required double discountAmount,
    @JsonKey(fromJson: _numToDouble) required double finalAmountBeforeTax,
  }) = _CouponValidationModel;

  factory CouponValidationModel.fromJson(Map<String, dynamic> json) =>
      _$CouponValidationModelFromJson(json);
}

@freezed
class InventoryItemModel with _$InventoryItemModel {
  const factory InventoryItemModel({
    required String id,
    required String itemName,
    @JsonKey(fromJson: _numToDouble) @Default(0) double estimatedVolumeCuft,
    @JsonKey(fromJson: _numToNullableDouble) double? estimatedWeightKg,
    @Default(false) bool requiresDismantling,
    @Default(false) bool fragile,
    @JsonKey(fromJson: _numToDouble) @Default(0) double basePackingCharge,
  }) = _InventoryItemModel;

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemModelFromJson(json);
}

@freezed
class InventoryCategoryModel with _$InventoryCategoryModel {
  const factory InventoryCategoryModel({
    required String id,
    required String categoryName,
    @Default(0) int displayOrder,
    @Default(<InventoryItemModel>[]) List<InventoryItemModel> items,
  }) = _InventoryCategoryModel;

  factory InventoryCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCategoryModelFromJson(json);
}

@freezed
class VehicleTypeModel with _$VehicleTypeModel {
  const factory VehicleTypeModel({
    required String id,
    required String serviceCategoryId,
    required String typeCode,
    required String typeName,
    String? displayName,
    @JsonKey(fromJson: _numToDouble) @Default(0) double capacityKg,
    @JsonKey(fromJson: _numToNullableDouble) double? volumeCuft,
    @JsonKey(fromJson: _numToDouble) @Default(0) double baseFare,
    @JsonKey(fromJson: _numToDouble) @Default(0) double perKmRate,
    @JsonKey(fromJson: _numToDouble) @Default(0) double perMinuteRate,
    String? iconUrl,
    @Default(true) bool isActive,
  }) = _VehicleTypeModel;

  factory VehicleTypeModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleTypeModelFromJson(json);
}
