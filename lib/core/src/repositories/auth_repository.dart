import '../models/auth_models.dart';
import '../network/api_paths.dart';
import '../network/dio_client.dart';
import '../utils/validators.dart';

class AuthRepository {
  AuthRepository(this._client);

  final ApiClient _client;

  Future<OtpRequestResult> requestOtp(
    String mobileNumber, {
    String purpose = 'AUTHENTICATION',
  }) async {
    final normalized = AppValidators.normalizeIndianMobile(mobileNumber);
    final env = await _client.post(
      ApiPaths.otpRequest,
      data: {'mobileNumber': normalized, 'purpose': purpose},
      parser: (raw) => OtpRequestResult.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<OtpVerifyResult> verifyOtp({
    required String mobileNumber,
    required String otp,
    String? deviceId,
    String? deviceName,
  }) async {
    final normalized = AppValidators.normalizeIndianMobile(mobileNumber);
    final env = await _client.post(
      ApiPaths.otpVerify,
      data: {
        'mobileNumber': normalized,
        'otp': otp.trim(),
        'deviceId': ?deviceId,
        'deviceName': ?deviceName,
      },
      parser: (raw) => OtpVerifyResult.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<SwitchRoleResult> switchRole(String role) async {
    final env = await _client.post(
      ApiPaths.switchRole,
      data: {'role': role.toUpperCase()},
      parser: (raw) => SwitchRoleResult.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<AuthUser> getMe() async {
    final env = await _client.get(
      ApiPaths.authMe,
      parser: (raw) => AuthUser.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<UserRoleItem>> getMyRoles() async {
    final env = await _client.get(
      ApiPaths.userRoles,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => UserRoleItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<Map<String, dynamic>> getUserDetails() async {
    final env = await _client.get(
      ApiPaths.usersMe,
      parser: (raw) => Map<String, dynamic>.from(raw! as Map),
    );
    return env.data;
  }

  Future<void> updateEmail(String email) async {
    await _client.patch(
      ApiPaths.usersMe,
      data: {'email': email.trim()},
      parser: (raw) => raw,
    );
  }

  Future<void> deactivateAccount() async {
    await _client.delete(ApiPaths.usersMe, parser: (raw) => raw);
  }

  Future<void> logout() async {
    await _client.post(ApiPaths.logout, parser: (raw) => raw);
  }

  Future<void> logoutAll() async {
    await _client.post(ApiPaths.logoutAll, parser: (raw) => raw);
  }
}
