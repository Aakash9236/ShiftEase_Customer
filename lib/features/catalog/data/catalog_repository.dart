import 'package:customer_app/core/core.dart';

class CatalogRepository {
  CatalogRepository(this._client);

  final ApiClient _client;

  Future<List<ServiceCategoryModel>> getCategories() async {
    final env = await _client.get(
      ApiPaths.serviceCategories,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => ServiceCategoryModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<ServiceItemModel>> getServices({
    String? categoryId,
    String? cityId,
  }) async {
    final env = await _client.get(
      ApiPaths.services,
      queryParameters: {
        if (categoryId != null && categoryId.isNotEmpty) 'categoryId': categoryId,
        if (cityId != null && cityId.isNotEmpty) 'cityId': cityId,
      },
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => ServiceItemModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<InventoryCategoryModel>> getShiftingInventory() async {
    final env = await _client.get(
      ApiPaths.shiftingInventory,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => InventoryCategoryModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<VehicleTypeModel>> getVehicleTypes() async {
    final env = await _client.get(
      ApiPaths.shiftingVehicleTypes,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => VehicleTypeModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<CouponValidationModel> validateCoupon({
    required String couponCode,
    required double bookingAmount,
  }) async {
    final env = await _client.post(
      ApiPaths.validateCoupon,
      data: {
        'couponCode': couponCode.trim().toUpperCase(),
        'bookingAmount': bookingAmount,
      },
      parser: (raw) => CouponValidationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<FareEstimateModel> estimateFare({
    required String bookingType,
    required String cityId,
    required String serviceCategoryId,
    String? vehicleTypeId,
    double distanceKm = 0,
    List<Map<String, dynamic>>? items,
    List<Map<String, dynamic>>? inventoryItems,
    int helpersCount = 0,
    int pickupFloor = 0,
    int dropFloor = 0,
    bool pickupHasElevator = false,
    bool dropHasElevator = false,
    String? couponCode,
  }) async {
    final env = await _client.post(
      ApiPaths.estimateFare,
      data: {
        'bookingType': bookingType,
        'cityId': cityId,
        'serviceCategoryId': serviceCategoryId,
        'vehicleTypeId': ?vehicleTypeId,
        'distanceKm': distanceKm,
        'items': ?items,
        'inventoryItems': ?inventoryItems,
        'helpersCount': helpersCount,
        'pickupFloor': pickupFloor,
        'dropFloor': dropFloor,
        'pickupHasElevator': pickupHasElevator,
        'dropHasElevator': dropHasElevator,
        if (couponCode != null && couponCode.trim().isNotEmpty)
          'couponCode': couponCode.trim().toUpperCase(),
      },
      parser: (raw) => FareEstimateModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<NearbyPartnerModel>> findNearbyPartners({
    required double latitude,
    required double longitude,
    double radiusKm = 15,
    int limit = 20,
  }) async {
    final env = await _client.get(
      ApiPaths.trackingNearby,
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'radiusKm': radiusKm,
        'limit': limit,
      },
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => NearbyPartnerModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }
}
