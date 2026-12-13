import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_models.freezed.dart';
part 'location_models.g.dart';

double _toDouble(Object? val) {
  if (val is num) return val.toDouble();
  return double.tryParse(val?.toString() ?? '') ?? 0;
}

double? _toNullableDouble(Object? val) {
  if (val == null) return null;
  if (val is num) return val.toDouble();
  return double.tryParse(val.toString());
}

@freezed
class CityModel with _$CityModel {
  const factory CityModel({
    required String id,
    @Default('IN') String countryCode,
    required String stateName,
    required String cityName,
    String? citySlug,
    @Default(true) bool isActive,
  }) = _CityModel;

  factory CityModel.fromJson(Map<String, dynamic> json) =>
      _$CityModelFromJson(json);
}

@freezed
class AreaModel with _$AreaModel {
  const factory AreaModel({
    required String id,
    required String cityId,
    required String areaName,
    String? postalCode,
    @JsonKey(fromJson: _toNullableDouble) double? latitude,
    @JsonKey(fromJson: _toNullableDouble) double? longitude,
    @Default(true) bool isActive,
  }) = _AreaModel;

  factory AreaModel.fromJson(Map<String, dynamic> json) =>
      _$AreaModelFromJson(json);
}

@freezed
class UserAddressModel with _$UserAddressModel {
  const factory UserAddressModel({
    required String id,
    required String userId,
    required String cityId,
    String? areaId,
    String? cityName,
    String? areaName,
    @Default('HOME') String addressType,
    required String addressLine1,
    String? addressLine2,
    String? landmark,
    required String postalCode,
    @JsonKey(fromJson: _toDouble) required double latitude,
    @JsonKey(fromJson: _toDouble) required double longitude,
    @Default(false) bool isDefault,
    String? createdAt,
    String? updatedAt,
  }) = _UserAddressModel;

  factory UserAddressModel.fromJson(Map<String, dynamic> json) =>
      _$UserAddressModelFromJson(json);
}
