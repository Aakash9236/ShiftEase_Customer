import 'package:customer_app/core/core.dart';

class CustomerBookingsRepository {
  CustomerBookingsRepository(this._client);

  final ApiClient _client;

  Future<BookingModel> createHomeServiceBooking({
    required String serviceCategoryId,
    required String cityId,
    required DateTime scheduledAt,
    required String pickupAddressId,
    required List<Map<String, dynamic>> items,
    String? specialInstructions,
    String? couponCode,
  }) async {
    final env = await _client.post(
      ApiPaths.bookingHomeService,
      data: {
        'serviceCategoryId': serviceCategoryId,
        'cityId': cityId,
        'scheduledAt': scheduledAt.toUtc().toIso8601String(),
        'pickupAddressId': pickupAddressId,
        'items': items,
        if (specialInstructions != null && specialInstructions.trim().isNotEmpty)
          'specialInstructions': specialInstructions.trim(),
        if (couponCode != null && couponCode.trim().isNotEmpty)
          'couponCode': couponCode.trim().toUpperCase(),
      },
      parser: (raw) => BookingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<BookingModel> createShiftingBooking({
    required String bookingType,
    required String serviceCategoryId,
    required String cityId,
    required DateTime scheduledAt,
    required String pickupAddressId,
    required String dropAddressId,
    required String vehicleTypeId,
    required double distanceKm,
    required List<Map<String, dynamic>> inventoryItems,
    required Map<String, dynamic> laborDetails,
    String? specialInstructions,
    String? couponCode,
  }) async {
    final env = await _client.post(
      ApiPaths.bookingShifting,
      data: {
        'bookingType': bookingType,
        'serviceCategoryId': serviceCategoryId,
        'cityId': cityId,
        'scheduledAt': scheduledAt.toUtc().toIso8601String(),
        'pickupAddressId': pickupAddressId,
        'dropAddressId': dropAddressId,
        'vehicleTypeId': vehicleTypeId,
        'distanceKm': distanceKm,
        'inventoryItems': inventoryItems,
        'laborDetails': laborDetails,
        if (specialInstructions != null && specialInstructions.trim().isNotEmpty)
          'specialInstructions': specialInstructions.trim(),
        if (couponCode != null && couponCode.trim().isNotEmpty)
          'couponCode': couponCode.trim().toUpperCase(),
      },
      parser: (raw) => BookingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<BookingModel> createVehicleRentalBooking({
    required String serviceCategoryId,
    required String cityId,
    required DateTime scheduledAt,
    required String pickupAddressId,
    String? dropAddressId,
    required String vehicleTypeId,
    required double distanceKm,
    int estimatedDurationMinutes = 120,
    String? specialInstructions,
    String? couponCode,
  }) async {
    final env = await _client.post(
      ApiPaths.bookingVehicleRental,
      data: {
        'serviceCategoryId': serviceCategoryId,
        'cityId': cityId,
        'scheduledAt': scheduledAt.toUtc().toIso8601String(),
        'pickupAddressId': pickupAddressId,
        if (dropAddressId != null && dropAddressId.isNotEmpty) 'dropAddressId': dropAddressId,
        'vehicleTypeId': vehicleTypeId,
        'distanceKm': distanceKm,
        'estimatedDurationMinutes': estimatedDurationMinutes,
        if (specialInstructions != null && specialInstructions.trim().isNotEmpty)
          'specialInstructions': specialInstructions.trim(),
        if (couponCode != null && couponCode.trim().isNotEmpty)
          'couponCode': couponCode.trim().toUpperCase(),
      },
      parser: (raw) => BookingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<PaginatedResult<BookingModel>> listBookings({
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    final env = await _client.get(
      ApiPaths.bookings,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (status != null && status.isNotEmpty) 'status': status,
      },
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => BookingModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return PaginatedResult(
      items: env.data,
      meta: env.meta != null
          ? PaginationMeta.fromJson(env.meta!)
          : PaginationMeta(total: env.data.length, page: page, limit: limit, totalPages: 1),
    );
  }

  Future<BookingModel> getBookingById(String bookingId) async {
    final env = await _client.get(
      ApiPaths.bookingById(bookingId),
      parser: (raw) => BookingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<BookingModel> cancelBooking(String bookingId, String reason) async {
    final env = await _client.patch(
      ApiPaths.bookingCancel(bookingId),
      data: {'reason': reason.trim()},
      parser: (raw) => BookingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<LiveTrackingModel> getLiveTracking(String bookingId) async {
    final env = await _client.get(
      ApiPaths.bookingLiveTracking(bookingId),
      parser: (raw) => LiveTrackingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }
}
