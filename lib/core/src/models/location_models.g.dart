// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CityModelImpl _$$CityModelImplFromJson(Map<String, dynamic> json) =>
    _$CityModelImpl(
      id: json['id'] as String,
      countryCode: json['countryCode'] as String? ?? 'IN',
      stateName: json['stateName'] as String,
      cityName: json['cityName'] as String,
      citySlug: json['citySlug'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$CityModelImplToJson(_$CityModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'countryCode': instance.countryCode,
      'stateName': instance.stateName,
      'cityName': instance.cityName,
      'citySlug': instance.citySlug,
      'isActive': instance.isActive,
    };

_$AreaModelImpl _$$AreaModelImplFromJson(Map<String, dynamic> json) =>
    _$AreaModelImpl(
      id: json['id'] as String,
      cityId: json['cityId'] as String,
      areaName: json['areaName'] as String,
      postalCode: json['postalCode'] as String?,
      latitude: _toNullableDouble(json['latitude']),
      longitude: _toNullableDouble(json['longitude']),
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$AreaModelImplToJson(_$AreaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cityId': instance.cityId,
      'areaName': instance.areaName,
      'postalCode': instance.postalCode,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'isActive': instance.isActive,
    };

_$UserAddressModelImpl _$$UserAddressModelImplFromJson(
  Map<String, dynamic> json,
) => _$UserAddressModelImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  cityId: json['cityId'] as String,
  areaId: json['areaId'] as String?,
  cityName: json['cityName'] as String?,
  areaName: json['areaName'] as String?,
  addressType: json['addressType'] as String? ?? 'HOME',
  addressLine1: json['addressLine1'] as String,
  addressLine2: json['addressLine2'] as String?,
  landmark: json['landmark'] as String?,
  postalCode: json['postalCode'] as String,
  latitude: _toDouble(json['latitude']),
  longitude: _toDouble(json['longitude']),
  isDefault: json['isDefault'] as bool? ?? false,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$$UserAddressModelImplToJson(
  _$UserAddressModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'cityId': instance.cityId,
  'areaId': instance.areaId,
  'cityName': instance.cityName,
  'areaName': instance.areaName,
  'addressType': instance.addressType,
  'addressLine1': instance.addressLine1,
  'addressLine2': instance.addressLine2,
  'landmark': instance.landmark,
  'postalCode': instance.postalCode,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'isDefault': instance.isDefault,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};
