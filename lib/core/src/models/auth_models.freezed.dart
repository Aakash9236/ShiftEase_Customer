// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RoleStatus _$RoleStatusFromJson(Map<String, dynamic> json) {
  return _RoleStatus.fromJson(json);
}

/// @nodoc
mixin _$RoleStatus {
  String get role => throw _privateConstructorUsedError;
  String? get approvalStatus => throw _privateConstructorUsedError;
  bool get isOperational => throw _privateConstructorUsedError;

  /// Serializes this RoleStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoleStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoleStatusCopyWith<RoleStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoleStatusCopyWith<$Res> {
  factory $RoleStatusCopyWith(
    RoleStatus value,
    $Res Function(RoleStatus) then,
  ) = _$RoleStatusCopyWithImpl<$Res, RoleStatus>;
  @useResult
  $Res call({String role, String? approvalStatus, bool isOperational});
}

/// @nodoc
class _$RoleStatusCopyWithImpl<$Res, $Val extends RoleStatus>
    implements $RoleStatusCopyWith<$Res> {
  _$RoleStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoleStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? role = null,
    Object? approvalStatus = freezed,
    Object? isOperational = null,
  }) {
    return _then(
      _value.copyWith(
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            approvalStatus: freezed == approvalStatus
                ? _value.approvalStatus
                : approvalStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            isOperational: null == isOperational
                ? _value.isOperational
                : isOperational // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RoleStatusImplCopyWith<$Res>
    implements $RoleStatusCopyWith<$Res> {
  factory _$$RoleStatusImplCopyWith(
    _$RoleStatusImpl value,
    $Res Function(_$RoleStatusImpl) then,
  ) = __$$RoleStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String role, String? approvalStatus, bool isOperational});
}

/// @nodoc
class __$$RoleStatusImplCopyWithImpl<$Res>
    extends _$RoleStatusCopyWithImpl<$Res, _$RoleStatusImpl>
    implements _$$RoleStatusImplCopyWith<$Res> {
  __$$RoleStatusImplCopyWithImpl(
    _$RoleStatusImpl _value,
    $Res Function(_$RoleStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RoleStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? role = null,
    Object? approvalStatus = freezed,
    Object? isOperational = null,
  }) {
    return _then(
      _$RoleStatusImpl(
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        approvalStatus: freezed == approvalStatus
            ? _value.approvalStatus
            : approvalStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        isOperational: null == isOperational
            ? _value.isOperational
            : isOperational // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RoleStatusImpl implements _RoleStatus {
  const _$RoleStatusImpl({
    required this.role,
    this.approvalStatus,
    this.isOperational = false,
  });

  factory _$RoleStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoleStatusImplFromJson(json);

  @override
  final String role;
  @override
  final String? approvalStatus;
  @override
  @JsonKey()
  final bool isOperational;

  @override
  String toString() {
    return 'RoleStatus(role: $role, approvalStatus: $approvalStatus, isOperational: $isOperational)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoleStatusImpl &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.approvalStatus, approvalStatus) ||
                other.approvalStatus == approvalStatus) &&
            (identical(other.isOperational, isOperational) ||
                other.isOperational == isOperational));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, role, approvalStatus, isOperational);

  /// Create a copy of RoleStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoleStatusImplCopyWith<_$RoleStatusImpl> get copyWith =>
      __$$RoleStatusImplCopyWithImpl<_$RoleStatusImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoleStatusImplToJson(this);
  }
}

abstract class _RoleStatus implements RoleStatus {
  const factory _RoleStatus({
    required final String role,
    final String? approvalStatus,
    final bool isOperational,
  }) = _$RoleStatusImpl;

  factory _RoleStatus.fromJson(Map<String, dynamic> json) =
      _$RoleStatusImpl.fromJson;

  @override
  String get role;
  @override
  String? get approvalStatus;
  @override
  bool get isOperational;

  /// Create a copy of RoleStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoleStatusImplCopyWith<_$RoleStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthUser _$AuthUserFromJson(Map<String, dynamic> json) {
  return _AuthUser.fromJson(json);
}

/// @nodoc
mixin _$AuthUser {
  String get id => throw _privateConstructorUsedError;
  String get mobileNumber => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String get accountStatus => throw _privateConstructorUsedError;
  bool get isMobileVerified => throw _privateConstructorUsedError;
  String? get activeRole => throw _privateConstructorUsedError;
  List<String> get roles => throw _privateConstructorUsedError;
  RoleStatus? get roleStatus => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AuthUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthUserCopyWith<AuthUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthUserCopyWith<$Res> {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) then) =
      _$AuthUserCopyWithImpl<$Res, AuthUser>;
  @useResult
  $Res call({
    String id,
    String mobileNumber,
    String? email,
    String accountStatus,
    bool isMobileVerified,
    String? activeRole,
    List<String> roles,
    RoleStatus? roleStatus,
    String? createdAt,
  });

  $RoleStatusCopyWith<$Res>? get roleStatus;
}

/// @nodoc
class _$AuthUserCopyWithImpl<$Res, $Val extends AuthUser>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mobileNumber = null,
    Object? email = freezed,
    Object? accountStatus = null,
    Object? isMobileVerified = null,
    Object? activeRole = freezed,
    Object? roles = null,
    Object? roleStatus = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            mobileNumber: null == mobileNumber
                ? _value.mobileNumber
                : mobileNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            accountStatus: null == accountStatus
                ? _value.accountStatus
                : accountStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            isMobileVerified: null == isMobileVerified
                ? _value.isMobileVerified
                : isMobileVerified // ignore: cast_nullable_to_non_nullable
                      as bool,
            activeRole: freezed == activeRole
                ? _value.activeRole
                : activeRole // ignore: cast_nullable_to_non_nullable
                      as String?,
            roles: null == roles
                ? _value.roles
                : roles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            roleStatus: freezed == roleStatus
                ? _value.roleStatus
                : roleStatus // ignore: cast_nullable_to_non_nullable
                      as RoleStatus?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RoleStatusCopyWith<$Res>? get roleStatus {
    if (_value.roleStatus == null) {
      return null;
    }

    return $RoleStatusCopyWith<$Res>(_value.roleStatus!, (value) {
      return _then(_value.copyWith(roleStatus: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthUserImplCopyWith<$Res>
    implements $AuthUserCopyWith<$Res> {
  factory _$$AuthUserImplCopyWith(
    _$AuthUserImpl value,
    $Res Function(_$AuthUserImpl) then,
  ) = __$$AuthUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String mobileNumber,
    String? email,
    String accountStatus,
    bool isMobileVerified,
    String? activeRole,
    List<String> roles,
    RoleStatus? roleStatus,
    String? createdAt,
  });

  @override
  $RoleStatusCopyWith<$Res>? get roleStatus;
}

/// @nodoc
class __$$AuthUserImplCopyWithImpl<$Res>
    extends _$AuthUserCopyWithImpl<$Res, _$AuthUserImpl>
    implements _$$AuthUserImplCopyWith<$Res> {
  __$$AuthUserImplCopyWithImpl(
    _$AuthUserImpl _value,
    $Res Function(_$AuthUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mobileNumber = null,
    Object? email = freezed,
    Object? accountStatus = null,
    Object? isMobileVerified = null,
    Object? activeRole = freezed,
    Object? roles = null,
    Object? roleStatus = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$AuthUserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        mobileNumber: null == mobileNumber
            ? _value.mobileNumber
            : mobileNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountStatus: null == accountStatus
            ? _value.accountStatus
            : accountStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        isMobileVerified: null == isMobileVerified
            ? _value.isMobileVerified
            : isMobileVerified // ignore: cast_nullable_to_non_nullable
                  as bool,
        activeRole: freezed == activeRole
            ? _value.activeRole
            : activeRole // ignore: cast_nullable_to_non_nullable
                  as String?,
        roles: null == roles
            ? _value._roles
            : roles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        roleStatus: freezed == roleStatus
            ? _value.roleStatus
            : roleStatus // ignore: cast_nullable_to_non_nullable
                  as RoleStatus?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthUserImpl implements _AuthUser {
  const _$AuthUserImpl({
    required this.id,
    required this.mobileNumber,
    this.email,
    this.accountStatus = 'ACTIVE',
    this.isMobileVerified = true,
    this.activeRole,
    final List<String> roles = const <String>[],
    this.roleStatus,
    this.createdAt,
  }) : _roles = roles;

  factory _$AuthUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthUserImplFromJson(json);

  @override
  final String id;
  @override
  final String mobileNumber;
  @override
  final String? email;
  @override
  @JsonKey()
  final String accountStatus;
  @override
  @JsonKey()
  final bool isMobileVerified;
  @override
  final String? activeRole;
  final List<String> _roles;
  @override
  @JsonKey()
  List<String> get roles {
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_roles);
  }

  @override
  final RoleStatus? roleStatus;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'AuthUser(id: $id, mobileNumber: $mobileNumber, email: $email, accountStatus: $accountStatus, isMobileVerified: $isMobileVerified, activeRole: $activeRole, roles: $roles, roleStatus: $roleStatus, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.accountStatus, accountStatus) ||
                other.accountStatus == accountStatus) &&
            (identical(other.isMobileVerified, isMobileVerified) ||
                other.isMobileVerified == isMobileVerified) &&
            (identical(other.activeRole, activeRole) ||
                other.activeRole == activeRole) &&
            const DeepCollectionEquality().equals(other._roles, _roles) &&
            (identical(other.roleStatus, roleStatus) ||
                other.roleStatus == roleStatus) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    mobileNumber,
    email,
    accountStatus,
    isMobileVerified,
    activeRole,
    const DeepCollectionEquality().hash(_roles),
    roleStatus,
    createdAt,
  );

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthUserImplCopyWith<_$AuthUserImpl> get copyWith =>
      __$$AuthUserImplCopyWithImpl<_$AuthUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthUserImplToJson(this);
  }
}

abstract class _AuthUser implements AuthUser {
  const factory _AuthUser({
    required final String id,
    required final String mobileNumber,
    final String? email,
    final String accountStatus,
    final bool isMobileVerified,
    final String? activeRole,
    final List<String> roles,
    final RoleStatus? roleStatus,
    final String? createdAt,
  }) = _$AuthUserImpl;

  factory _AuthUser.fromJson(Map<String, dynamic> json) =
      _$AuthUserImpl.fromJson;

  @override
  String get id;
  @override
  String get mobileNumber;
  @override
  String? get email;
  @override
  String get accountStatus;
  @override
  bool get isMobileVerified;
  @override
  String? get activeRole;
  @override
  List<String> get roles;
  @override
  RoleStatus? get roleStatus;
  @override
  String? get createdAt;

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthUserImplCopyWith<_$AuthUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthTokens _$AuthTokensFromJson(Map<String, dynamic> json) {
  return _AuthTokens.fromJson(json);
}

/// @nodoc
mixin _$AuthTokens {
  String get accessToken => throw _privateConstructorUsedError;
  String? get refreshToken => throw _privateConstructorUsedError;
  String? get expiresIn => throw _privateConstructorUsedError;
  String get tokenType => throw _privateConstructorUsedError;

  /// Serializes this AuthTokens to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthTokensCopyWith<AuthTokens> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthTokensCopyWith<$Res> {
  factory $AuthTokensCopyWith(
    AuthTokens value,
    $Res Function(AuthTokens) then,
  ) = _$AuthTokensCopyWithImpl<$Res, AuthTokens>;
  @useResult
  $Res call({
    String accessToken,
    String? refreshToken,
    String? expiresIn,
    String tokenType,
  });
}

/// @nodoc
class _$AuthTokensCopyWithImpl<$Res, $Val extends AuthTokens>
    implements $AuthTokensCopyWith<$Res> {
  _$AuthTokensCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = freezed,
    Object? expiresIn = freezed,
    Object? tokenType = null,
  }) {
    return _then(
      _value.copyWith(
            accessToken: null == accessToken
                ? _value.accessToken
                : accessToken // ignore: cast_nullable_to_non_nullable
                      as String,
            refreshToken: freezed == refreshToken
                ? _value.refreshToken
                : refreshToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiresIn: freezed == expiresIn
                ? _value.expiresIn
                : expiresIn // ignore: cast_nullable_to_non_nullable
                      as String?,
            tokenType: null == tokenType
                ? _value.tokenType
                : tokenType // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthTokensImplCopyWith<$Res>
    implements $AuthTokensCopyWith<$Res> {
  factory _$$AuthTokensImplCopyWith(
    _$AuthTokensImpl value,
    $Res Function(_$AuthTokensImpl) then,
  ) = __$$AuthTokensImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String accessToken,
    String? refreshToken,
    String? expiresIn,
    String tokenType,
  });
}

/// @nodoc
class __$$AuthTokensImplCopyWithImpl<$Res>
    extends _$AuthTokensCopyWithImpl<$Res, _$AuthTokensImpl>
    implements _$$AuthTokensImplCopyWith<$Res> {
  __$$AuthTokensImplCopyWithImpl(
    _$AuthTokensImpl _value,
    $Res Function(_$AuthTokensImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = freezed,
    Object? expiresIn = freezed,
    Object? tokenType = null,
  }) {
    return _then(
      _$AuthTokensImpl(
        accessToken: null == accessToken
            ? _value.accessToken
            : accessToken // ignore: cast_nullable_to_non_nullable
                  as String,
        refreshToken: freezed == refreshToken
            ? _value.refreshToken
            : refreshToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresIn: freezed == expiresIn
            ? _value.expiresIn
            : expiresIn // ignore: cast_nullable_to_non_nullable
                  as String?,
        tokenType: null == tokenType
            ? _value.tokenType
            : tokenType // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthTokensImpl implements _AuthTokens {
  const _$AuthTokensImpl({
    required this.accessToken,
    this.refreshToken,
    this.expiresIn,
    this.tokenType = 'Bearer',
  });

  factory _$AuthTokensImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthTokensImplFromJson(json);

  @override
  final String accessToken;
  @override
  final String? refreshToken;
  @override
  final String? expiresIn;
  @override
  @JsonKey()
  final String tokenType;

  @override
  String toString() {
    return 'AuthTokens(accessToken: $accessToken, refreshToken: $refreshToken, expiresIn: $expiresIn, tokenType: $tokenType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthTokensImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn) &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, expiresIn, tokenType);

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthTokensImplCopyWith<_$AuthTokensImpl> get copyWith =>
      __$$AuthTokensImplCopyWithImpl<_$AuthTokensImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthTokensImplToJson(this);
  }
}

abstract class _AuthTokens implements AuthTokens {
  const factory _AuthTokens({
    required final String accessToken,
    final String? refreshToken,
    final String? expiresIn,
    final String tokenType,
  }) = _$AuthTokensImpl;

  factory _AuthTokens.fromJson(Map<String, dynamic> json) =
      _$AuthTokensImpl.fromJson;

  @override
  String get accessToken;
  @override
  String? get refreshToken;
  @override
  String? get expiresIn;
  @override
  String get tokenType;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthTokensImplCopyWith<_$AuthTokensImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OtpRequestResult _$OtpRequestResultFromJson(Map<String, dynamic> json) {
  return _OtpRequestResult.fromJson(json);
}

/// @nodoc
mixin _$OtpRequestResult {
  String get mobileNumber => throw _privateConstructorUsedError;
  int get expiresInSeconds => throw _privateConstructorUsedError;
  int get cooldownSeconds => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get devMockOtp => throw _privateConstructorUsedError;

  /// Serializes this OtpRequestResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OtpRequestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OtpRequestResultCopyWith<OtpRequestResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OtpRequestResultCopyWith<$Res> {
  factory $OtpRequestResultCopyWith(
    OtpRequestResult value,
    $Res Function(OtpRequestResult) then,
  ) = _$OtpRequestResultCopyWithImpl<$Res, OtpRequestResult>;
  @useResult
  $Res call({
    String mobileNumber,
    int expiresInSeconds,
    int cooldownSeconds,
    String message,
    String? devMockOtp,
  });
}

/// @nodoc
class _$OtpRequestResultCopyWithImpl<$Res, $Val extends OtpRequestResult>
    implements $OtpRequestResultCopyWith<$Res> {
  _$OtpRequestResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OtpRequestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobileNumber = null,
    Object? expiresInSeconds = null,
    Object? cooldownSeconds = null,
    Object? message = null,
    Object? devMockOtp = freezed,
  }) {
    return _then(
      _value.copyWith(
            mobileNumber: null == mobileNumber
                ? _value.mobileNumber
                : mobileNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresInSeconds: null == expiresInSeconds
                ? _value.expiresInSeconds
                : expiresInSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            cooldownSeconds: null == cooldownSeconds
                ? _value.cooldownSeconds
                : cooldownSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            devMockOtp: freezed == devMockOtp
                ? _value.devMockOtp
                : devMockOtp // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OtpRequestResultImplCopyWith<$Res>
    implements $OtpRequestResultCopyWith<$Res> {
  factory _$$OtpRequestResultImplCopyWith(
    _$OtpRequestResultImpl value,
    $Res Function(_$OtpRequestResultImpl) then,
  ) = __$$OtpRequestResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String mobileNumber,
    int expiresInSeconds,
    int cooldownSeconds,
    String message,
    String? devMockOtp,
  });
}

/// @nodoc
class __$$OtpRequestResultImplCopyWithImpl<$Res>
    extends _$OtpRequestResultCopyWithImpl<$Res, _$OtpRequestResultImpl>
    implements _$$OtpRequestResultImplCopyWith<$Res> {
  __$$OtpRequestResultImplCopyWithImpl(
    _$OtpRequestResultImpl _value,
    $Res Function(_$OtpRequestResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OtpRequestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobileNumber = null,
    Object? expiresInSeconds = null,
    Object? cooldownSeconds = null,
    Object? message = null,
    Object? devMockOtp = freezed,
  }) {
    return _then(
      _$OtpRequestResultImpl(
        mobileNumber: null == mobileNumber
            ? _value.mobileNumber
            : mobileNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresInSeconds: null == expiresInSeconds
            ? _value.expiresInSeconds
            : expiresInSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        cooldownSeconds: null == cooldownSeconds
            ? _value.cooldownSeconds
            : cooldownSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        devMockOtp: freezed == devMockOtp
            ? _value.devMockOtp
            : devMockOtp // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OtpRequestResultImpl implements _OtpRequestResult {
  const _$OtpRequestResultImpl({
    required this.mobileNumber,
    this.expiresInSeconds = 300,
    this.cooldownSeconds = 60,
    this.message = 'OTP sent successfully.',
    this.devMockOtp,
  });

  factory _$OtpRequestResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$OtpRequestResultImplFromJson(json);

  @override
  final String mobileNumber;
  @override
  @JsonKey()
  final int expiresInSeconds;
  @override
  @JsonKey()
  final int cooldownSeconds;
  @override
  @JsonKey()
  final String message;
  @override
  final String? devMockOtp;

  @override
  String toString() {
    return 'OtpRequestResult(mobileNumber: $mobileNumber, expiresInSeconds: $expiresInSeconds, cooldownSeconds: $cooldownSeconds, message: $message, devMockOtp: $devMockOtp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OtpRequestResultImpl &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.expiresInSeconds, expiresInSeconds) ||
                other.expiresInSeconds == expiresInSeconds) &&
            (identical(other.cooldownSeconds, cooldownSeconds) ||
                other.cooldownSeconds == cooldownSeconds) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.devMockOtp, devMockOtp) ||
                other.devMockOtp == devMockOtp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    mobileNumber,
    expiresInSeconds,
    cooldownSeconds,
    message,
    devMockOtp,
  );

  /// Create a copy of OtpRequestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OtpRequestResultImplCopyWith<_$OtpRequestResultImpl> get copyWith =>
      __$$OtpRequestResultImplCopyWithImpl<_$OtpRequestResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$OtpRequestResultImplToJson(this);
  }
}

abstract class _OtpRequestResult implements OtpRequestResult {
  const factory _OtpRequestResult({
    required final String mobileNumber,
    final int expiresInSeconds,
    final int cooldownSeconds,
    final String message,
    final String? devMockOtp,
  }) = _$OtpRequestResultImpl;

  factory _OtpRequestResult.fromJson(Map<String, dynamic> json) =
      _$OtpRequestResultImpl.fromJson;

  @override
  String get mobileNumber;
  @override
  int get expiresInSeconds;
  @override
  int get cooldownSeconds;
  @override
  String get message;
  @override
  String? get devMockOtp;

  /// Create a copy of OtpRequestResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OtpRequestResultImplCopyWith<_$OtpRequestResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OtpVerifyResult _$OtpVerifyResultFromJson(Map<String, dynamic> json) {
  return _OtpVerifyResult.fromJson(json);
}

/// @nodoc
mixin _$OtpVerifyResult {
  bool get isNewUser => throw _privateConstructorUsedError;
  AuthUser get user => throw _privateConstructorUsedError;
  AuthTokens get tokens => throw _privateConstructorUsedError;

  /// Serializes this OtpVerifyResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OtpVerifyResultCopyWith<OtpVerifyResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OtpVerifyResultCopyWith<$Res> {
  factory $OtpVerifyResultCopyWith(
    OtpVerifyResult value,
    $Res Function(OtpVerifyResult) then,
  ) = _$OtpVerifyResultCopyWithImpl<$Res, OtpVerifyResult>;
  @useResult
  $Res call({bool isNewUser, AuthUser user, AuthTokens tokens});

  $AuthUserCopyWith<$Res> get user;
  $AuthTokensCopyWith<$Res> get tokens;
}

/// @nodoc
class _$OtpVerifyResultCopyWithImpl<$Res, $Val extends OtpVerifyResult>
    implements $OtpVerifyResultCopyWith<$Res> {
  _$OtpVerifyResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isNewUser = null,
    Object? user = null,
    Object? tokens = null,
  }) {
    return _then(
      _value.copyWith(
            isNewUser: null == isNewUser
                ? _value.isNewUser
                : isNewUser // ignore: cast_nullable_to_non_nullable
                      as bool,
            user: null == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as AuthUser,
            tokens: null == tokens
                ? _value.tokens
                : tokens // ignore: cast_nullable_to_non_nullable
                      as AuthTokens,
          )
          as $Val,
    );
  }

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthUserCopyWith<$Res> get user {
    return $AuthUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthTokensCopyWith<$Res> get tokens {
    return $AuthTokensCopyWith<$Res>(_value.tokens, (value) {
      return _then(_value.copyWith(tokens: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OtpVerifyResultImplCopyWith<$Res>
    implements $OtpVerifyResultCopyWith<$Res> {
  factory _$$OtpVerifyResultImplCopyWith(
    _$OtpVerifyResultImpl value,
    $Res Function(_$OtpVerifyResultImpl) then,
  ) = __$$OtpVerifyResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isNewUser, AuthUser user, AuthTokens tokens});

  @override
  $AuthUserCopyWith<$Res> get user;
  @override
  $AuthTokensCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$OtpVerifyResultImplCopyWithImpl<$Res>
    extends _$OtpVerifyResultCopyWithImpl<$Res, _$OtpVerifyResultImpl>
    implements _$$OtpVerifyResultImplCopyWith<$Res> {
  __$$OtpVerifyResultImplCopyWithImpl(
    _$OtpVerifyResultImpl _value,
    $Res Function(_$OtpVerifyResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isNewUser = null,
    Object? user = null,
    Object? tokens = null,
  }) {
    return _then(
      _$OtpVerifyResultImpl(
        isNewUser: null == isNewUser
            ? _value.isNewUser
            : isNewUser // ignore: cast_nullable_to_non_nullable
                  as bool,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as AuthUser,
        tokens: null == tokens
            ? _value.tokens
            : tokens // ignore: cast_nullable_to_non_nullable
                  as AuthTokens,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OtpVerifyResultImpl implements _OtpVerifyResult {
  const _$OtpVerifyResultImpl({
    this.isNewUser = false,
    required this.user,
    required this.tokens,
  });

  factory _$OtpVerifyResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$OtpVerifyResultImplFromJson(json);

  @override
  @JsonKey()
  final bool isNewUser;
  @override
  final AuthUser user;
  @override
  final AuthTokens tokens;

  @override
  String toString() {
    return 'OtpVerifyResult(isNewUser: $isNewUser, user: $user, tokens: $tokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OtpVerifyResultImpl &&
            (identical(other.isNewUser, isNewUser) ||
                other.isNewUser == isNewUser) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isNewUser, user, tokens);

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OtpVerifyResultImplCopyWith<_$OtpVerifyResultImpl> get copyWith =>
      __$$OtpVerifyResultImplCopyWithImpl<_$OtpVerifyResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$OtpVerifyResultImplToJson(this);
  }
}

abstract class _OtpVerifyResult implements OtpVerifyResult {
  const factory _OtpVerifyResult({
    final bool isNewUser,
    required final AuthUser user,
    required final AuthTokens tokens,
  }) = _$OtpVerifyResultImpl;

  factory _OtpVerifyResult.fromJson(Map<String, dynamic> json) =
      _$OtpVerifyResultImpl.fromJson;

  @override
  bool get isNewUser;
  @override
  AuthUser get user;
  @override
  AuthTokens get tokens;

  /// Create a copy of OtpVerifyResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OtpVerifyResultImplCopyWith<_$OtpVerifyResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SwitchRoleResult _$SwitchRoleResultFromJson(Map<String, dynamic> json) {
  return _SwitchRoleResult.fromJson(json);
}

/// @nodoc
mixin _$SwitchRoleResult {
  String get activeRole => throw _privateConstructorUsedError;
  List<String> get availableRoles => throw _privateConstructorUsedError;
  RoleStatus? get roleStatus => throw _privateConstructorUsedError;
  AuthTokens get tokens => throw _privateConstructorUsedError;

  /// Serializes this SwitchRoleResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SwitchRoleResultCopyWith<SwitchRoleResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SwitchRoleResultCopyWith<$Res> {
  factory $SwitchRoleResultCopyWith(
    SwitchRoleResult value,
    $Res Function(SwitchRoleResult) then,
  ) = _$SwitchRoleResultCopyWithImpl<$Res, SwitchRoleResult>;
  @useResult
  $Res call({
    String activeRole,
    List<String> availableRoles,
    RoleStatus? roleStatus,
    AuthTokens tokens,
  });

  $RoleStatusCopyWith<$Res>? get roleStatus;
  $AuthTokensCopyWith<$Res> get tokens;
}

/// @nodoc
class _$SwitchRoleResultCopyWithImpl<$Res, $Val extends SwitchRoleResult>
    implements $SwitchRoleResultCopyWith<$Res> {
  _$SwitchRoleResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activeRole = null,
    Object? availableRoles = null,
    Object? roleStatus = freezed,
    Object? tokens = null,
  }) {
    return _then(
      _value.copyWith(
            activeRole: null == activeRole
                ? _value.activeRole
                : activeRole // ignore: cast_nullable_to_non_nullable
                      as String,
            availableRoles: null == availableRoles
                ? _value.availableRoles
                : availableRoles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            roleStatus: freezed == roleStatus
                ? _value.roleStatus
                : roleStatus // ignore: cast_nullable_to_non_nullable
                      as RoleStatus?,
            tokens: null == tokens
                ? _value.tokens
                : tokens // ignore: cast_nullable_to_non_nullable
                      as AuthTokens,
          )
          as $Val,
    );
  }

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RoleStatusCopyWith<$Res>? get roleStatus {
    if (_value.roleStatus == null) {
      return null;
    }

    return $RoleStatusCopyWith<$Res>(_value.roleStatus!, (value) {
      return _then(_value.copyWith(roleStatus: value) as $Val);
    });
  }

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthTokensCopyWith<$Res> get tokens {
    return $AuthTokensCopyWith<$Res>(_value.tokens, (value) {
      return _then(_value.copyWith(tokens: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SwitchRoleResultImplCopyWith<$Res>
    implements $SwitchRoleResultCopyWith<$Res> {
  factory _$$SwitchRoleResultImplCopyWith(
    _$SwitchRoleResultImpl value,
    $Res Function(_$SwitchRoleResultImpl) then,
  ) = __$$SwitchRoleResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String activeRole,
    List<String> availableRoles,
    RoleStatus? roleStatus,
    AuthTokens tokens,
  });

  @override
  $RoleStatusCopyWith<$Res>? get roleStatus;
  @override
  $AuthTokensCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$SwitchRoleResultImplCopyWithImpl<$Res>
    extends _$SwitchRoleResultCopyWithImpl<$Res, _$SwitchRoleResultImpl>
    implements _$$SwitchRoleResultImplCopyWith<$Res> {
  __$$SwitchRoleResultImplCopyWithImpl(
    _$SwitchRoleResultImpl _value,
    $Res Function(_$SwitchRoleResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activeRole = null,
    Object? availableRoles = null,
    Object? roleStatus = freezed,
    Object? tokens = null,
  }) {
    return _then(
      _$SwitchRoleResultImpl(
        activeRole: null == activeRole
            ? _value.activeRole
            : activeRole // ignore: cast_nullable_to_non_nullable
                  as String,
        availableRoles: null == availableRoles
            ? _value._availableRoles
            : availableRoles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        roleStatus: freezed == roleStatus
            ? _value.roleStatus
            : roleStatus // ignore: cast_nullable_to_non_nullable
                  as RoleStatus?,
        tokens: null == tokens
            ? _value.tokens
            : tokens // ignore: cast_nullable_to_non_nullable
                  as AuthTokens,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SwitchRoleResultImpl implements _SwitchRoleResult {
  const _$SwitchRoleResultImpl({
    required this.activeRole,
    final List<String> availableRoles = const <String>[],
    this.roleStatus,
    required this.tokens,
  }) : _availableRoles = availableRoles;

  factory _$SwitchRoleResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SwitchRoleResultImplFromJson(json);

  @override
  final String activeRole;
  final List<String> _availableRoles;
  @override
  @JsonKey()
  List<String> get availableRoles {
    if (_availableRoles is EqualUnmodifiableListView) return _availableRoles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableRoles);
  }

  @override
  final RoleStatus? roleStatus;
  @override
  final AuthTokens tokens;

  @override
  String toString() {
    return 'SwitchRoleResult(activeRole: $activeRole, availableRoles: $availableRoles, roleStatus: $roleStatus, tokens: $tokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SwitchRoleResultImpl &&
            (identical(other.activeRole, activeRole) ||
                other.activeRole == activeRole) &&
            const DeepCollectionEquality().equals(
              other._availableRoles,
              _availableRoles,
            ) &&
            (identical(other.roleStatus, roleStatus) ||
                other.roleStatus == roleStatus) &&
            (identical(other.tokens, tokens) || other.tokens == tokens));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    activeRole,
    const DeepCollectionEquality().hash(_availableRoles),
    roleStatus,
    tokens,
  );

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SwitchRoleResultImplCopyWith<_$SwitchRoleResultImpl> get copyWith =>
      __$$SwitchRoleResultImplCopyWithImpl<_$SwitchRoleResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SwitchRoleResultImplToJson(this);
  }
}

abstract class _SwitchRoleResult implements SwitchRoleResult {
  const factory _SwitchRoleResult({
    required final String activeRole,
    final List<String> availableRoles,
    final RoleStatus? roleStatus,
    required final AuthTokens tokens,
  }) = _$SwitchRoleResultImpl;

  factory _SwitchRoleResult.fromJson(Map<String, dynamic> json) =
      _$SwitchRoleResultImpl.fromJson;

  @override
  String get activeRole;
  @override
  List<String> get availableRoles;
  @override
  RoleStatus? get roleStatus;
  @override
  AuthTokens get tokens;

  /// Create a copy of SwitchRoleResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SwitchRoleResultImplCopyWith<_$SwitchRoleResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserRoleItem _$UserRoleItemFromJson(Map<String, dynamic> json) {
  return _UserRoleItem.fromJson(json);
}

/// @nodoc
mixin _$UserRoleItem {
  String get roleName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get assignedAt => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get isOperational => throw _privateConstructorUsedError;
  bool get isActiveContext => throw _privateConstructorUsedError;

  /// Serializes this UserRoleItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserRoleItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserRoleItemCopyWith<UserRoleItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserRoleItemCopyWith<$Res> {
  factory $UserRoleItemCopyWith(
    UserRoleItem value,
    $Res Function(UserRoleItem) then,
  ) = _$UserRoleItemCopyWithImpl<$Res, UserRoleItem>;
  @useResult
  $Res call({
    String roleName,
    String? description,
    String? assignedAt,
    String status,
    bool isOperational,
    bool isActiveContext,
  });
}

/// @nodoc
class _$UserRoleItemCopyWithImpl<$Res, $Val extends UserRoleItem>
    implements $UserRoleItemCopyWith<$Res> {
  _$UserRoleItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserRoleItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roleName = null,
    Object? description = freezed,
    Object? assignedAt = freezed,
    Object? status = null,
    Object? isOperational = null,
    Object? isActiveContext = null,
  }) {
    return _then(
      _value.copyWith(
            roleName: null == roleName
                ? _value.roleName
                : roleName // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignedAt: freezed == assignedAt
                ? _value.assignedAt
                : assignedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            isOperational: null == isOperational
                ? _value.isOperational
                : isOperational // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActiveContext: null == isActiveContext
                ? _value.isActiveContext
                : isActiveContext // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserRoleItemImplCopyWith<$Res>
    implements $UserRoleItemCopyWith<$Res> {
  factory _$$UserRoleItemImplCopyWith(
    _$UserRoleItemImpl value,
    $Res Function(_$UserRoleItemImpl) then,
  ) = __$$UserRoleItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String roleName,
    String? description,
    String? assignedAt,
    String status,
    bool isOperational,
    bool isActiveContext,
  });
}

/// @nodoc
class __$$UserRoleItemImplCopyWithImpl<$Res>
    extends _$UserRoleItemCopyWithImpl<$Res, _$UserRoleItemImpl>
    implements _$$UserRoleItemImplCopyWith<$Res> {
  __$$UserRoleItemImplCopyWithImpl(
    _$UserRoleItemImpl _value,
    $Res Function(_$UserRoleItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserRoleItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roleName = null,
    Object? description = freezed,
    Object? assignedAt = freezed,
    Object? status = null,
    Object? isOperational = null,
    Object? isActiveContext = null,
  }) {
    return _then(
      _$UserRoleItemImpl(
        roleName: null == roleName
            ? _value.roleName
            : roleName // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignedAt: freezed == assignedAt
            ? _value.assignedAt
            : assignedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        isOperational: null == isOperational
            ? _value.isOperational
            : isOperational // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActiveContext: null == isActiveContext
            ? _value.isActiveContext
            : isActiveContext // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserRoleItemImpl implements _UserRoleItem {
  const _$UserRoleItemImpl({
    required this.roleName,
    this.description,
    this.assignedAt,
    this.status = 'ACTIVE',
    this.isOperational = false,
    this.isActiveContext = false,
  });

  factory _$UserRoleItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserRoleItemImplFromJson(json);

  @override
  final String roleName;
  @override
  final String? description;
  @override
  final String? assignedAt;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final bool isOperational;
  @override
  @JsonKey()
  final bool isActiveContext;

  @override
  String toString() {
    return 'UserRoleItem(roleName: $roleName, description: $description, assignedAt: $assignedAt, status: $status, isOperational: $isOperational, isActiveContext: $isActiveContext)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserRoleItemImpl &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.assignedAt, assignedAt) ||
                other.assignedAt == assignedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isOperational, isOperational) ||
                other.isOperational == isOperational) &&
            (identical(other.isActiveContext, isActiveContext) ||
                other.isActiveContext == isActiveContext));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    roleName,
    description,
    assignedAt,
    status,
    isOperational,
    isActiveContext,
  );

  /// Create a copy of UserRoleItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserRoleItemImplCopyWith<_$UserRoleItemImpl> get copyWith =>
      __$$UserRoleItemImplCopyWithImpl<_$UserRoleItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserRoleItemImplToJson(this);
  }
}

abstract class _UserRoleItem implements UserRoleItem {
  const factory _UserRoleItem({
    required final String roleName,
    final String? description,
    final String? assignedAt,
    final String status,
    final bool isOperational,
    final bool isActiveContext,
  }) = _$UserRoleItemImpl;

  factory _UserRoleItem.fromJson(Map<String, dynamic> json) =
      _$UserRoleItemImpl.fromJson;

  @override
  String get roleName;
  @override
  String? get description;
  @override
  String? get assignedAt;
  @override
  String get status;
  @override
  bool get isOperational;
  @override
  bool get isActiveContext;

  /// Create a copy of UserRoleItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserRoleItemImplCopyWith<_$UserRoleItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomerProfileModel _$CustomerProfileModelFromJson(Map<String, dynamic> json) {
  return _CustomerProfileModel.fromJson(json);
}

/// @nodoc
mixin _$CustomerProfileModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get dateOfBirth => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CustomerProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CustomerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomerProfileModelCopyWith<CustomerProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerProfileModelCopyWith<$Res> {
  factory $CustomerProfileModelCopyWith(
    CustomerProfileModel value,
    $Res Function(CustomerProfileModel) then,
  ) = _$CustomerProfileModelCopyWithImpl<$Res, CustomerProfileModel>;
  @useResult
  $Res call({
    String id,
    String userId,
    String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? createdAt,
    String? updatedAt,
  });
}

/// @nodoc
class _$CustomerProfileModelCopyWithImpl<
  $Res,
  $Val extends CustomerProfileModel
>
    implements $CustomerProfileModelCopyWith<$Res> {
  _$CustomerProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? firstName = null,
    Object? lastName = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? profileImageUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: freezed == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String?,
            dateOfBirth: freezed == dateOfBirth
                ? _value.dateOfBirth
                : dateOfBirth // ignore: cast_nullable_to_non_nullable
                      as String?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String?,
            profileImageUrl: freezed == profileImageUrl
                ? _value.profileImageUrl
                : profileImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CustomerProfileModelImplCopyWith<$Res>
    implements $CustomerProfileModelCopyWith<$Res> {
  factory _$$CustomerProfileModelImplCopyWith(
    _$CustomerProfileModelImpl value,
    $Res Function(_$CustomerProfileModelImpl) then,
  ) = __$$CustomerProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? createdAt,
    String? updatedAt,
  });
}

/// @nodoc
class __$$CustomerProfileModelImplCopyWithImpl<$Res>
    extends _$CustomerProfileModelCopyWithImpl<$Res, _$CustomerProfileModelImpl>
    implements _$$CustomerProfileModelImplCopyWith<$Res> {
  __$$CustomerProfileModelImplCopyWithImpl(
    _$CustomerProfileModelImpl _value,
    $Res Function(_$CustomerProfileModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? firstName = null,
    Object? lastName = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? profileImageUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CustomerProfileModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: freezed == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        dateOfBirth: freezed == dateOfBirth
            ? _value.dateOfBirth
            : dateOfBirth // ignore: cast_nullable_to_non_nullable
                  as String?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String?,
        profileImageUrl: freezed == profileImageUrl
            ? _value.profileImageUrl
            : profileImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerProfileModelImpl implements _CustomerProfileModel {
  const _$CustomerProfileModelImpl({
    required this.id,
    required this.userId,
    required this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.gender,
    this.profileImageUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory _$CustomerProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerProfileModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String firstName;
  @override
  final String? lastName;
  @override
  final String? dateOfBirth;
  @override
  final String? gender;
  @override
  final String? profileImageUrl;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'CustomerProfileModel(id: $id, userId: $userId, firstName: $firstName, lastName: $lastName, dateOfBirth: $dateOfBirth, gender: $gender, profileImageUrl: $profileImageUrl, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerProfileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    firstName,
    lastName,
    dateOfBirth,
    gender,
    profileImageUrl,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CustomerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerProfileModelImplCopyWith<_$CustomerProfileModelImpl>
  get copyWith =>
      __$$CustomerProfileModelImplCopyWithImpl<_$CustomerProfileModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerProfileModelImplToJson(this);
  }
}

abstract class _CustomerProfileModel implements CustomerProfileModel {
  const factory _CustomerProfileModel({
    required final String id,
    required final String userId,
    required final String firstName,
    final String? lastName,
    final String? dateOfBirth,
    final String? gender,
    final String? profileImageUrl,
    final String? createdAt,
    final String? updatedAt,
  }) = _$CustomerProfileModelImpl;

  factory _CustomerProfileModel.fromJson(Map<String, dynamic> json) =
      _$CustomerProfileModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get firstName;
  @override
  String? get lastName;
  @override
  String? get dateOfBirth;
  @override
  String? get gender;
  @override
  String? get profileImageUrl;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;

  /// Create a copy of CustomerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerProfileModelImplCopyWith<_$CustomerProfileModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
