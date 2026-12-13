// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoleStatusImpl _$$RoleStatusImplFromJson(Map<String, dynamic> json) =>
    _$RoleStatusImpl(
      role: json['role'] as String,
      approvalStatus: json['approvalStatus'] as String?,
      isOperational: json['isOperational'] as bool? ?? false,
    );

Map<String, dynamic> _$$RoleStatusImplToJson(_$RoleStatusImpl instance) =>
    <String, dynamic>{
      'role': instance.role,
      'approvalStatus': instance.approvalStatus,
      'isOperational': instance.isOperational,
    };

_$AuthUserImpl _$$AuthUserImplFromJson(Map<String, dynamic> json) =>
    _$AuthUserImpl(
      id: json['id'] as String,
      mobileNumber: json['mobileNumber'] as String,
      email: json['email'] as String?,
      accountStatus: json['accountStatus'] as String? ?? 'ACTIVE',
      isMobileVerified: json['isMobileVerified'] as bool? ?? true,
      activeRole: json['activeRole'] as String?,
      roles:
          (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      roleStatus: json['roleStatus'] == null
          ? null
          : RoleStatus.fromJson(json['roleStatus'] as Map<String, dynamic>),
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$$AuthUserImplToJson(_$AuthUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mobileNumber': instance.mobileNumber,
      'email': instance.email,
      'accountStatus': instance.accountStatus,
      'isMobileVerified': instance.isMobileVerified,
      'activeRole': instance.activeRole,
      'roles': instance.roles,
      'roleStatus': instance.roleStatus,
      'createdAt': instance.createdAt,
    };

_$AuthTokensImpl _$$AuthTokensImplFromJson(Map<String, dynamic> json) =>
    _$AuthTokensImpl(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String?,
      expiresIn: json['expiresIn'] as String?,
      tokenType: json['tokenType'] as String? ?? 'Bearer',
    );

Map<String, dynamic> _$$AuthTokensImplToJson(_$AuthTokensImpl instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiresIn': instance.expiresIn,
      'tokenType': instance.tokenType,
    };

_$OtpRequestResultImpl _$$OtpRequestResultImplFromJson(
  Map<String, dynamic> json,
) => _$OtpRequestResultImpl(
  mobileNumber: json['mobileNumber'] as String,
  expiresInSeconds: (json['expiresInSeconds'] as num?)?.toInt() ?? 300,
  cooldownSeconds: (json['cooldownSeconds'] as num?)?.toInt() ?? 60,
  message: json['message'] as String? ?? 'OTP sent successfully.',
  devMockOtp: json['devMockOtp'] as String?,
);

Map<String, dynamic> _$$OtpRequestResultImplToJson(
  _$OtpRequestResultImpl instance,
) => <String, dynamic>{
  'mobileNumber': instance.mobileNumber,
  'expiresInSeconds': instance.expiresInSeconds,
  'cooldownSeconds': instance.cooldownSeconds,
  'message': instance.message,
  'devMockOtp': instance.devMockOtp,
};

_$OtpVerifyResultImpl _$$OtpVerifyResultImplFromJson(
  Map<String, dynamic> json,
) => _$OtpVerifyResultImpl(
  isNewUser: json['isNewUser'] as bool? ?? false,
  user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
  tokens: AuthTokens.fromJson(json['tokens'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$OtpVerifyResultImplToJson(
  _$OtpVerifyResultImpl instance,
) => <String, dynamic>{
  'isNewUser': instance.isNewUser,
  'user': instance.user,
  'tokens': instance.tokens,
};

_$SwitchRoleResultImpl _$$SwitchRoleResultImplFromJson(
  Map<String, dynamic> json,
) => _$SwitchRoleResultImpl(
  activeRole: json['activeRole'] as String,
  availableRoles:
      (json['availableRoles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  roleStatus: json['roleStatus'] == null
      ? null
      : RoleStatus.fromJson(json['roleStatus'] as Map<String, dynamic>),
  tokens: AuthTokens.fromJson(json['tokens'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$SwitchRoleResultImplToJson(
  _$SwitchRoleResultImpl instance,
) => <String, dynamic>{
  'activeRole': instance.activeRole,
  'availableRoles': instance.availableRoles,
  'roleStatus': instance.roleStatus,
  'tokens': instance.tokens,
};

_$UserRoleItemImpl _$$UserRoleItemImplFromJson(Map<String, dynamic> json) =>
    _$UserRoleItemImpl(
      roleName: json['roleName'] as String,
      description: json['description'] as String?,
      assignedAt: json['assignedAt'] as String?,
      status: json['status'] as String? ?? 'ACTIVE',
      isOperational: json['isOperational'] as bool? ?? false,
      isActiveContext: json['isActiveContext'] as bool? ?? false,
    );

Map<String, dynamic> _$$UserRoleItemImplToJson(_$UserRoleItemImpl instance) =>
    <String, dynamic>{
      'roleName': instance.roleName,
      'description': instance.description,
      'assignedAt': instance.assignedAt,
      'status': instance.status,
      'isOperational': instance.isOperational,
      'isActiveContext': instance.isActiveContext,
    };

_$CustomerProfileModelImpl _$$CustomerProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$CustomerProfileModelImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  gender: json['gender'] as String?,
  profileImageUrl: json['profileImageUrl'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$$CustomerProfileModelImplToJson(
  _$CustomerProfileModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'dateOfBirth': instance.dateOfBirth,
  'gender': instance.gender,
  'profileImageUrl': instance.profileImageUrl,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};
