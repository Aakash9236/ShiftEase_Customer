import '../models/location_models.dart';
import '../network/api_paths.dart';
import '../network/dio_client.dart';

class LocationsRepository {
  LocationsRepository(this._client);

  final ApiClient _client;

  Future<List<CityModel>> getActiveCities() async {
    final env = await _client.get(
      ApiPaths.cities,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => CityModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<AreaModel>> getCityAreas(String cityId) async {
    final env = await _client.get(
      ApiPaths.cityAreas(cityId),
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => AreaModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<UserAddressModel>> getMyAddresses() async {
    final env = await _client.get(
      ApiPaths.addresses,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => UserAddressModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<UserAddressModel> createAddress({
    required String cityId,
    String? areaId,
    required String addressType,
    required String addressLine1,
    String? addressLine2,
    String? landmark,
    required String postalCode,
    required double latitude,
    required double longitude,
    bool isDefault = false,
  }) async {
    final env = await _client.post(
      ApiPaths.addresses,
      data: {
        'cityId': cityId,
        if (areaId != null && areaId.isNotEmpty) 'areaId': areaId,
        'addressType': addressType,
        'addressLine1': addressLine1.trim(),
        if (addressLine2 != null && addressLine2.trim().isNotEmpty)
          'addressLine2': addressLine2.trim(),
        if (landmark != null && landmark.trim().isNotEmpty) 'landmark': landmark.trim(),
        'postalCode': postalCode.trim(),
        'latitude': latitude,
        'longitude': longitude,
        'isDefault': isDefault,
      },
      parser: (raw) => UserAddressModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<UserAddressModel> updateAddress(
    String addressId,
    Map<String, dynamic> patch,
  ) async {
    final env = await _client.patch(
      ApiPaths.addressById(addressId),
      data: patch,
      parser: (raw) => UserAddressModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<void> deleteAddress(String addressId) async {
    await _client.delete(ApiPaths.addressById(addressId), parser: (raw) => raw);
  }

  Future<UserAddressModel> setDefaultAddress(String addressId) async {
    final env = await _client.patch(
      ApiPaths.addressDefault(addressId),
      parser: (raw) => UserAddressModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }
}
