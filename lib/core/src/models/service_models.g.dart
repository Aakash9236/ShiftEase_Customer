// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceCategoryModelImpl _$$ServiceCategoryModelImplFromJson(
  Map<String, dynamic> json,
) => _$ServiceCategoryModelImpl(
  id: json['id'] as String,
  parentCategoryId: json['parentCategoryId'] as String?,
  categoryCode: json['categoryCode'] as String,
  categoryName: json['categoryName'] as String,
  description: json['description'] as String?,
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$$ServiceCategoryModelImplToJson(
  _$ServiceCategoryModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'parentCategoryId': instance.parentCategoryId,
  'categoryCode': instance.categoryCode,
  'categoryName': instance.categoryName,
  'description': instance.description,
  'isActive': instance.isActive,
};

_$ServiceRateCardModelImpl _$$ServiceRateCardModelImplFromJson(
  Map<String, dynamic> json,
) => _$ServiceRateCardModelImpl(
  id: json['id'] as String,
  cityId: json['cityId'] as String,
  visitingCharge: json['visitingCharge'] == null
      ? 0
      : _numToDouble(json['visitingCharge']),
  baseServiceCharge: json['baseServiceCharge'] == null
      ? 0
      : _numToDouble(json['baseServiceCharge']),
  hourlyCharge: _numToNullableDouble(json['hourlyCharge']),
  minimumCharge: json['minimumCharge'] == null
      ? 0
      : _numToDouble(json['minimumCharge']),
);

Map<String, dynamic> _$$ServiceRateCardModelImplToJson(
  _$ServiceRateCardModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'cityId': instance.cityId,
  'visitingCharge': instance.visitingCharge,
  'baseServiceCharge': instance.baseServiceCharge,
  'hourlyCharge': instance.hourlyCharge,
  'minimumCharge': instance.minimumCharge,
};

_$ServiceCategoryRefImpl _$$ServiceCategoryRefImplFromJson(
  Map<String, dynamic> json,
) => _$ServiceCategoryRefImpl(
  id: json['id'] as String,
  categoryCode: json['categoryCode'] as String,
  categoryName: json['categoryName'] as String,
);

Map<String, dynamic> _$$ServiceCategoryRefImplToJson(
  _$ServiceCategoryRefImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'categoryCode': instance.categoryCode,
  'categoryName': instance.categoryName,
};

_$ServiceItemModelImpl _$$ServiceItemModelImplFromJson(
  Map<String, dynamic> json,
) => _$ServiceItemModelImpl(
  id: json['id'] as String,
  serviceCategoryId: json['serviceCategoryId'] as String,
  category: json['category'] == null
      ? null
      : ServiceCategoryRef.fromJson(json['category'] as Map<String, dynamic>),
  serviceCode: json['serviceCode'] as String,
  serviceName: json['serviceName'] as String,
  description: json['description'] as String?,
  durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 60,
  rateCards:
      (json['rateCards'] as List<dynamic>?)
          ?.map((e) => ServiceRateCardModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ServiceRateCardModel>[],
);

Map<String, dynamic> _$$ServiceItemModelImplToJson(
  _$ServiceItemModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'serviceCategoryId': instance.serviceCategoryId,
  'category': instance.category,
  'serviceCode': instance.serviceCode,
  'serviceName': instance.serviceName,
  'description': instance.description,
  'durationMinutes': instance.durationMinutes,
  'rateCards': instance.rateCards,
};

_$AppliedCouponInfoImpl _$$AppliedCouponInfoImplFromJson(
  Map<String, dynamic> json,
) => _$AppliedCouponInfoImpl(
  id: json['id'] as String,
  couponCode: json['couponCode'] as String,
  discountType: json['discountType'] as String,
);

Map<String, dynamic> _$$AppliedCouponInfoImplToJson(
  _$AppliedCouponInfoImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'couponCode': instance.couponCode,
  'discountType': instance.discountType,
};

_$EstimateItemBreakdownImpl _$$EstimateItemBreakdownImplFromJson(
  Map<String, dynamic> json,
) => _$EstimateItemBreakdownImpl(
  serviceId: json['serviceId'] as String,
  serviceName: json['serviceName'] as String,
  quantity: (json['quantity'] as num).toInt(),
  unitPrice: _numToDouble(json['unitPrice']),
  totalPrice: _numToDouble(json['totalPrice']),
);

Map<String, dynamic> _$$EstimateItemBreakdownImplToJson(
  _$EstimateItemBreakdownImpl instance,
) => <String, dynamic>{
  'serviceId': instance.serviceId,
  'serviceName': instance.serviceName,
  'quantity': instance.quantity,
  'unitPrice': instance.unitPrice,
  'totalPrice': instance.totalPrice,
};

_$EstimateInventoryBreakdownImpl _$$EstimateInventoryBreakdownImplFromJson(
  Map<String, dynamic> json,
) => _$EstimateInventoryBreakdownImpl(
  inventoryItemId: json['inventoryItemId'] as String,
  itemName: json['itemName'] as String,
  quantity: (json['quantity'] as num).toInt(),
  itemVolumeCuft: _numToDouble(json['itemVolumeCuft']),
  packingCharge: _numToDouble(json['packingCharge']),
);

Map<String, dynamic> _$$EstimateInventoryBreakdownImplToJson(
  _$EstimateInventoryBreakdownImpl instance,
) => <String, dynamic>{
  'inventoryItemId': instance.inventoryItemId,
  'itemName': instance.itemName,
  'quantity': instance.quantity,
  'itemVolumeCuft': instance.itemVolumeCuft,
  'packingCharge': instance.packingCharge,
};

_$FareEstimateModelImpl _$$FareEstimateModelImplFromJson(
  Map<String, dynamic> json,
) => _$FareEstimateModelImpl(
  bookingType: json['bookingType'] as String,
  currency: json['currency'] as String? ?? 'INR',
  baseFare: json['baseFare'] == null ? 0 : _numToDouble(json['baseFare']),
  distanceFare: json['distanceFare'] == null
      ? 0
      : _numToDouble(json['distanceFare']),
  itemsFare: json['itemsFare'] == null ? 0 : _numToDouble(json['itemsFare']),
  inventoryVolumeFare: json['inventoryVolumeFare'] == null
      ? 0
      : _numToDouble(json['inventoryVolumeFare']),
  laborCharge: json['laborCharge'] == null
      ? 0
      : _numToDouble(json['laborCharge']),
  floorCharge: json['floorCharge'] == null
      ? 0
      : _numToDouble(json['floorCharge']),
  packingCharge: json['packingCharge'] == null
      ? 0
      : _numToDouble(json['packingCharge']),
  waitingCharge: json['waitingCharge'] == null
      ? 0
      : _numToDouble(json['waitingCharge']),
  surgeCharge: json['surgeCharge'] == null
      ? 0
      : _numToDouble(json['surgeCharge']),
  discountAmount: json['discountAmount'] == null
      ? 0
      : _numToDouble(json['discountAmount']),
  taxesAndFees: json['taxesAndFees'] == null
      ? 0
      : _numToDouble(json['taxesAndFees']),
  totalFare: json['totalFare'] == null ? 0 : _numToDouble(json['totalFare']),
  appliedCoupon: json['appliedCoupon'] == null
      ? null
      : AppliedCouponInfo.fromJson(
          json['appliedCoupon'] as Map<String, dynamic>,
        ),
  itemBreakdowns:
      (json['itemBreakdowns'] as List<dynamic>?)
          ?.map(
            (e) => EstimateItemBreakdown.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <EstimateItemBreakdown>[],
  inventoryBreakdowns:
      (json['inventoryBreakdowns'] as List<dynamic>?)
          ?.map(
            (e) =>
                EstimateInventoryBreakdown.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <EstimateInventoryBreakdown>[],
);

Map<String, dynamic> _$$FareEstimateModelImplToJson(
  _$FareEstimateModelImpl instance,
) => <String, dynamic>{
  'bookingType': instance.bookingType,
  'currency': instance.currency,
  'baseFare': instance.baseFare,
  'distanceFare': instance.distanceFare,
  'itemsFare': instance.itemsFare,
  'inventoryVolumeFare': instance.inventoryVolumeFare,
  'laborCharge': instance.laborCharge,
  'floorCharge': instance.floorCharge,
  'packingCharge': instance.packingCharge,
  'waitingCharge': instance.waitingCharge,
  'surgeCharge': instance.surgeCharge,
  'discountAmount': instance.discountAmount,
  'taxesAndFees': instance.taxesAndFees,
  'totalFare': instance.totalFare,
  'appliedCoupon': instance.appliedCoupon,
  'itemBreakdowns': instance.itemBreakdowns,
  'inventoryBreakdowns': instance.inventoryBreakdowns,
};

_$CouponValidationModelImpl _$$CouponValidationModelImplFromJson(
  Map<String, dynamic> json,
) => _$CouponValidationModelImpl(
  couponId: json['couponId'] as String,
  couponCode: json['couponCode'] as String,
  discountType: json['discountType'] as String,
  discountAmount: _numToDouble(json['discountAmount']),
  finalAmountBeforeTax: _numToDouble(json['finalAmountBeforeTax']),
);

Map<String, dynamic> _$$CouponValidationModelImplToJson(
  _$CouponValidationModelImpl instance,
) => <String, dynamic>{
  'couponId': instance.couponId,
  'couponCode': instance.couponCode,
  'discountType': instance.discountType,
  'discountAmount': instance.discountAmount,
  'finalAmountBeforeTax': instance.finalAmountBeforeTax,
};

_$InventoryItemModelImpl _$$InventoryItemModelImplFromJson(
  Map<String, dynamic> json,
) => _$InventoryItemModelImpl(
  id: json['id'] as String,
  itemName: json['itemName'] as String,
  estimatedVolumeCuft: json['estimatedVolumeCuft'] == null
      ? 0
      : _numToDouble(json['estimatedVolumeCuft']),
  estimatedWeightKg: _numToNullableDouble(json['estimatedWeightKg']),
  requiresDismantling: json['requiresDismantling'] as bool? ?? false,
  fragile: json['fragile'] as bool? ?? false,
  basePackingCharge: json['basePackingCharge'] == null
      ? 0
      : _numToDouble(json['basePackingCharge']),
);

Map<String, dynamic> _$$InventoryItemModelImplToJson(
  _$InventoryItemModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemName': instance.itemName,
  'estimatedVolumeCuft': instance.estimatedVolumeCuft,
  'estimatedWeightKg': instance.estimatedWeightKg,
  'requiresDismantling': instance.requiresDismantling,
  'fragile': instance.fragile,
  'basePackingCharge': instance.basePackingCharge,
};

_$InventoryCategoryModelImpl _$$InventoryCategoryModelImplFromJson(
  Map<String, dynamic> json,
) => _$InventoryCategoryModelImpl(
  id: json['id'] as String,
  categoryName: json['categoryName'] as String,
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => InventoryItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <InventoryItemModel>[],
);

Map<String, dynamic> _$$InventoryCategoryModelImplToJson(
  _$InventoryCategoryModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'categoryName': instance.categoryName,
  'displayOrder': instance.displayOrder,
  'items': instance.items,
};

_$VehicleTypeModelImpl _$$VehicleTypeModelImplFromJson(
  Map<String, dynamic> json,
) => _$VehicleTypeModelImpl(
  id: json['id'] as String,
  serviceCategoryId: json['serviceCategoryId'] as String,
  typeCode: json['typeCode'] as String,
  typeName: json['typeName'] as String,
  displayName: json['displayName'] as String?,
  capacityKg: json['capacityKg'] == null ? 0 : _numToDouble(json['capacityKg']),
  volumeCuft: _numToNullableDouble(json['volumeCuft']),
  baseFare: json['baseFare'] == null ? 0 : _numToDouble(json['baseFare']),
  perKmRate: json['perKmRate'] == null ? 0 : _numToDouble(json['perKmRate']),
  perMinuteRate: json['perMinuteRate'] == null
      ? 0
      : _numToDouble(json['perMinuteRate']),
  iconUrl: json['iconUrl'] as String?,
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$$VehicleTypeModelImplToJson(
  _$VehicleTypeModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'serviceCategoryId': instance.serviceCategoryId,
  'typeCode': instance.typeCode,
  'typeName': instance.typeName,
  'displayName': instance.displayName,
  'capacityKg': instance.capacityKg,
  'volumeCuft': instance.volumeCuft,
  'baseFare': instance.baseFare,
  'perKmRate': instance.perKmRate,
  'perMinuteRate': instance.perMinuteRate,
  'iconUrl': instance.iconUrl,
  'isActive': instance.isActive,
};
