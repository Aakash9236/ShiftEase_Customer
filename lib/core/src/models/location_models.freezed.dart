// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CityModel _$CityModelFromJson(Map<String, dynamic> json) {
  return _CityModel.fromJson(json);
}

/// @nodoc
mixin _$CityModel {
  String get id => throw _privateConstructorUsedError;
  String get countryCode => throw _privateConstructorUsedError;
  String get stateName => throw _privateConstructorUsedError;
  String get cityName => throw _privateConstructorUsedError;
  String? get citySlug => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this CityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CityModelCopyWith<CityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CityModelCopyWith<$Res> {
  factory $CityModelCopyWith(CityModel value, $Res Function(CityModel) then) =
      _$CityModelCopyWithImpl<$Res, CityModel>;
  @useResult
  $Res call({
    String id,
    String countryCode,
    String stateName,
    String cityName,
    String? citySlug,
    bool isActive,
  });
}

/// @nodoc
class _$CityModelCopyWithImpl<$Res, $Val extends CityModel>
    implements $CityModelCopyWith<$Res> {
  _$CityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? countryCode = null,
    Object? stateName = null,
    Object? cityName = null,
    Object? citySlug = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            countryCode: null == countryCode
                ? _value.countryCode
                : countryCode // ignore: cast_nullable_to_non_nullable
                      as String,
            stateName: null == stateName
                ? _value.stateName
                : stateName // ignore: cast_nullable_to_non_nullable
                      as String,
            cityName: null == cityName
                ? _value.cityName
                : cityName // ignore: cast_nullable_to_non_nullable
                      as String,
            citySlug: freezed == citySlug
                ? _value.citySlug
                : citySlug // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CityModelImplCopyWith<$Res>
    implements $CityModelCopyWith<$Res> {
  factory _$$CityModelImplCopyWith(
    _$CityModelImpl value,
    $Res Function(_$CityModelImpl) then,
  ) = __$$CityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String countryCode,
    String stateName,
    String cityName,
    String? citySlug,
    bool isActive,
  });
}

/// @nodoc
class __$$CityModelImplCopyWithImpl<$Res>
    extends _$CityModelCopyWithImpl<$Res, _$CityModelImpl>
    implements _$$CityModelImplCopyWith<$Res> {
  __$$CityModelImplCopyWithImpl(
    _$CityModelImpl _value,
    $Res Function(_$CityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? countryCode = null,
    Object? stateName = null,
    Object? cityName = null,
    Object? citySlug = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$CityModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        countryCode: null == countryCode
            ? _value.countryCode
            : countryCode // ignore: cast_nullable_to_non_nullable
                  as String,
        stateName: null == stateName
            ? _value.stateName
            : stateName // ignore: cast_nullable_to_non_nullable
                  as String,
        cityName: null == cityName
            ? _value.cityName
            : cityName // ignore: cast_nullable_to_non_nullable
                  as String,
        citySlug: freezed == citySlug
            ? _value.citySlug
            : citySlug // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CityModelImpl implements _CityModel {
  const _$CityModelImpl({
    required this.id,
    this.countryCode = 'IN',
    required this.stateName,
    required this.cityName,
    this.citySlug,
    this.isActive = true,
  });

  factory _$CityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CityModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String countryCode;
  @override
  final String stateName;
  @override
  final String cityName;
  @override
  final String? citySlug;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'CityModel(id: $id, countryCode: $countryCode, stateName: $stateName, cityName: $cityName, citySlug: $citySlug, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CityModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.stateName, stateName) ||
                other.stateName == stateName) &&
            (identical(other.cityName, cityName) ||
                other.cityName == cityName) &&
            (identical(other.citySlug, citySlug) ||
                other.citySlug == citySlug) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    countryCode,
    stateName,
    cityName,
    citySlug,
    isActive,
  );

  /// Create a copy of CityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CityModelImplCopyWith<_$CityModelImpl> get copyWith =>
      __$$CityModelImplCopyWithImpl<_$CityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CityModelImplToJson(this);
  }
}

abstract class _CityModel implements CityModel {
  const factory _CityModel({
    required final String id,
    final String countryCode,
    required final String stateName,
    required final String cityName,
    final String? citySlug,
    final bool isActive,
  }) = _$CityModelImpl;

  factory _CityModel.fromJson(Map<String, dynamic> json) =
      _$CityModelImpl.fromJson;

  @override
  String get id;
  @override
  String get countryCode;
  @override
  String get stateName;
  @override
  String get cityName;
  @override
  String? get citySlug;
  @override
  bool get isActive;

  /// Create a copy of CityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CityModelImplCopyWith<_$CityModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AreaModel _$AreaModelFromJson(Map<String, dynamic> json) {
  return _AreaModel.fromJson(json);
}

/// @nodoc
mixin _$AreaModel {
  String get id => throw _privateConstructorUsedError;
  String get cityId => throw _privateConstructorUsedError;
  String get areaName => throw _privateConstructorUsedError;
  String? get postalCode => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get latitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get longitude => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this AreaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AreaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AreaModelCopyWith<AreaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AreaModelCopyWith<$Res> {
  factory $AreaModelCopyWith(AreaModel value, $Res Function(AreaModel) then) =
      _$AreaModelCopyWithImpl<$Res, AreaModel>;
  @useResult
  $Res call({
    String id,
    String cityId,
    String areaName,
    String? postalCode,
    @JsonKey(fromJson: _toNullableDouble) double? latitude,
    @JsonKey(fromJson: _toNullableDouble) double? longitude,
    bool isActive,
  });
}

/// @nodoc
class _$AreaModelCopyWithImpl<$Res, $Val extends AreaModel>
    implements $AreaModelCopyWith<$Res> {
  _$AreaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AreaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cityId = null,
    Object? areaName = null,
    Object? postalCode = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            cityId: null == cityId
                ? _value.cityId
                : cityId // ignore: cast_nullable_to_non_nullable
                      as String,
            areaName: null == areaName
                ? _value.areaName
                : areaName // ignore: cast_nullable_to_non_nullable
                      as String,
            postalCode: freezed == postalCode
                ? _value.postalCode
                : postalCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AreaModelImplCopyWith<$Res>
    implements $AreaModelCopyWith<$Res> {
  factory _$$AreaModelImplCopyWith(
    _$AreaModelImpl value,
    $Res Function(_$AreaModelImpl) then,
  ) = __$$AreaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String cityId,
    String areaName,
    String? postalCode,
    @JsonKey(fromJson: _toNullableDouble) double? latitude,
    @JsonKey(fromJson: _toNullableDouble) double? longitude,
    bool isActive,
  });
}

/// @nodoc
class __$$AreaModelImplCopyWithImpl<$Res>
    extends _$AreaModelCopyWithImpl<$Res, _$AreaModelImpl>
    implements _$$AreaModelImplCopyWith<$Res> {
  __$$AreaModelImplCopyWithImpl(
    _$AreaModelImpl _value,
    $Res Function(_$AreaModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AreaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cityId = null,
    Object? areaName = null,
    Object? postalCode = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$AreaModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        cityId: null == cityId
            ? _value.cityId
            : cityId // ignore: cast_nullable_to_non_nullable
                  as String,
        areaName: null == areaName
            ? _value.areaName
            : areaName // ignore: cast_nullable_to_non_nullable
                  as String,
        postalCode: freezed == postalCode
            ? _value.postalCode
            : postalCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AreaModelImpl implements _AreaModel {
  const _$AreaModelImpl({
    required this.id,
    required this.cityId,
    required this.areaName,
    this.postalCode,
    @JsonKey(fromJson: _toNullableDouble) this.latitude,
    @JsonKey(fromJson: _toNullableDouble) this.longitude,
    this.isActive = true,
  });

  factory _$AreaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AreaModelImplFromJson(json);

  @override
  final String id;
  @override
  final String cityId;
  @override
  final String areaName;
  @override
  final String? postalCode;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? latitude;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? longitude;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'AreaModel(id: $id, cityId: $cityId, areaName: $areaName, postalCode: $postalCode, latitude: $latitude, longitude: $longitude, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AreaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.areaName, areaName) ||
                other.areaName == areaName) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    cityId,
    areaName,
    postalCode,
    latitude,
    longitude,
    isActive,
  );

  /// Create a copy of AreaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AreaModelImplCopyWith<_$AreaModelImpl> get copyWith =>
      __$$AreaModelImplCopyWithImpl<_$AreaModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AreaModelImplToJson(this);
  }
}

abstract class _AreaModel implements AreaModel {
  const factory _AreaModel({
    required final String id,
    required final String cityId,
    required final String areaName,
    final String? postalCode,
    @JsonKey(fromJson: _toNullableDouble) final double? latitude,
    @JsonKey(fromJson: _toNullableDouble) final double? longitude,
    final bool isActive,
  }) = _$AreaModelImpl;

  factory _AreaModel.fromJson(Map<String, dynamic> json) =
      _$AreaModelImpl.fromJson;

  @override
  String get id;
  @override
  String get cityId;
  @override
  String get areaName;
  @override
  String? get postalCode;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get latitude;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get longitude;
  @override
  bool get isActive;

  /// Create a copy of AreaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AreaModelImplCopyWith<_$AreaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserAddressModel _$UserAddressModelFromJson(Map<String, dynamic> json) {
  return _UserAddressModel.fromJson(json);
}

/// @nodoc
mixin _$UserAddressModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get cityId => throw _privateConstructorUsedError;
  String? get areaId => throw _privateConstructorUsedError;
  String? get cityName => throw _privateConstructorUsedError;
  String? get areaName => throw _privateConstructorUsedError;
  String get addressType => throw _privateConstructorUsedError;
  String get addressLine1 => throw _privateConstructorUsedError;
  String? get addressLine2 => throw _privateConstructorUsedError;
  String? get landmark => throw _privateConstructorUsedError;
  String get postalCode => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get latitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get longitude => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserAddressModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserAddressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserAddressModelCopyWith<UserAddressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAddressModelCopyWith<$Res> {
  factory $UserAddressModelCopyWith(
    UserAddressModel value,
    $Res Function(UserAddressModel) then,
  ) = _$UserAddressModelCopyWithImpl<$Res, UserAddressModel>;
  @useResult
  $Res call({
    String id,
    String userId,
    String cityId,
    String? areaId,
    String? cityName,
    String? areaName,
    String addressType,
    String addressLine1,
    String? addressLine2,
    String? landmark,
    String postalCode,
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
    bool isDefault,
    String? createdAt,
    String? updatedAt,
  });
}

/// @nodoc
class _$UserAddressModelCopyWithImpl<$Res, $Val extends UserAddressModel>
    implements $UserAddressModelCopyWith<$Res> {
  _$UserAddressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserAddressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? cityId = null,
    Object? areaId = freezed,
    Object? cityName = freezed,
    Object? areaName = freezed,
    Object? addressType = null,
    Object? addressLine1 = null,
    Object? addressLine2 = freezed,
    Object? landmark = freezed,
    Object? postalCode = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? isDefault = null,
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
            cityId: null == cityId
                ? _value.cityId
                : cityId // ignore: cast_nullable_to_non_nullable
                      as String,
            areaId: freezed == areaId
                ? _value.areaId
                : areaId // ignore: cast_nullable_to_non_nullable
                      as String?,
            cityName: freezed == cityName
                ? _value.cityName
                : cityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            areaName: freezed == areaName
                ? _value.areaName
                : areaName // ignore: cast_nullable_to_non_nullable
                      as String?,
            addressType: null == addressType
                ? _value.addressType
                : addressType // ignore: cast_nullable_to_non_nullable
                      as String,
            addressLine1: null == addressLine1
                ? _value.addressLine1
                : addressLine1 // ignore: cast_nullable_to_non_nullable
                      as String,
            addressLine2: freezed == addressLine2
                ? _value.addressLine2
                : addressLine2 // ignore: cast_nullable_to_non_nullable
                      as String?,
            landmark: freezed == landmark
                ? _value.landmark
                : landmark // ignore: cast_nullable_to_non_nullable
                      as String?,
            postalCode: null == postalCode
                ? _value.postalCode
                : postalCode // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$UserAddressModelImplCopyWith<$Res>
    implements $UserAddressModelCopyWith<$Res> {
  factory _$$UserAddressModelImplCopyWith(
    _$UserAddressModelImpl value,
    $Res Function(_$UserAddressModelImpl) then,
  ) = __$$UserAddressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String cityId,
    String? areaId,
    String? cityName,
    String? areaName,
    String addressType,
    String addressLine1,
    String? addressLine2,
    String? landmark,
    String postalCode,
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
    bool isDefault,
    String? createdAt,
    String? updatedAt,
  });
}

/// @nodoc
class __$$UserAddressModelImplCopyWithImpl<$Res>
    extends _$UserAddressModelCopyWithImpl<$Res, _$UserAddressModelImpl>
    implements _$$UserAddressModelImplCopyWith<$Res> {
  __$$UserAddressModelImplCopyWithImpl(
    _$UserAddressModelImpl _value,
    $Res Function(_$UserAddressModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserAddressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? cityId = null,
    Object? areaId = freezed,
    Object? cityName = freezed,
    Object? areaName = freezed,
    Object? addressType = null,
    Object? addressLine1 = null,
    Object? addressLine2 = freezed,
    Object? landmark = freezed,
    Object? postalCode = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? isDefault = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$UserAddressModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        cityId: null == cityId
            ? _value.cityId
            : cityId // ignore: cast_nullable_to_non_nullable
                  as String,
        areaId: freezed == areaId
            ? _value.areaId
            : areaId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cityName: freezed == cityName
            ? _value.cityName
            : cityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        areaName: freezed == areaName
            ? _value.areaName
            : areaName // ignore: cast_nullable_to_non_nullable
                  as String?,
        addressType: null == addressType
            ? _value.addressType
            : addressType // ignore: cast_nullable_to_non_nullable
                  as String,
        addressLine1: null == addressLine1
            ? _value.addressLine1
            : addressLine1 // ignore: cast_nullable_to_non_nullable
                  as String,
        addressLine2: freezed == addressLine2
            ? _value.addressLine2
            : addressLine2 // ignore: cast_nullable_to_non_nullable
                  as String?,
        landmark: freezed == landmark
            ? _value.landmark
            : landmark // ignore: cast_nullable_to_non_nullable
                  as String?,
        postalCode: null == postalCode
            ? _value.postalCode
            : postalCode // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$UserAddressModelImpl implements _UserAddressModel {
  const _$UserAddressModelImpl({
    required this.id,
    required this.userId,
    required this.cityId,
    this.areaId,
    this.cityName,
    this.areaName,
    this.addressType = 'HOME',
    required this.addressLine1,
    this.addressLine2,
    this.landmark,
    required this.postalCode,
    @JsonKey(fromJson: _toDouble) required this.latitude,
    @JsonKey(fromJson: _toDouble) required this.longitude,
    this.isDefault = false,
    this.createdAt,
    this.updatedAt,
  });

  factory _$UserAddressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAddressModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String cityId;
  @override
  final String? areaId;
  @override
  final String? cityName;
  @override
  final String? areaName;
  @override
  @JsonKey()
  final String addressType;
  @override
  final String addressLine1;
  @override
  final String? addressLine2;
  @override
  final String? landmark;
  @override
  final String postalCode;
  @override
  @JsonKey(fromJson: _toDouble)
  final double latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  final double longitude;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'UserAddressModel(id: $id, userId: $userId, cityId: $cityId, areaId: $areaId, cityName: $cityName, areaName: $areaName, addressType: $addressType, addressLine1: $addressLine1, addressLine2: $addressLine2, landmark: $landmark, postalCode: $postalCode, latitude: $latitude, longitude: $longitude, isDefault: $isDefault, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAddressModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.areaId, areaId) || other.areaId == areaId) &&
            (identical(other.cityName, cityName) ||
                other.cityName == cityName) &&
            (identical(other.areaName, areaName) ||
                other.areaName == areaName) &&
            (identical(other.addressType, addressType) ||
                other.addressType == addressType) &&
            (identical(other.addressLine1, addressLine1) ||
                other.addressLine1 == addressLine1) &&
            (identical(other.addressLine2, addressLine2) ||
                other.addressLine2 == addressLine2) &&
            (identical(other.landmark, landmark) ||
                other.landmark == landmark) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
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
    cityId,
    areaId,
    cityName,
    areaName,
    addressType,
    addressLine1,
    addressLine2,
    landmark,
    postalCode,
    latitude,
    longitude,
    isDefault,
    createdAt,
    updatedAt,
  );

  /// Create a copy of UserAddressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAddressModelImplCopyWith<_$UserAddressModelImpl> get copyWith =>
      __$$UserAddressModelImplCopyWithImpl<_$UserAddressModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAddressModelImplToJson(this);
  }
}

abstract class _UserAddressModel implements UserAddressModel {
  const factory _UserAddressModel({
    required final String id,
    required final String userId,
    required final String cityId,
    final String? areaId,
    final String? cityName,
    final String? areaName,
    final String addressType,
    required final String addressLine1,
    final String? addressLine2,
    final String? landmark,
    required final String postalCode,
    @JsonKey(fromJson: _toDouble) required final double latitude,
    @JsonKey(fromJson: _toDouble) required final double longitude,
    final bool isDefault,
    final String? createdAt,
    final String? updatedAt,
  }) = _$UserAddressModelImpl;

  factory _UserAddressModel.fromJson(Map<String, dynamic> json) =
      _$UserAddressModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get cityId;
  @override
  String? get areaId;
  @override
  String? get cityName;
  @override
  String? get areaName;
  @override
  String get addressType;
  @override
  String get addressLine1;
  @override
  String? get addressLine2;
  @override
  String? get landmark;
  @override
  String get postalCode;
  @override
  @JsonKey(fromJson: _toDouble)
  double get latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  double get longitude;
  @override
  bool get isDefault;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;

  /// Create a copy of UserAddressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserAddressModelImplCopyWith<_$UserAddressModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
