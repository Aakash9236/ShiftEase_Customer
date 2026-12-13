import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
class RoleStatus with _$RoleStatus {
  const factory RoleStatus({
    required String role,
    String? approvalStatus,
    @Default(false) bool isOperational,
  }) = _RoleStatus;

  factory RoleStatus.fromJson(Map<String, dynamic> json) =>
      _$RoleStatusFromJson(json);
}

@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String mobileNumber,
    String? email,
    @Default('ACTIVE') String accountStatus,
    @Default(true) bool isMobileVerified,
    String? activeRole,
    @Default(<String>[]) List<String> roles,
    RoleStatus? roleStatus,
    String? createdAt,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}

@freezed
class AuthTokens with _$AuthTokens {
  const factory AuthTokens({
    required String accessToken,
    String? refreshToken,
    String? expiresIn,
    @Default('Bearer') String tokenType,
  }) = _AuthTokens;

  factory AuthTokens.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensFromJson(json);
}

@freezed
class OtpRequestResult with _$OtpRequestResult {
  const factory OtpRequestResult({
    required String mobileNumber,
    @Default(300) int expiresInSeconds,
    @Default(60) int cooldownSeconds,
    @Default('OTP sent successfully.') String message,
    String? devMockOtp,
  }) = _OtpRequestResult;

  factory OtpRequestResult.fromJson(Map<String, dynamic> json) =>
      _$OtpRequestResultFromJson(json);
}

@freezed
class OtpVerifyResult with _$OtpVerifyResult {
  const factory OtpVerifyResult({
    @Default(false) bool isNewUser,
    required AuthUser user,
    required AuthTokens tokens,
  }) = _OtpVerifyResult;

  factory OtpVerifyResult.fromJson(Map<String, dynamic> json) =>
      _$OtpVerifyResultFromJson(json);
}

@freezed
class SwitchRoleResult with _$SwitchRoleResult {
  const factory SwitchRoleResult({
    required String activeRole,
    @Default(<String>[]) List<String> availableRoles,
    RoleStatus? roleStatus,
    required AuthTokens tokens,
  }) = _SwitchRoleResult;

  factory SwitchRoleResult.fromJson(Map<String, dynamic> json) =>
      _$SwitchRoleResultFromJson(json);
}

@freezed
class UserRoleItem with _$UserRoleItem {
  const factory UserRoleItem({
    required String roleName,
    String? description,
    String? assignedAt,
    @Default('ACTIVE') String status,
    @Default(false) bool isOperational,
    @Default(false) bool isActiveContext,
  }) = _UserRoleItem;

  factory UserRoleItem.fromJson(Map<String, dynamic> json) =>
      _$UserRoleItemFromJson(json);
}

@freezed
class CustomerProfileModel with _$CustomerProfileModel {
  const factory CustomerProfileModel({
    required String id,
    required String userId,
    required String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? createdAt,
    String? updatedAt,
  }) = _CustomerProfileModel;

  factory CustomerProfileModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerProfileModelFromJson(json);
}
