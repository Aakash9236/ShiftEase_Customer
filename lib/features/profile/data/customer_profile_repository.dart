import 'package:customer_app/core/core.dart';

class CustomerProfileRepository {
  CustomerProfileRepository(this._client);

  final ApiClient _client;

  Future<CustomerProfileModel> getProfile() async {
    final env = await _client.get(
      ApiPaths.customerProfile,
      parser: (raw) => CustomerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<CustomerProfileModel> saveProfile({
    required String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
  }) async {
    final env = await _client.post(
      ApiPaths.customerProfile,
      data: {
        'firstName': firstName.trim(),
        if (lastName != null && lastName.trim().isNotEmpty) 'lastName': lastName.trim(),
        if (dateOfBirth != null && dateOfBirth.trim().isNotEmpty) 'dateOfBirth': dateOfBirth.trim(),
        'gender': ?gender,
        if (profileImageUrl != null && profileImageUrl.trim().isNotEmpty)
          'profileImageUrl': profileImageUrl.trim(),
      },
      parser: (raw) => CustomerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<CustomerProfileModel> updateProfile({
    String? firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
  }) async {
    final env = await _client.patch(
      ApiPaths.customerProfile,
      data: {
        if (firstName != null && firstName.trim().isNotEmpty) 'firstName': firstName.trim(),
        if (lastName != null) 'lastName': lastName.trim().isEmpty ? null : lastName.trim(),
        if (dateOfBirth != null) 'dateOfBirth': dateOfBirth.trim().isEmpty ? null : dateOfBirth.trim(),
        'gender': ?gender,
      },
      parser: (raw) => CustomerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }
}
