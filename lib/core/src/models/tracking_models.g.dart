// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracking_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrackingPartnerRefImpl _$$TrackingPartnerRefImplFromJson(
  Map<String, dynamic> json,
) => _$TrackingPartnerRefImpl(
  partnerId: json['partnerId'] as String,
  businessName: json['businessName'] as String,
);

Map<String, dynamic> _$$TrackingPartnerRefImplToJson(
  _$TrackingPartnerRefImpl instance,
) => <String, dynamic>{
  'partnerId': instance.partnerId,
  'businessName': instance.businessName,
};

_$TrackingWorkerRefImpl _$$TrackingWorkerRefImplFromJson(
  Map<String, dynamic> json,
) => _$TrackingWorkerRefImpl(
  workerId: json['workerId'] as String,
  firstName: json['firstName'] as String,
);

Map<String, dynamic> _$$TrackingWorkerRefImplToJson(
  _$TrackingWorkerRefImpl instance,
) => <String, dynamic>{
  'workerId': instance.workerId,
  'firstName': instance.firstName,
};

_$TrackingPointImpl _$$TrackingPointImplFromJson(Map<String, dynamic> json) =>
    _$TrackingPointImpl(
      latitude: _toDouble(json['latitude']),
      longitude: _toDouble(json['longitude']),
      heading: _toNullableDouble(json['heading']),
      speedKph: _toNullableDouble(json['speedKph']),
      recordedAt: json['recordedAt'] as String,
    );

Map<String, dynamic> _$$TrackingPointImplToJson(_$TrackingPointImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'heading': instance.heading,
      'speedKph': instance.speedKph,
      'recordedAt': instance.recordedAt,
    };

_$LiveTrackingModelImpl _$$LiveTrackingModelImplFromJson(
  Map<String, dynamic> json,
) => _$LiveTrackingModelImpl(
  bookingId: json['bookingId'] as String,
  bookingStatus: json['bookingStatus'] as String,
  assignedPartner: json['assignedPartner'] == null
      ? null
      : TrackingPartnerRef.fromJson(
          json['assignedPartner'] as Map<String, dynamic>,
        ),
  assignedWorker: json['assignedWorker'] == null
      ? null
      : TrackingWorkerRef.fromJson(
          json['assignedWorker'] as Map<String, dynamic>,
        ),
  liveLocation: json['liveLocation'] == null
      ? null
      : TrackingPoint.fromJson(json['liveLocation'] as Map<String, dynamic>),
  breadcrumbs:
      (json['breadcrumbs'] as List<dynamic>?)
          ?.map((e) => TrackingPoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TrackingPoint>[],
);

Map<String, dynamic> _$$LiveTrackingModelImplToJson(
  _$LiveTrackingModelImpl instance,
) => <String, dynamic>{
  'bookingId': instance.bookingId,
  'bookingStatus': instance.bookingStatus,
  'assignedPartner': instance.assignedPartner,
  'assignedWorker': instance.assignedWorker,
  'liveLocation': instance.liveLocation,
  'breadcrumbs': instance.breadcrumbs,
};

_$NearbyPartnerModelImpl _$$NearbyPartnerModelImplFromJson(
  Map<String, dynamic> json,
) => _$NearbyPartnerModelImpl(
  partnerId: json['partnerId'] as String,
  businessName: json['businessName'] as String,
  distanceKm: _toDouble(json['distanceKm']),
  latitude: _toDouble(json['latitude']),
  longitude: _toDouble(json['longitude']),
  lastHeartbeatAt: json['lastHeartbeatAt'] as String,
);

Map<String, dynamic> _$$NearbyPartnerModelImplToJson(
  _$NearbyPartnerModelImpl instance,
) => <String, dynamic>{
  'partnerId': instance.partnerId,
  'businessName': instance.businessName,
  'distanceKm': instance.distanceKm,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'lastHeartbeatAt': instance.lastHeartbeatAt,
};

_$PartnerAvailabilityStateImpl _$$PartnerAvailabilityStateImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerAvailabilityStateImpl(
  partnerId: json['partnerId'] as String,
  isOnline: json['isOnline'] as bool? ?? false,
  isBusy: json['isBusy'] as bool? ?? false,
  currentBookingId: json['currentBookingId'] as String?,
  lastHeartbeatAt: json['lastHeartbeatAt'] as String,
);

Map<String, dynamic> _$$PartnerAvailabilityStateImplToJson(
  _$PartnerAvailabilityStateImpl instance,
) => <String, dynamic>{
  'partnerId': instance.partnerId,
  'isOnline': instance.isOnline,
  'isBusy': instance.isBusy,
  'currentBookingId': instance.currentBookingId,
  'lastHeartbeatAt': instance.lastHeartbeatAt,
};
