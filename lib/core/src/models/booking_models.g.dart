// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FareBreakdownModelImpl _$$FareBreakdownModelImplFromJson(
  Map<String, dynamic> json,
) => _$FareBreakdownModelImpl(
  id: json['id'] as String,
  baseFare: json['baseFare'] == null ? 0 : _toDouble(json['baseFare']),
  distanceFare: json['distanceFare'] == null
      ? 0
      : _toDouble(json['distanceFare']),
  itemsFare: json['itemsFare'] == null ? 0 : _toDouble(json['itemsFare']),
  inventoryVolumeFare: json['inventoryVolumeFare'] == null
      ? 0
      : _toDouble(json['inventoryVolumeFare']),
  laborCharge: json['laborCharge'] == null ? 0 : _toDouble(json['laborCharge']),
  floorCharge: json['floorCharge'] == null ? 0 : _toDouble(json['floorCharge']),
  packingCharge: json['packingCharge'] == null
      ? 0
      : _toDouble(json['packingCharge']),
  waitingCharge: json['waitingCharge'] == null
      ? 0
      : _toDouble(json['waitingCharge']),
  surgeCharge: json['surgeCharge'] == null ? 0 : _toDouble(json['surgeCharge']),
  discountAmount: json['discountAmount'] == null
      ? 0
      : _toDouble(json['discountAmount']),
  taxesAndFees: json['taxesAndFees'] == null
      ? 0
      : _toDouble(json['taxesAndFees']),
  totalFare: json['totalFare'] == null ? 0 : _toDouble(json['totalFare']),
);

Map<String, dynamic> _$$FareBreakdownModelImplToJson(
  _$FareBreakdownModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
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
};

_$BookingItemModelImpl _$$BookingItemModelImplFromJson(
  Map<String, dynamic> json,
) => _$BookingItemModelImpl(
  id: json['id'] as String,
  serviceId: json['serviceId'] as String,
  quantity: (json['quantity'] as num).toInt(),
  unitPrice: json['unitPrice'] == null ? 0 : _toDouble(json['unitPrice']),
  totalPrice: json['totalPrice'] == null ? 0 : _toDouble(json['totalPrice']),
);

Map<String, dynamic> _$$BookingItemModelImplToJson(
  _$BookingItemModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'serviceId': instance.serviceId,
  'quantity': instance.quantity,
  'unitPrice': instance.unitPrice,
  'totalPrice': instance.totalPrice,
};

_$BookingInventoryItemModelImpl _$$BookingInventoryItemModelImplFromJson(
  Map<String, dynamic> json,
) => _$BookingInventoryItemModelImpl(
  id: json['id'] as String,
  inventoryItemId: json['inventoryItemId'] as String,
  quantity: (json['quantity'] as num).toInt(),
  needsPacking: json['needsPacking'] as bool? ?? true,
  needsDismantling: json['needsDismantling'] as bool? ?? false,
  itemVolumeCuft: json['itemVolumeCuft'] == null
      ? 0
      : _toDouble(json['itemVolumeCuft']),
  packingCharge: json['packingCharge'] == null
      ? 0
      : _toDouble(json['packingCharge']),
);

Map<String, dynamic> _$$BookingInventoryItemModelImplToJson(
  _$BookingInventoryItemModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'inventoryItemId': instance.inventoryItemId,
  'quantity': instance.quantity,
  'needsPacking': instance.needsPacking,
  'needsDismantling': instance.needsDismantling,
  'itemVolumeCuft': instance.itemVolumeCuft,
  'packingCharge': instance.packingCharge,
};

_$BookingLaborModelImpl _$$BookingLaborModelImplFromJson(
  Map<String, dynamic> json,
) => _$BookingLaborModelImpl(
  pickupFloor: (json['pickupFloor'] as num?)?.toInt() ?? 0,
  pickupHasElevator: json['pickupHasElevator'] as bool? ?? false,
  dropFloor: (json['dropFloor'] as num?)?.toInt() ?? 0,
  dropHasElevator: json['dropHasElevator'] as bool? ?? false,
  helpersCountRequested: (json['helpersCountRequested'] as num?)?.toInt() ?? 0,
  laborCharge: json['laborCharge'] == null ? 0 : _toDouble(json['laborCharge']),
  floorCharge: json['floorCharge'] == null ? 0 : _toDouble(json['floorCharge']),
  packingCharge: json['packingCharge'] == null
      ? 0
      : _toDouble(json['packingCharge']),
);

Map<String, dynamic> _$$BookingLaborModelImplToJson(
  _$BookingLaborModelImpl instance,
) => <String, dynamic>{
  'pickupFloor': instance.pickupFloor,
  'pickupHasElevator': instance.pickupHasElevator,
  'dropFloor': instance.dropFloor,
  'dropHasElevator': instance.dropHasElevator,
  'helpersCountRequested': instance.helpersCountRequested,
  'laborCharge': instance.laborCharge,
  'floorCharge': instance.floorCharge,
  'packingCharge': instance.packingCharge,
};

_$BookingAssignmentModelImpl _$$BookingAssignmentModelImplFromJson(
  Map<String, dynamic> json,
) => _$BookingAssignmentModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String?,
  workerId: json['workerId'] as String?,
  roleAssigned: json['roleAssigned'] as String,
  assignmentStatus: json['assignmentStatus'] as String,
  assignedAt: json['assignedAt'] as String,
  respondedAt: json['respondedAt'] as String?,
);

Map<String, dynamic> _$$BookingAssignmentModelImplToJson(
  _$BookingAssignmentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'workerId': instance.workerId,
  'roleAssigned': instance.roleAssigned,
  'assignmentStatus': instance.assignmentStatus,
  'assignedAt': instance.assignedAt,
  'respondedAt': instance.respondedAt,
};

_$BookingStatusHistoryModelImpl _$$BookingStatusHistoryModelImplFromJson(
  Map<String, dynamic> json,
) => _$BookingStatusHistoryModelImpl(
  id: json['id'] as String,
  fromStatus: json['fromStatus'] as String?,
  toStatus: json['toStatus'] as String,
  changedBy: json['changedBy'] as String?,
  comment: json['comment'] as String?,
  changedAt: json['changedAt'] as String,
);

Map<String, dynamic> _$$BookingStatusHistoryModelImplToJson(
  _$BookingStatusHistoryModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'fromStatus': instance.fromStatus,
  'toStatus': instance.toStatus,
  'changedBy': instance.changedBy,
  'comment': instance.comment,
  'changedAt': instance.changedAt,
};

_$BookingModelImpl _$$BookingModelImplFromJson(
  Map<String, dynamic> json,
) => _$BookingModelImpl(
  id: json['id'] as String,
  bookingNumber: json['bookingNumber'] as String,
  customerId: json['customerId'] as String,
  serviceCategoryId: json['serviceCategoryId'] as String,
  cityId: json['cityId'] as String,
  bookingType: json['bookingType'] as String,
  bookingStatus: json['bookingStatus'] as String,
  scheduledAt: json['scheduledAt'] as String,
  pickupAddressId: json['pickupAddressId'] as String,
  dropAddressId: json['dropAddressId'] as String?,
  vehicleTypeId: json['vehicleTypeId'] as String?,
  couponId: json['couponId'] as String?,
  specialInstructions: json['specialInstructions'] as String?,
  estimatedDurationMinutes: (json['estimatedDurationMinutes'] as num?)?.toInt(),
  cancellationReason: json['cancellationReason'] as String?,
  cancelledAt: json['cancelledAt'] as String?,
  completedAt: json['completedAt'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  fareBreakdown: json['fareBreakdown'] == null
      ? null
      : FareBreakdownModel.fromJson(
          json['fareBreakdown'] as Map<String, dynamic>,
        ),
  bookingItems:
      (json['bookingItems'] as List<dynamic>?)
          ?.map((e) => BookingItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BookingItemModel>[],
  inventoryItems:
      (json['inventoryItems'] as List<dynamic>?)
          ?.map(
            (e) =>
                BookingInventoryItemModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <BookingInventoryItemModel>[],
  laborDetails: json['laborDetails'] == null
      ? null
      : BookingLaborModel.fromJson(
          json['laborDetails'] as Map<String, dynamic>,
        ),
  assignments:
      (json['assignments'] as List<dynamic>?)
          ?.map(
            (e) => BookingAssignmentModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <BookingAssignmentModel>[],
  statusHistory:
      (json['statusHistory'] as List<dynamic>?)
          ?.map(
            (e) =>
                BookingStatusHistoryModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <BookingStatusHistoryModel>[],
);

Map<String, dynamic> _$$BookingModelImplToJson(_$BookingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingNumber': instance.bookingNumber,
      'customerId': instance.customerId,
      'serviceCategoryId': instance.serviceCategoryId,
      'cityId': instance.cityId,
      'bookingType': instance.bookingType,
      'bookingStatus': instance.bookingStatus,
      'scheduledAt': instance.scheduledAt,
      'pickupAddressId': instance.pickupAddressId,
      'dropAddressId': instance.dropAddressId,
      'vehicleTypeId': instance.vehicleTypeId,
      'couponId': instance.couponId,
      'specialInstructions': instance.specialInstructions,
      'estimatedDurationMinutes': instance.estimatedDurationMinutes,
      'cancellationReason': instance.cancellationReason,
      'cancelledAt': instance.cancelledAt,
      'completedAt': instance.completedAt,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'fareBreakdown': instance.fareBreakdown,
      'bookingItems': instance.bookingItems,
      'inventoryItems': instance.inventoryItems,
      'laborDetails': instance.laborDetails,
      'assignments': instance.assignments,
      'statusHistory': instance.statusHistory,
    };

_$DispatchOfferModelImpl _$$DispatchOfferModelImplFromJson(
  Map<String, dynamic> json,
) => _$DispatchOfferModelImpl(
  assignmentId: json['assignmentId'] as String,
  bookingId: json['bookingId'] as String,
  bookingNumber: json['bookingNumber'] as String,
  bookingType: json['bookingType'] as String,
  scheduledAt: json['scheduledAt'] as String,
  assignmentStatus: json['assignmentStatus'] as String,
  totalFare: _toNullableDouble(json['totalFare']),
  assignedAt: json['assignedAt'] as String,
);

Map<String, dynamic> _$$DispatchOfferModelImplToJson(
  _$DispatchOfferModelImpl instance,
) => <String, dynamic>{
  'assignmentId': instance.assignmentId,
  'bookingId': instance.bookingId,
  'bookingNumber': instance.bookingNumber,
  'bookingType': instance.bookingType,
  'scheduledAt': instance.scheduledAt,
  'assignmentStatus': instance.assignmentStatus,
  'totalFare': instance.totalFare,
  'assignedAt': instance.assignedAt,
};
