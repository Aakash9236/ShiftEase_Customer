import 'package:freezed_annotation/freezed_annotation.dart';

part 'tracking_models.freezed.dart';
part 'tracking_models.g.dart';

double _toDouble(Object? v) =>
    v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

double? _toNullableDouble(Object? v) =>
    v == null ? null : (v is num ? v.toDouble() : double.tryParse(v.toString()));

@freezed
class TrackingPartnerRef with _$TrackingPartnerRef {
  const factory TrackingPartnerRef({
    required String partnerId,
    required String businessName,
  }) = _TrackingPartnerRef;

  factory TrackingPartnerRef.fromJson(Map<String, dynamic> json) =>
      _$TrackingPartnerRefFromJson(json);
}

@freezed
class TrackingWorkerRef with _$TrackingWorkerRef {
  const factory TrackingWorkerRef({
    required String workerId,
    required String firstName,
  }) = _TrackingWorkerRef;

  factory TrackingWorkerRef.fromJson(Map<String, dynamic> json) =>
      _$TrackingWorkerRefFromJson(json);
}

@freezed
class TrackingPoint with _$TrackingPoint {
  const factory TrackingPoint({
    @JsonKey(fromJson: _toDouble) required double latitude,
    @JsonKey(fromJson: _toDouble) required double longitude,
    @JsonKey(fromJson: _toNullableDouble) double? heading,
    @JsonKey(fromJson: _toNullableDouble) double? speedKph,
    required String recordedAt,
  }) = _TrackingPoint;

  factory TrackingPoint.fromJson(Map<String, dynamic> json) =>
      _$TrackingPointFromJson(json);
}

@freezed
class LiveTrackingModel with _$LiveTrackingModel {
  const factory LiveTrackingModel({
    required String bookingId,
    required String bookingStatus,
    TrackingPartnerRef? assignedPartner,
    TrackingWorkerRef? assignedWorker,
    TrackingPoint? liveLocation,
    @Default(<TrackingPoint>[]) List<TrackingPoint> breadcrumbs,
  }) = _LiveTrackingModel;

  factory LiveTrackingModel.fromJson(Map<String, dynamic> json) =>
      _$LiveTrackingModelFromJson(json);
}

@freezed
class NearbyPartnerModel with _$NearbyPartnerModel {
  const factory NearbyPartnerModel({
    required String partnerId,
    required String businessName,
    @JsonKey(fromJson: _toDouble) required double distanceKm,
    @JsonKey(fromJson: _toDouble) required double latitude,
    @JsonKey(fromJson: _toDouble) required double longitude,
    required String lastHeartbeatAt,
  }) = _NearbyPartnerModel;

  factory NearbyPartnerModel.fromJson(Map<String, dynamic> json) =>
      _$NearbyPartnerModelFromJson(json);
}

@freezed
class PartnerAvailabilityState with _$PartnerAvailabilityState {
  const factory PartnerAvailabilityState({
    required String partnerId,
    @Default(false) bool isOnline,
    @Default(false) bool isBusy,
    String? currentBookingId,
    required String lastHeartbeatAt,
  }) = _PartnerAvailabilityState;

  factory PartnerAvailabilityState.fromJson(Map<String, dynamic> json) =>
      _$PartnerAvailabilityStateFromJson(json);
}
