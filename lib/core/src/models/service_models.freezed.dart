// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ServiceCategoryModel _$ServiceCategoryModelFromJson(Map<String, dynamic> json) {
  return _ServiceCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceCategoryModel {
  String get id => throw _privateConstructorUsedError;
  String? get parentCategoryId => throw _privateConstructorUsedError;
  String get categoryCode => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this ServiceCategoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceCategoryModelCopyWith<ServiceCategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceCategoryModelCopyWith<$Res> {
  factory $ServiceCategoryModelCopyWith(
    ServiceCategoryModel value,
    $Res Function(ServiceCategoryModel) then,
  ) = _$ServiceCategoryModelCopyWithImpl<$Res, ServiceCategoryModel>;
  @useResult
  $Res call({
    String id,
    String? parentCategoryId,
    String categoryCode,
    String categoryName,
    String? description,
    bool isActive,
  });
}

/// @nodoc
class _$ServiceCategoryModelCopyWithImpl<
  $Res,
  $Val extends ServiceCategoryModel
>
    implements $ServiceCategoryModelCopyWith<$Res> {
  _$ServiceCategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parentCategoryId = freezed,
    Object? categoryCode = null,
    Object? categoryName = null,
    Object? description = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            parentCategoryId: freezed == parentCategoryId
                ? _value.parentCategoryId
                : parentCategoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryCode: null == categoryCode
                ? _value.categoryCode
                : categoryCode // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ServiceCategoryModelImplCopyWith<$Res>
    implements $ServiceCategoryModelCopyWith<$Res> {
  factory _$$ServiceCategoryModelImplCopyWith(
    _$ServiceCategoryModelImpl value,
    $Res Function(_$ServiceCategoryModelImpl) then,
  ) = __$$ServiceCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? parentCategoryId,
    String categoryCode,
    String categoryName,
    String? description,
    bool isActive,
  });
}

/// @nodoc
class __$$ServiceCategoryModelImplCopyWithImpl<$Res>
    extends _$ServiceCategoryModelCopyWithImpl<$Res, _$ServiceCategoryModelImpl>
    implements _$$ServiceCategoryModelImplCopyWith<$Res> {
  __$$ServiceCategoryModelImplCopyWithImpl(
    _$ServiceCategoryModelImpl _value,
    $Res Function(_$ServiceCategoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ServiceCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parentCategoryId = freezed,
    Object? categoryCode = null,
    Object? categoryName = null,
    Object? description = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$ServiceCategoryModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        parentCategoryId: freezed == parentCategoryId
            ? _value.parentCategoryId
            : parentCategoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryCode: null == categoryCode
            ? _value.categoryCode
            : categoryCode // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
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
class _$ServiceCategoryModelImpl implements _ServiceCategoryModel {
  const _$ServiceCategoryModelImpl({
    required this.id,
    this.parentCategoryId,
    required this.categoryCode,
    required this.categoryName,
    this.description,
    this.isActive = true,
  });

  factory _$ServiceCategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceCategoryModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? parentCategoryId;
  @override
  final String categoryCode;
  @override
  final String categoryName;
  @override
  final String? description;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'ServiceCategoryModel(id: $id, parentCategoryId: $parentCategoryId, categoryCode: $categoryCode, categoryName: $categoryName, description: $description, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceCategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.parentCategoryId, parentCategoryId) ||
                other.parentCategoryId == parentCategoryId) &&
            (identical(other.categoryCode, categoryCode) ||
                other.categoryCode == categoryCode) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    parentCategoryId,
    categoryCode,
    categoryName,
    description,
    isActive,
  );

  /// Create a copy of ServiceCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceCategoryModelImplCopyWith<_$ServiceCategoryModelImpl>
  get copyWith =>
      __$$ServiceCategoryModelImplCopyWithImpl<_$ServiceCategoryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceCategoryModelImplToJson(this);
  }
}

abstract class _ServiceCategoryModel implements ServiceCategoryModel {
  const factory _ServiceCategoryModel({
    required final String id,
    final String? parentCategoryId,
    required final String categoryCode,
    required final String categoryName,
    final String? description,
    final bool isActive,
  }) = _$ServiceCategoryModelImpl;

  factory _ServiceCategoryModel.fromJson(Map<String, dynamic> json) =
      _$ServiceCategoryModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get parentCategoryId;
  @override
  String get categoryCode;
  @override
  String get categoryName;
  @override
  String? get description;
  @override
  bool get isActive;

  /// Create a copy of ServiceCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceCategoryModelImplCopyWith<_$ServiceCategoryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ServiceRateCardModel _$ServiceRateCardModelFromJson(Map<String, dynamic> json) {
  return _ServiceRateCardModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceRateCardModel {
  String get id => throw _privateConstructorUsedError;
  String get cityId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get visitingCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get baseServiceCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToNullableDouble)
  double? get hourlyCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get minimumCharge => throw _privateConstructorUsedError;

  /// Serializes this ServiceRateCardModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceRateCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceRateCardModelCopyWith<ServiceRateCardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceRateCardModelCopyWith<$Res> {
  factory $ServiceRateCardModelCopyWith(
    ServiceRateCardModel value,
    $Res Function(ServiceRateCardModel) then,
  ) = _$ServiceRateCardModelCopyWithImpl<$Res, ServiceRateCardModel>;
  @useResult
  $Res call({
    String id,
    String cityId,
    @JsonKey(fromJson: _numToDouble) double visitingCharge,
    @JsonKey(fromJson: _numToDouble) double baseServiceCharge,
    @JsonKey(fromJson: _numToNullableDouble) double? hourlyCharge,
    @JsonKey(fromJson: _numToDouble) double minimumCharge,
  });
}

/// @nodoc
class _$ServiceRateCardModelCopyWithImpl<
  $Res,
  $Val extends ServiceRateCardModel
>
    implements $ServiceRateCardModelCopyWith<$Res> {
  _$ServiceRateCardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceRateCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cityId = null,
    Object? visitingCharge = null,
    Object? baseServiceCharge = null,
    Object? hourlyCharge = freezed,
    Object? minimumCharge = null,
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
            visitingCharge: null == visitingCharge
                ? _value.visitingCharge
                : visitingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            baseServiceCharge: null == baseServiceCharge
                ? _value.baseServiceCharge
                : baseServiceCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            hourlyCharge: freezed == hourlyCharge
                ? _value.hourlyCharge
                : hourlyCharge // ignore: cast_nullable_to_non_nullable
                      as double?,
            minimumCharge: null == minimumCharge
                ? _value.minimumCharge
                : minimumCharge // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ServiceRateCardModelImplCopyWith<$Res>
    implements $ServiceRateCardModelCopyWith<$Res> {
  factory _$$ServiceRateCardModelImplCopyWith(
    _$ServiceRateCardModelImpl value,
    $Res Function(_$ServiceRateCardModelImpl) then,
  ) = __$$ServiceRateCardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String cityId,
    @JsonKey(fromJson: _numToDouble) double visitingCharge,
    @JsonKey(fromJson: _numToDouble) double baseServiceCharge,
    @JsonKey(fromJson: _numToNullableDouble) double? hourlyCharge,
    @JsonKey(fromJson: _numToDouble) double minimumCharge,
  });
}

/// @nodoc
class __$$ServiceRateCardModelImplCopyWithImpl<$Res>
    extends _$ServiceRateCardModelCopyWithImpl<$Res, _$ServiceRateCardModelImpl>
    implements _$$ServiceRateCardModelImplCopyWith<$Res> {
  __$$ServiceRateCardModelImplCopyWithImpl(
    _$ServiceRateCardModelImpl _value,
    $Res Function(_$ServiceRateCardModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ServiceRateCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cityId = null,
    Object? visitingCharge = null,
    Object? baseServiceCharge = null,
    Object? hourlyCharge = freezed,
    Object? minimumCharge = null,
  }) {
    return _then(
      _$ServiceRateCardModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        cityId: null == cityId
            ? _value.cityId
            : cityId // ignore: cast_nullable_to_non_nullable
                  as String,
        visitingCharge: null == visitingCharge
            ? _value.visitingCharge
            : visitingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        baseServiceCharge: null == baseServiceCharge
            ? _value.baseServiceCharge
            : baseServiceCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        hourlyCharge: freezed == hourlyCharge
            ? _value.hourlyCharge
            : hourlyCharge // ignore: cast_nullable_to_non_nullable
                  as double?,
        minimumCharge: null == minimumCharge
            ? _value.minimumCharge
            : minimumCharge // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceRateCardModelImpl implements _ServiceRateCardModel {
  const _$ServiceRateCardModelImpl({
    required this.id,
    required this.cityId,
    @JsonKey(fromJson: _numToDouble) this.visitingCharge = 0,
    @JsonKey(fromJson: _numToDouble) this.baseServiceCharge = 0,
    @JsonKey(fromJson: _numToNullableDouble) this.hourlyCharge,
    @JsonKey(fromJson: _numToDouble) this.minimumCharge = 0,
  });

  factory _$ServiceRateCardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceRateCardModelImplFromJson(json);

  @override
  final String id;
  @override
  final String cityId;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double visitingCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double baseServiceCharge;
  @override
  @JsonKey(fromJson: _numToNullableDouble)
  final double? hourlyCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double minimumCharge;

  @override
  String toString() {
    return 'ServiceRateCardModel(id: $id, cityId: $cityId, visitingCharge: $visitingCharge, baseServiceCharge: $baseServiceCharge, hourlyCharge: $hourlyCharge, minimumCharge: $minimumCharge)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceRateCardModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.visitingCharge, visitingCharge) ||
                other.visitingCharge == visitingCharge) &&
            (identical(other.baseServiceCharge, baseServiceCharge) ||
                other.baseServiceCharge == baseServiceCharge) &&
            (identical(other.hourlyCharge, hourlyCharge) ||
                other.hourlyCharge == hourlyCharge) &&
            (identical(other.minimumCharge, minimumCharge) ||
                other.minimumCharge == minimumCharge));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    cityId,
    visitingCharge,
    baseServiceCharge,
    hourlyCharge,
    minimumCharge,
  );

  /// Create a copy of ServiceRateCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceRateCardModelImplCopyWith<_$ServiceRateCardModelImpl>
  get copyWith =>
      __$$ServiceRateCardModelImplCopyWithImpl<_$ServiceRateCardModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceRateCardModelImplToJson(this);
  }
}

abstract class _ServiceRateCardModel implements ServiceRateCardModel {
  const factory _ServiceRateCardModel({
    required final String id,
    required final String cityId,
    @JsonKey(fromJson: _numToDouble) final double visitingCharge,
    @JsonKey(fromJson: _numToDouble) final double baseServiceCharge,
    @JsonKey(fromJson: _numToNullableDouble) final double? hourlyCharge,
    @JsonKey(fromJson: _numToDouble) final double minimumCharge,
  }) = _$ServiceRateCardModelImpl;

  factory _ServiceRateCardModel.fromJson(Map<String, dynamic> json) =
      _$ServiceRateCardModelImpl.fromJson;

  @override
  String get id;
  @override
  String get cityId;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get visitingCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get baseServiceCharge;
  @override
  @JsonKey(fromJson: _numToNullableDouble)
  double? get hourlyCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get minimumCharge;

  /// Create a copy of ServiceRateCardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceRateCardModelImplCopyWith<_$ServiceRateCardModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ServiceCategoryRef _$ServiceCategoryRefFromJson(Map<String, dynamic> json) {
  return _ServiceCategoryRef.fromJson(json);
}

/// @nodoc
mixin _$ServiceCategoryRef {
  String get id => throw _privateConstructorUsedError;
  String get categoryCode => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;

  /// Serializes this ServiceCategoryRef to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceCategoryRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceCategoryRefCopyWith<ServiceCategoryRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceCategoryRefCopyWith<$Res> {
  factory $ServiceCategoryRefCopyWith(
    ServiceCategoryRef value,
    $Res Function(ServiceCategoryRef) then,
  ) = _$ServiceCategoryRefCopyWithImpl<$Res, ServiceCategoryRef>;
  @useResult
  $Res call({String id, String categoryCode, String categoryName});
}

/// @nodoc
class _$ServiceCategoryRefCopyWithImpl<$Res, $Val extends ServiceCategoryRef>
    implements $ServiceCategoryRefCopyWith<$Res> {
  _$ServiceCategoryRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceCategoryRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryCode = null,
    Object? categoryName = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryCode: null == categoryCode
                ? _value.categoryCode
                : categoryCode // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ServiceCategoryRefImplCopyWith<$Res>
    implements $ServiceCategoryRefCopyWith<$Res> {
  factory _$$ServiceCategoryRefImplCopyWith(
    _$ServiceCategoryRefImpl value,
    $Res Function(_$ServiceCategoryRefImpl) then,
  ) = __$$ServiceCategoryRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String categoryCode, String categoryName});
}

/// @nodoc
class __$$ServiceCategoryRefImplCopyWithImpl<$Res>
    extends _$ServiceCategoryRefCopyWithImpl<$Res, _$ServiceCategoryRefImpl>
    implements _$$ServiceCategoryRefImplCopyWith<$Res> {
  __$$ServiceCategoryRefImplCopyWithImpl(
    _$ServiceCategoryRefImpl _value,
    $Res Function(_$ServiceCategoryRefImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ServiceCategoryRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryCode = null,
    Object? categoryName = null,
  }) {
    return _then(
      _$ServiceCategoryRefImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryCode: null == categoryCode
            ? _value.categoryCode
            : categoryCode // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceCategoryRefImpl implements _ServiceCategoryRef {
  const _$ServiceCategoryRefImpl({
    required this.id,
    required this.categoryCode,
    required this.categoryName,
  });

  factory _$ServiceCategoryRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceCategoryRefImplFromJson(json);

  @override
  final String id;
  @override
  final String categoryCode;
  @override
  final String categoryName;

  @override
  String toString() {
    return 'ServiceCategoryRef(id: $id, categoryCode: $categoryCode, categoryName: $categoryName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceCategoryRefImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryCode, categoryCode) ||
                other.categoryCode == categoryCode) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, categoryCode, categoryName);

  /// Create a copy of ServiceCategoryRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceCategoryRefImplCopyWith<_$ServiceCategoryRefImpl> get copyWith =>
      __$$ServiceCategoryRefImplCopyWithImpl<_$ServiceCategoryRefImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceCategoryRefImplToJson(this);
  }
}

abstract class _ServiceCategoryRef implements ServiceCategoryRef {
  const factory _ServiceCategoryRef({
    required final String id,
    required final String categoryCode,
    required final String categoryName,
  }) = _$ServiceCategoryRefImpl;

  factory _ServiceCategoryRef.fromJson(Map<String, dynamic> json) =
      _$ServiceCategoryRefImpl.fromJson;

  @override
  String get id;
  @override
  String get categoryCode;
  @override
  String get categoryName;

  /// Create a copy of ServiceCategoryRef
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceCategoryRefImplCopyWith<_$ServiceCategoryRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ServiceItemModel _$ServiceItemModelFromJson(Map<String, dynamic> json) {
  return _ServiceItemModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceItemModel {
  String get id => throw _privateConstructorUsedError;
  String get serviceCategoryId => throw _privateConstructorUsedError;
  ServiceCategoryRef? get category => throw _privateConstructorUsedError;
  String get serviceCode => throw _privateConstructorUsedError;
  String get serviceName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  List<ServiceRateCardModel> get rateCards =>
      throw _privateConstructorUsedError;

  /// Serializes this ServiceItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceItemModelCopyWith<ServiceItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceItemModelCopyWith<$Res> {
  factory $ServiceItemModelCopyWith(
    ServiceItemModel value,
    $Res Function(ServiceItemModel) then,
  ) = _$ServiceItemModelCopyWithImpl<$Res, ServiceItemModel>;
  @useResult
  $Res call({
    String id,
    String serviceCategoryId,
    ServiceCategoryRef? category,
    String serviceCode,
    String serviceName,
    String? description,
    int durationMinutes,
    List<ServiceRateCardModel> rateCards,
  });

  $ServiceCategoryRefCopyWith<$Res>? get category;
}

/// @nodoc
class _$ServiceItemModelCopyWithImpl<$Res, $Val extends ServiceItemModel>
    implements $ServiceItemModelCopyWith<$Res> {
  _$ServiceItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceCategoryId = null,
    Object? category = freezed,
    Object? serviceCode = null,
    Object? serviceName = null,
    Object? description = freezed,
    Object? durationMinutes = null,
    Object? rateCards = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceCategoryId: null == serviceCategoryId
                ? _value.serviceCategoryId
                : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as ServiceCategoryRef?,
            serviceCode: null == serviceCode
                ? _value.serviceCode
                : serviceCode // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceName: null == serviceName
                ? _value.serviceName
                : serviceName // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            durationMinutes: null == durationMinutes
                ? _value.durationMinutes
                : durationMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            rateCards: null == rateCards
                ? _value.rateCards
                : rateCards // ignore: cast_nullable_to_non_nullable
                      as List<ServiceRateCardModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of ServiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ServiceCategoryRefCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $ServiceCategoryRefCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ServiceItemModelImplCopyWith<$Res>
    implements $ServiceItemModelCopyWith<$Res> {
  factory _$$ServiceItemModelImplCopyWith(
    _$ServiceItemModelImpl value,
    $Res Function(_$ServiceItemModelImpl) then,
  ) = __$$ServiceItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String serviceCategoryId,
    ServiceCategoryRef? category,
    String serviceCode,
    String serviceName,
    String? description,
    int durationMinutes,
    List<ServiceRateCardModel> rateCards,
  });

  @override
  $ServiceCategoryRefCopyWith<$Res>? get category;
}

/// @nodoc
class __$$ServiceItemModelImplCopyWithImpl<$Res>
    extends _$ServiceItemModelCopyWithImpl<$Res, _$ServiceItemModelImpl>
    implements _$$ServiceItemModelImplCopyWith<$Res> {
  __$$ServiceItemModelImplCopyWithImpl(
    _$ServiceItemModelImpl _value,
    $Res Function(_$ServiceItemModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ServiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceCategoryId = null,
    Object? category = freezed,
    Object? serviceCode = null,
    Object? serviceName = null,
    Object? description = freezed,
    Object? durationMinutes = null,
    Object? rateCards = null,
  }) {
    return _then(
      _$ServiceItemModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceCategoryId: null == serviceCategoryId
            ? _value.serviceCategoryId
            : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ServiceCategoryRef?,
        serviceCode: null == serviceCode
            ? _value.serviceCode
            : serviceCode // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceName: null == serviceName
            ? _value.serviceName
            : serviceName // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationMinutes: null == durationMinutes
            ? _value.durationMinutes
            : durationMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        rateCards: null == rateCards
            ? _value._rateCards
            : rateCards // ignore: cast_nullable_to_non_nullable
                  as List<ServiceRateCardModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceItemModelImpl implements _ServiceItemModel {
  const _$ServiceItemModelImpl({
    required this.id,
    required this.serviceCategoryId,
    this.category,
    required this.serviceCode,
    required this.serviceName,
    this.description,
    this.durationMinutes = 60,
    final List<ServiceRateCardModel> rateCards = const <ServiceRateCardModel>[],
  }) : _rateCards = rateCards;

  factory _$ServiceItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String serviceCategoryId;
  @override
  final ServiceCategoryRef? category;
  @override
  final String serviceCode;
  @override
  final String serviceName;
  @override
  final String? description;
  @override
  @JsonKey()
  final int durationMinutes;
  final List<ServiceRateCardModel> _rateCards;
  @override
  @JsonKey()
  List<ServiceRateCardModel> get rateCards {
    if (_rateCards is EqualUnmodifiableListView) return _rateCards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rateCards);
  }

  @override
  String toString() {
    return 'ServiceItemModel(id: $id, serviceCategoryId: $serviceCategoryId, category: $category, serviceCode: $serviceCode, serviceName: $serviceName, description: $description, durationMinutes: $durationMinutes, rateCards: $rateCards)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.serviceCategoryId, serviceCategoryId) ||
                other.serviceCategoryId == serviceCategoryId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.serviceCode, serviceCode) ||
                other.serviceCode == serviceCode) &&
            (identical(other.serviceName, serviceName) ||
                other.serviceName == serviceName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            const DeepCollectionEquality().equals(
              other._rateCards,
              _rateCards,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    serviceCategoryId,
    category,
    serviceCode,
    serviceName,
    description,
    durationMinutes,
    const DeepCollectionEquality().hash(_rateCards),
  );

  /// Create a copy of ServiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceItemModelImplCopyWith<_$ServiceItemModelImpl> get copyWith =>
      __$$ServiceItemModelImplCopyWithImpl<_$ServiceItemModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceItemModelImplToJson(this);
  }
}

abstract class _ServiceItemModel implements ServiceItemModel {
  const factory _ServiceItemModel({
    required final String id,
    required final String serviceCategoryId,
    final ServiceCategoryRef? category,
    required final String serviceCode,
    required final String serviceName,
    final String? description,
    final int durationMinutes,
    final List<ServiceRateCardModel> rateCards,
  }) = _$ServiceItemModelImpl;

  factory _ServiceItemModel.fromJson(Map<String, dynamic> json) =
      _$ServiceItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get serviceCategoryId;
  @override
  ServiceCategoryRef? get category;
  @override
  String get serviceCode;
  @override
  String get serviceName;
  @override
  String? get description;
  @override
  int get durationMinutes;
  @override
  List<ServiceRateCardModel> get rateCards;

  /// Create a copy of ServiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceItemModelImplCopyWith<_$ServiceItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppliedCouponInfo _$AppliedCouponInfoFromJson(Map<String, dynamic> json) {
  return _AppliedCouponInfo.fromJson(json);
}

/// @nodoc
mixin _$AppliedCouponInfo {
  String get id => throw _privateConstructorUsedError;
  String get couponCode => throw _privateConstructorUsedError;
  String get discountType => throw _privateConstructorUsedError;

  /// Serializes this AppliedCouponInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedCouponInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedCouponInfoCopyWith<AppliedCouponInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedCouponInfoCopyWith<$Res> {
  factory $AppliedCouponInfoCopyWith(
    AppliedCouponInfo value,
    $Res Function(AppliedCouponInfo) then,
  ) = _$AppliedCouponInfoCopyWithImpl<$Res, AppliedCouponInfo>;
  @useResult
  $Res call({String id, String couponCode, String discountType});
}

/// @nodoc
class _$AppliedCouponInfoCopyWithImpl<$Res, $Val extends AppliedCouponInfo>
    implements $AppliedCouponInfoCopyWith<$Res> {
  _$AppliedCouponInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedCouponInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? couponCode = null,
    Object? discountType = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            couponCode: null == couponCode
                ? _value.couponCode
                : couponCode // ignore: cast_nullable_to_non_nullable
                      as String,
            discountType: null == discountType
                ? _value.discountType
                : discountType // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedCouponInfoImplCopyWith<$Res>
    implements $AppliedCouponInfoCopyWith<$Res> {
  factory _$$AppliedCouponInfoImplCopyWith(
    _$AppliedCouponInfoImpl value,
    $Res Function(_$AppliedCouponInfoImpl) then,
  ) = __$$AppliedCouponInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String couponCode, String discountType});
}

/// @nodoc
class __$$AppliedCouponInfoImplCopyWithImpl<$Res>
    extends _$AppliedCouponInfoCopyWithImpl<$Res, _$AppliedCouponInfoImpl>
    implements _$$AppliedCouponInfoImplCopyWith<$Res> {
  __$$AppliedCouponInfoImplCopyWithImpl(
    _$AppliedCouponInfoImpl _value,
    $Res Function(_$AppliedCouponInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedCouponInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? couponCode = null,
    Object? discountType = null,
  }) {
    return _then(
      _$AppliedCouponInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        couponCode: null == couponCode
            ? _value.couponCode
            : couponCode // ignore: cast_nullable_to_non_nullable
                  as String,
        discountType: null == discountType
            ? _value.discountType
            : discountType // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedCouponInfoImpl implements _AppliedCouponInfo {
  const _$AppliedCouponInfoImpl({
    required this.id,
    required this.couponCode,
    required this.discountType,
  });

  factory _$AppliedCouponInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedCouponInfoImplFromJson(json);

  @override
  final String id;
  @override
  final String couponCode;
  @override
  final String discountType;

  @override
  String toString() {
    return 'AppliedCouponInfo(id: $id, couponCode: $couponCode, discountType: $discountType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedCouponInfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.couponCode, couponCode) ||
                other.couponCode == couponCode) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, couponCode, discountType);

  /// Create a copy of AppliedCouponInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedCouponInfoImplCopyWith<_$AppliedCouponInfoImpl> get copyWith =>
      __$$AppliedCouponInfoImplCopyWithImpl<_$AppliedCouponInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedCouponInfoImplToJson(this);
  }
}

abstract class _AppliedCouponInfo implements AppliedCouponInfo {
  const factory _AppliedCouponInfo({
    required final String id,
    required final String couponCode,
    required final String discountType,
  }) = _$AppliedCouponInfoImpl;

  factory _AppliedCouponInfo.fromJson(Map<String, dynamic> json) =
      _$AppliedCouponInfoImpl.fromJson;

  @override
  String get id;
  @override
  String get couponCode;
  @override
  String get discountType;

  /// Create a copy of AppliedCouponInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedCouponInfoImplCopyWith<_$AppliedCouponInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EstimateItemBreakdown _$EstimateItemBreakdownFromJson(
  Map<String, dynamic> json,
) {
  return _EstimateItemBreakdown.fromJson(json);
}

/// @nodoc
mixin _$EstimateItemBreakdown {
  String get serviceId => throw _privateConstructorUsedError;
  String get serviceName => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get unitPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get totalPrice => throw _privateConstructorUsedError;

  /// Serializes this EstimateItemBreakdown to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EstimateItemBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EstimateItemBreakdownCopyWith<EstimateItemBreakdown> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EstimateItemBreakdownCopyWith<$Res> {
  factory $EstimateItemBreakdownCopyWith(
    EstimateItemBreakdown value,
    $Res Function(EstimateItemBreakdown) then,
  ) = _$EstimateItemBreakdownCopyWithImpl<$Res, EstimateItemBreakdown>;
  @useResult
  $Res call({
    String serviceId,
    String serviceName,
    int quantity,
    @JsonKey(fromJson: _numToDouble) double unitPrice,
    @JsonKey(fromJson: _numToDouble) double totalPrice,
  });
}

/// @nodoc
class _$EstimateItemBreakdownCopyWithImpl<
  $Res,
  $Val extends EstimateItemBreakdown
>
    implements $EstimateItemBreakdownCopyWith<$Res> {
  _$EstimateItemBreakdownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EstimateItemBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceId = null,
    Object? serviceName = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? totalPrice = null,
  }) {
    return _then(
      _value.copyWith(
            serviceId: null == serviceId
                ? _value.serviceId
                : serviceId // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceName: null == serviceName
                ? _value.serviceName
                : serviceName // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            unitPrice: null == unitPrice
                ? _value.unitPrice
                : unitPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            totalPrice: null == totalPrice
                ? _value.totalPrice
                : totalPrice // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EstimateItemBreakdownImplCopyWith<$Res>
    implements $EstimateItemBreakdownCopyWith<$Res> {
  factory _$$EstimateItemBreakdownImplCopyWith(
    _$EstimateItemBreakdownImpl value,
    $Res Function(_$EstimateItemBreakdownImpl) then,
  ) = __$$EstimateItemBreakdownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String serviceId,
    String serviceName,
    int quantity,
    @JsonKey(fromJson: _numToDouble) double unitPrice,
    @JsonKey(fromJson: _numToDouble) double totalPrice,
  });
}

/// @nodoc
class __$$EstimateItemBreakdownImplCopyWithImpl<$Res>
    extends
        _$EstimateItemBreakdownCopyWithImpl<$Res, _$EstimateItemBreakdownImpl>
    implements _$$EstimateItemBreakdownImplCopyWith<$Res> {
  __$$EstimateItemBreakdownImplCopyWithImpl(
    _$EstimateItemBreakdownImpl _value,
    $Res Function(_$EstimateItemBreakdownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EstimateItemBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceId = null,
    Object? serviceName = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? totalPrice = null,
  }) {
    return _then(
      _$EstimateItemBreakdownImpl(
        serviceId: null == serviceId
            ? _value.serviceId
            : serviceId // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceName: null == serviceName
            ? _value.serviceName
            : serviceName // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        unitPrice: null == unitPrice
            ? _value.unitPrice
            : unitPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        totalPrice: null == totalPrice
            ? _value.totalPrice
            : totalPrice // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EstimateItemBreakdownImpl implements _EstimateItemBreakdown {
  const _$EstimateItemBreakdownImpl({
    required this.serviceId,
    required this.serviceName,
    required this.quantity,
    @JsonKey(fromJson: _numToDouble) required this.unitPrice,
    @JsonKey(fromJson: _numToDouble) required this.totalPrice,
  });

  factory _$EstimateItemBreakdownImpl.fromJson(Map<String, dynamic> json) =>
      _$$EstimateItemBreakdownImplFromJson(json);

  @override
  final String serviceId;
  @override
  final String serviceName;
  @override
  final int quantity;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double unitPrice;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double totalPrice;

  @override
  String toString() {
    return 'EstimateItemBreakdown(serviceId: $serviceId, serviceName: $serviceName, quantity: $quantity, unitPrice: $unitPrice, totalPrice: $totalPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EstimateItemBreakdownImpl &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.serviceName, serviceName) ||
                other.serviceName == serviceName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    serviceId,
    serviceName,
    quantity,
    unitPrice,
    totalPrice,
  );

  /// Create a copy of EstimateItemBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EstimateItemBreakdownImplCopyWith<_$EstimateItemBreakdownImpl>
  get copyWith =>
      __$$EstimateItemBreakdownImplCopyWithImpl<_$EstimateItemBreakdownImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EstimateItemBreakdownImplToJson(this);
  }
}

abstract class _EstimateItemBreakdown implements EstimateItemBreakdown {
  const factory _EstimateItemBreakdown({
    required final String serviceId,
    required final String serviceName,
    required final int quantity,
    @JsonKey(fromJson: _numToDouble) required final double unitPrice,
    @JsonKey(fromJson: _numToDouble) required final double totalPrice,
  }) = _$EstimateItemBreakdownImpl;

  factory _EstimateItemBreakdown.fromJson(Map<String, dynamic> json) =
      _$EstimateItemBreakdownImpl.fromJson;

  @override
  String get serviceId;
  @override
  String get serviceName;
  @override
  int get quantity;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get unitPrice;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get totalPrice;

  /// Create a copy of EstimateItemBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EstimateItemBreakdownImplCopyWith<_$EstimateItemBreakdownImpl>
  get copyWith => throw _privateConstructorUsedError;
}

EstimateInventoryBreakdown _$EstimateInventoryBreakdownFromJson(
  Map<String, dynamic> json,
) {
  return _EstimateInventoryBreakdown.fromJson(json);
}

/// @nodoc
mixin _$EstimateInventoryBreakdown {
  String get inventoryItemId => throw _privateConstructorUsedError;
  String get itemName => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get itemVolumeCuft => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get packingCharge => throw _privateConstructorUsedError;

  /// Serializes this EstimateInventoryBreakdown to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EstimateInventoryBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EstimateInventoryBreakdownCopyWith<EstimateInventoryBreakdown>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EstimateInventoryBreakdownCopyWith<$Res> {
  factory $EstimateInventoryBreakdownCopyWith(
    EstimateInventoryBreakdown value,
    $Res Function(EstimateInventoryBreakdown) then,
  ) =
      _$EstimateInventoryBreakdownCopyWithImpl<
        $Res,
        EstimateInventoryBreakdown
      >;
  @useResult
  $Res call({
    String inventoryItemId,
    String itemName,
    int quantity,
    @JsonKey(fromJson: _numToDouble) double itemVolumeCuft,
    @JsonKey(fromJson: _numToDouble) double packingCharge,
  });
}

/// @nodoc
class _$EstimateInventoryBreakdownCopyWithImpl<
  $Res,
  $Val extends EstimateInventoryBreakdown
>
    implements $EstimateInventoryBreakdownCopyWith<$Res> {
  _$EstimateInventoryBreakdownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EstimateInventoryBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryItemId = null,
    Object? itemName = null,
    Object? quantity = null,
    Object? itemVolumeCuft = null,
    Object? packingCharge = null,
  }) {
    return _then(
      _value.copyWith(
            inventoryItemId: null == inventoryItemId
                ? _value.inventoryItemId
                : inventoryItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            itemVolumeCuft: null == itemVolumeCuft
                ? _value.itemVolumeCuft
                : itemVolumeCuft // ignore: cast_nullable_to_non_nullable
                      as double,
            packingCharge: null == packingCharge
                ? _value.packingCharge
                : packingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EstimateInventoryBreakdownImplCopyWith<$Res>
    implements $EstimateInventoryBreakdownCopyWith<$Res> {
  factory _$$EstimateInventoryBreakdownImplCopyWith(
    _$EstimateInventoryBreakdownImpl value,
    $Res Function(_$EstimateInventoryBreakdownImpl) then,
  ) = __$$EstimateInventoryBreakdownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String inventoryItemId,
    String itemName,
    int quantity,
    @JsonKey(fromJson: _numToDouble) double itemVolumeCuft,
    @JsonKey(fromJson: _numToDouble) double packingCharge,
  });
}

/// @nodoc
class __$$EstimateInventoryBreakdownImplCopyWithImpl<$Res>
    extends
        _$EstimateInventoryBreakdownCopyWithImpl<
          $Res,
          _$EstimateInventoryBreakdownImpl
        >
    implements _$$EstimateInventoryBreakdownImplCopyWith<$Res> {
  __$$EstimateInventoryBreakdownImplCopyWithImpl(
    _$EstimateInventoryBreakdownImpl _value,
    $Res Function(_$EstimateInventoryBreakdownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EstimateInventoryBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryItemId = null,
    Object? itemName = null,
    Object? quantity = null,
    Object? itemVolumeCuft = null,
    Object? packingCharge = null,
  }) {
    return _then(
      _$EstimateInventoryBreakdownImpl(
        inventoryItemId: null == inventoryItemId
            ? _value.inventoryItemId
            : inventoryItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        itemVolumeCuft: null == itemVolumeCuft
            ? _value.itemVolumeCuft
            : itemVolumeCuft // ignore: cast_nullable_to_non_nullable
                  as double,
        packingCharge: null == packingCharge
            ? _value.packingCharge
            : packingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EstimateInventoryBreakdownImpl implements _EstimateInventoryBreakdown {
  const _$EstimateInventoryBreakdownImpl({
    required this.inventoryItemId,
    required this.itemName,
    required this.quantity,
    @JsonKey(fromJson: _numToDouble) required this.itemVolumeCuft,
    @JsonKey(fromJson: _numToDouble) required this.packingCharge,
  });

  factory _$EstimateInventoryBreakdownImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$EstimateInventoryBreakdownImplFromJson(json);

  @override
  final String inventoryItemId;
  @override
  final String itemName;
  @override
  final int quantity;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double itemVolumeCuft;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double packingCharge;

  @override
  String toString() {
    return 'EstimateInventoryBreakdown(inventoryItemId: $inventoryItemId, itemName: $itemName, quantity: $quantity, itemVolumeCuft: $itemVolumeCuft, packingCharge: $packingCharge)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EstimateInventoryBreakdownImpl &&
            (identical(other.inventoryItemId, inventoryItemId) ||
                other.inventoryItemId == inventoryItemId) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.itemVolumeCuft, itemVolumeCuft) ||
                other.itemVolumeCuft == itemVolumeCuft) &&
            (identical(other.packingCharge, packingCharge) ||
                other.packingCharge == packingCharge));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    inventoryItemId,
    itemName,
    quantity,
    itemVolumeCuft,
    packingCharge,
  );

  /// Create a copy of EstimateInventoryBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EstimateInventoryBreakdownImplCopyWith<_$EstimateInventoryBreakdownImpl>
  get copyWith =>
      __$$EstimateInventoryBreakdownImplCopyWithImpl<
        _$EstimateInventoryBreakdownImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EstimateInventoryBreakdownImplToJson(this);
  }
}

abstract class _EstimateInventoryBreakdown
    implements EstimateInventoryBreakdown {
  const factory _EstimateInventoryBreakdown({
    required final String inventoryItemId,
    required final String itemName,
    required final int quantity,
    @JsonKey(fromJson: _numToDouble) required final double itemVolumeCuft,
    @JsonKey(fromJson: _numToDouble) required final double packingCharge,
  }) = _$EstimateInventoryBreakdownImpl;

  factory _EstimateInventoryBreakdown.fromJson(Map<String, dynamic> json) =
      _$EstimateInventoryBreakdownImpl.fromJson;

  @override
  String get inventoryItemId;
  @override
  String get itemName;
  @override
  int get quantity;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get itemVolumeCuft;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get packingCharge;

  /// Create a copy of EstimateInventoryBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EstimateInventoryBreakdownImplCopyWith<_$EstimateInventoryBreakdownImpl>
  get copyWith => throw _privateConstructorUsedError;
}

FareEstimateModel _$FareEstimateModelFromJson(Map<String, dynamic> json) {
  return _FareEstimateModel.fromJson(json);
}

/// @nodoc
mixin _$FareEstimateModel {
  String get bookingType => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get baseFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get distanceFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get itemsFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get inventoryVolumeFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get laborCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get floorCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get packingCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get waitingCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get surgeCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get discountAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get taxesAndFees => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get totalFare => throw _privateConstructorUsedError;
  AppliedCouponInfo? get appliedCoupon => throw _privateConstructorUsedError;
  List<EstimateItemBreakdown> get itemBreakdowns =>
      throw _privateConstructorUsedError;
  List<EstimateInventoryBreakdown> get inventoryBreakdowns =>
      throw _privateConstructorUsedError;

  /// Serializes this FareEstimateModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FareEstimateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FareEstimateModelCopyWith<FareEstimateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FareEstimateModelCopyWith<$Res> {
  factory $FareEstimateModelCopyWith(
    FareEstimateModel value,
    $Res Function(FareEstimateModel) then,
  ) = _$FareEstimateModelCopyWithImpl<$Res, FareEstimateModel>;
  @useResult
  $Res call({
    String bookingType,
    String currency,
    @JsonKey(fromJson: _numToDouble) double baseFare,
    @JsonKey(fromJson: _numToDouble) double distanceFare,
    @JsonKey(fromJson: _numToDouble) double itemsFare,
    @JsonKey(fromJson: _numToDouble) double inventoryVolumeFare,
    @JsonKey(fromJson: _numToDouble) double laborCharge,
    @JsonKey(fromJson: _numToDouble) double floorCharge,
    @JsonKey(fromJson: _numToDouble) double packingCharge,
    @JsonKey(fromJson: _numToDouble) double waitingCharge,
    @JsonKey(fromJson: _numToDouble) double surgeCharge,
    @JsonKey(fromJson: _numToDouble) double discountAmount,
    @JsonKey(fromJson: _numToDouble) double taxesAndFees,
    @JsonKey(fromJson: _numToDouble) double totalFare,
    AppliedCouponInfo? appliedCoupon,
    List<EstimateItemBreakdown> itemBreakdowns,
    List<EstimateInventoryBreakdown> inventoryBreakdowns,
  });

  $AppliedCouponInfoCopyWith<$Res>? get appliedCoupon;
}

/// @nodoc
class _$FareEstimateModelCopyWithImpl<$Res, $Val extends FareEstimateModel>
    implements $FareEstimateModelCopyWith<$Res> {
  _$FareEstimateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FareEstimateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bookingType = null,
    Object? currency = null,
    Object? baseFare = null,
    Object? distanceFare = null,
    Object? itemsFare = null,
    Object? inventoryVolumeFare = null,
    Object? laborCharge = null,
    Object? floorCharge = null,
    Object? packingCharge = null,
    Object? waitingCharge = null,
    Object? surgeCharge = null,
    Object? discountAmount = null,
    Object? taxesAndFees = null,
    Object? totalFare = null,
    Object? appliedCoupon = freezed,
    Object? itemBreakdowns = null,
    Object? inventoryBreakdowns = null,
  }) {
    return _then(
      _value.copyWith(
            bookingType: null == bookingType
                ? _value.bookingType
                : bookingType // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            baseFare: null == baseFare
                ? _value.baseFare
                : baseFare // ignore: cast_nullable_to_non_nullable
                      as double,
            distanceFare: null == distanceFare
                ? _value.distanceFare
                : distanceFare // ignore: cast_nullable_to_non_nullable
                      as double,
            itemsFare: null == itemsFare
                ? _value.itemsFare
                : itemsFare // ignore: cast_nullable_to_non_nullable
                      as double,
            inventoryVolumeFare: null == inventoryVolumeFare
                ? _value.inventoryVolumeFare
                : inventoryVolumeFare // ignore: cast_nullable_to_non_nullable
                      as double,
            laborCharge: null == laborCharge
                ? _value.laborCharge
                : laborCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            floorCharge: null == floorCharge
                ? _value.floorCharge
                : floorCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            packingCharge: null == packingCharge
                ? _value.packingCharge
                : packingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            waitingCharge: null == waitingCharge
                ? _value.waitingCharge
                : waitingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            surgeCharge: null == surgeCharge
                ? _value.surgeCharge
                : surgeCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            discountAmount: null == discountAmount
                ? _value.discountAmount
                : discountAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            taxesAndFees: null == taxesAndFees
                ? _value.taxesAndFees
                : taxesAndFees // ignore: cast_nullable_to_non_nullable
                      as double,
            totalFare: null == totalFare
                ? _value.totalFare
                : totalFare // ignore: cast_nullable_to_non_nullable
                      as double,
            appliedCoupon: freezed == appliedCoupon
                ? _value.appliedCoupon
                : appliedCoupon // ignore: cast_nullable_to_non_nullable
                      as AppliedCouponInfo?,
            itemBreakdowns: null == itemBreakdowns
                ? _value.itemBreakdowns
                : itemBreakdowns // ignore: cast_nullable_to_non_nullable
                      as List<EstimateItemBreakdown>,
            inventoryBreakdowns: null == inventoryBreakdowns
                ? _value.inventoryBreakdowns
                : inventoryBreakdowns // ignore: cast_nullable_to_non_nullable
                      as List<EstimateInventoryBreakdown>,
          )
          as $Val,
    );
  }

  /// Create a copy of FareEstimateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppliedCouponInfoCopyWith<$Res>? get appliedCoupon {
    if (_value.appliedCoupon == null) {
      return null;
    }

    return $AppliedCouponInfoCopyWith<$Res>(_value.appliedCoupon!, (value) {
      return _then(_value.copyWith(appliedCoupon: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FareEstimateModelImplCopyWith<$Res>
    implements $FareEstimateModelCopyWith<$Res> {
  factory _$$FareEstimateModelImplCopyWith(
    _$FareEstimateModelImpl value,
    $Res Function(_$FareEstimateModelImpl) then,
  ) = __$$FareEstimateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String bookingType,
    String currency,
    @JsonKey(fromJson: _numToDouble) double baseFare,
    @JsonKey(fromJson: _numToDouble) double distanceFare,
    @JsonKey(fromJson: _numToDouble) double itemsFare,
    @JsonKey(fromJson: _numToDouble) double inventoryVolumeFare,
    @JsonKey(fromJson: _numToDouble) double laborCharge,
    @JsonKey(fromJson: _numToDouble) double floorCharge,
    @JsonKey(fromJson: _numToDouble) double packingCharge,
    @JsonKey(fromJson: _numToDouble) double waitingCharge,
    @JsonKey(fromJson: _numToDouble) double surgeCharge,
    @JsonKey(fromJson: _numToDouble) double discountAmount,
    @JsonKey(fromJson: _numToDouble) double taxesAndFees,
    @JsonKey(fromJson: _numToDouble) double totalFare,
    AppliedCouponInfo? appliedCoupon,
    List<EstimateItemBreakdown> itemBreakdowns,
    List<EstimateInventoryBreakdown> inventoryBreakdowns,
  });

  @override
  $AppliedCouponInfoCopyWith<$Res>? get appliedCoupon;
}

/// @nodoc
class __$$FareEstimateModelImplCopyWithImpl<$Res>
    extends _$FareEstimateModelCopyWithImpl<$Res, _$FareEstimateModelImpl>
    implements _$$FareEstimateModelImplCopyWith<$Res> {
  __$$FareEstimateModelImplCopyWithImpl(
    _$FareEstimateModelImpl _value,
    $Res Function(_$FareEstimateModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FareEstimateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bookingType = null,
    Object? currency = null,
    Object? baseFare = null,
    Object? distanceFare = null,
    Object? itemsFare = null,
    Object? inventoryVolumeFare = null,
    Object? laborCharge = null,
    Object? floorCharge = null,
    Object? packingCharge = null,
    Object? waitingCharge = null,
    Object? surgeCharge = null,
    Object? discountAmount = null,
    Object? taxesAndFees = null,
    Object? totalFare = null,
    Object? appliedCoupon = freezed,
    Object? itemBreakdowns = null,
    Object? inventoryBreakdowns = null,
  }) {
    return _then(
      _$FareEstimateModelImpl(
        bookingType: null == bookingType
            ? _value.bookingType
            : bookingType // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        baseFare: null == baseFare
            ? _value.baseFare
            : baseFare // ignore: cast_nullable_to_non_nullable
                  as double,
        distanceFare: null == distanceFare
            ? _value.distanceFare
            : distanceFare // ignore: cast_nullable_to_non_nullable
                  as double,
        itemsFare: null == itemsFare
            ? _value.itemsFare
            : itemsFare // ignore: cast_nullable_to_non_nullable
                  as double,
        inventoryVolumeFare: null == inventoryVolumeFare
            ? _value.inventoryVolumeFare
            : inventoryVolumeFare // ignore: cast_nullable_to_non_nullable
                  as double,
        laborCharge: null == laborCharge
            ? _value.laborCharge
            : laborCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        floorCharge: null == floorCharge
            ? _value.floorCharge
            : floorCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        packingCharge: null == packingCharge
            ? _value.packingCharge
            : packingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        waitingCharge: null == waitingCharge
            ? _value.waitingCharge
            : waitingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        surgeCharge: null == surgeCharge
            ? _value.surgeCharge
            : surgeCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        discountAmount: null == discountAmount
            ? _value.discountAmount
            : discountAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        taxesAndFees: null == taxesAndFees
            ? _value.taxesAndFees
            : taxesAndFees // ignore: cast_nullable_to_non_nullable
                  as double,
        totalFare: null == totalFare
            ? _value.totalFare
            : totalFare // ignore: cast_nullable_to_non_nullable
                  as double,
        appliedCoupon: freezed == appliedCoupon
            ? _value.appliedCoupon
            : appliedCoupon // ignore: cast_nullable_to_non_nullable
                  as AppliedCouponInfo?,
        itemBreakdowns: null == itemBreakdowns
            ? _value._itemBreakdowns
            : itemBreakdowns // ignore: cast_nullable_to_non_nullable
                  as List<EstimateItemBreakdown>,
        inventoryBreakdowns: null == inventoryBreakdowns
            ? _value._inventoryBreakdowns
            : inventoryBreakdowns // ignore: cast_nullable_to_non_nullable
                  as List<EstimateInventoryBreakdown>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FareEstimateModelImpl implements _FareEstimateModel {
  const _$FareEstimateModelImpl({
    required this.bookingType,
    this.currency = 'INR',
    @JsonKey(fromJson: _numToDouble) this.baseFare = 0,
    @JsonKey(fromJson: _numToDouble) this.distanceFare = 0,
    @JsonKey(fromJson: _numToDouble) this.itemsFare = 0,
    @JsonKey(fromJson: _numToDouble) this.inventoryVolumeFare = 0,
    @JsonKey(fromJson: _numToDouble) this.laborCharge = 0,
    @JsonKey(fromJson: _numToDouble) this.floorCharge = 0,
    @JsonKey(fromJson: _numToDouble) this.packingCharge = 0,
    @JsonKey(fromJson: _numToDouble) this.waitingCharge = 0,
    @JsonKey(fromJson: _numToDouble) this.surgeCharge = 0,
    @JsonKey(fromJson: _numToDouble) this.discountAmount = 0,
    @JsonKey(fromJson: _numToDouble) this.taxesAndFees = 0,
    @JsonKey(fromJson: _numToDouble) this.totalFare = 0,
    this.appliedCoupon,
    final List<EstimateItemBreakdown> itemBreakdowns =
        const <EstimateItemBreakdown>[],
    final List<EstimateInventoryBreakdown> inventoryBreakdowns =
        const <EstimateInventoryBreakdown>[],
  }) : _itemBreakdowns = itemBreakdowns,
       _inventoryBreakdowns = inventoryBreakdowns;

  factory _$FareEstimateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FareEstimateModelImplFromJson(json);

  @override
  final String bookingType;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double baseFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double distanceFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double itemsFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double inventoryVolumeFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double laborCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double floorCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double packingCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double waitingCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double surgeCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double discountAmount;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double taxesAndFees;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double totalFare;
  @override
  final AppliedCouponInfo? appliedCoupon;
  final List<EstimateItemBreakdown> _itemBreakdowns;
  @override
  @JsonKey()
  List<EstimateItemBreakdown> get itemBreakdowns {
    if (_itemBreakdowns is EqualUnmodifiableListView) return _itemBreakdowns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemBreakdowns);
  }

  final List<EstimateInventoryBreakdown> _inventoryBreakdowns;
  @override
  @JsonKey()
  List<EstimateInventoryBreakdown> get inventoryBreakdowns {
    if (_inventoryBreakdowns is EqualUnmodifiableListView)
      return _inventoryBreakdowns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventoryBreakdowns);
  }

  @override
  String toString() {
    return 'FareEstimateModel(bookingType: $bookingType, currency: $currency, baseFare: $baseFare, distanceFare: $distanceFare, itemsFare: $itemsFare, inventoryVolumeFare: $inventoryVolumeFare, laborCharge: $laborCharge, floorCharge: $floorCharge, packingCharge: $packingCharge, waitingCharge: $waitingCharge, surgeCharge: $surgeCharge, discountAmount: $discountAmount, taxesAndFees: $taxesAndFees, totalFare: $totalFare, appliedCoupon: $appliedCoupon, itemBreakdowns: $itemBreakdowns, inventoryBreakdowns: $inventoryBreakdowns)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FareEstimateModelImpl &&
            (identical(other.bookingType, bookingType) ||
                other.bookingType == bookingType) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.baseFare, baseFare) ||
                other.baseFare == baseFare) &&
            (identical(other.distanceFare, distanceFare) ||
                other.distanceFare == distanceFare) &&
            (identical(other.itemsFare, itemsFare) ||
                other.itemsFare == itemsFare) &&
            (identical(other.inventoryVolumeFare, inventoryVolumeFare) ||
                other.inventoryVolumeFare == inventoryVolumeFare) &&
            (identical(other.laborCharge, laborCharge) ||
                other.laborCharge == laborCharge) &&
            (identical(other.floorCharge, floorCharge) ||
                other.floorCharge == floorCharge) &&
            (identical(other.packingCharge, packingCharge) ||
                other.packingCharge == packingCharge) &&
            (identical(other.waitingCharge, waitingCharge) ||
                other.waitingCharge == waitingCharge) &&
            (identical(other.surgeCharge, surgeCharge) ||
                other.surgeCharge == surgeCharge) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxesAndFees, taxesAndFees) ||
                other.taxesAndFees == taxesAndFees) &&
            (identical(other.totalFare, totalFare) ||
                other.totalFare == totalFare) &&
            (identical(other.appliedCoupon, appliedCoupon) ||
                other.appliedCoupon == appliedCoupon) &&
            const DeepCollectionEquality().equals(
              other._itemBreakdowns,
              _itemBreakdowns,
            ) &&
            const DeepCollectionEquality().equals(
              other._inventoryBreakdowns,
              _inventoryBreakdowns,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    bookingType,
    currency,
    baseFare,
    distanceFare,
    itemsFare,
    inventoryVolumeFare,
    laborCharge,
    floorCharge,
    packingCharge,
    waitingCharge,
    surgeCharge,
    discountAmount,
    taxesAndFees,
    totalFare,
    appliedCoupon,
    const DeepCollectionEquality().hash(_itemBreakdowns),
    const DeepCollectionEquality().hash(_inventoryBreakdowns),
  );

  /// Create a copy of FareEstimateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FareEstimateModelImplCopyWith<_$FareEstimateModelImpl> get copyWith =>
      __$$FareEstimateModelImplCopyWithImpl<_$FareEstimateModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FareEstimateModelImplToJson(this);
  }
}

abstract class _FareEstimateModel implements FareEstimateModel {
  const factory _FareEstimateModel({
    required final String bookingType,
    final String currency,
    @JsonKey(fromJson: _numToDouble) final double baseFare,
    @JsonKey(fromJson: _numToDouble) final double distanceFare,
    @JsonKey(fromJson: _numToDouble) final double itemsFare,
    @JsonKey(fromJson: _numToDouble) final double inventoryVolumeFare,
    @JsonKey(fromJson: _numToDouble) final double laborCharge,
    @JsonKey(fromJson: _numToDouble) final double floorCharge,
    @JsonKey(fromJson: _numToDouble) final double packingCharge,
    @JsonKey(fromJson: _numToDouble) final double waitingCharge,
    @JsonKey(fromJson: _numToDouble) final double surgeCharge,
    @JsonKey(fromJson: _numToDouble) final double discountAmount,
    @JsonKey(fromJson: _numToDouble) final double taxesAndFees,
    @JsonKey(fromJson: _numToDouble) final double totalFare,
    final AppliedCouponInfo? appliedCoupon,
    final List<EstimateItemBreakdown> itemBreakdowns,
    final List<EstimateInventoryBreakdown> inventoryBreakdowns,
  }) = _$FareEstimateModelImpl;

  factory _FareEstimateModel.fromJson(Map<String, dynamic> json) =
      _$FareEstimateModelImpl.fromJson;

  @override
  String get bookingType;
  @override
  String get currency;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get baseFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get distanceFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get itemsFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get inventoryVolumeFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get laborCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get floorCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get packingCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get waitingCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get surgeCharge;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get discountAmount;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get taxesAndFees;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get totalFare;
  @override
  AppliedCouponInfo? get appliedCoupon;
  @override
  List<EstimateItemBreakdown> get itemBreakdowns;
  @override
  List<EstimateInventoryBreakdown> get inventoryBreakdowns;

  /// Create a copy of FareEstimateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FareEstimateModelImplCopyWith<_$FareEstimateModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CouponValidationModel _$CouponValidationModelFromJson(
  Map<String, dynamic> json,
) {
  return _CouponValidationModel.fromJson(json);
}

/// @nodoc
mixin _$CouponValidationModel {
  String get couponId => throw _privateConstructorUsedError;
  String get couponCode => throw _privateConstructorUsedError;
  String get discountType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get discountAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get finalAmountBeforeTax => throw _privateConstructorUsedError;

  /// Serializes this CouponValidationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CouponValidationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CouponValidationModelCopyWith<CouponValidationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CouponValidationModelCopyWith<$Res> {
  factory $CouponValidationModelCopyWith(
    CouponValidationModel value,
    $Res Function(CouponValidationModel) then,
  ) = _$CouponValidationModelCopyWithImpl<$Res, CouponValidationModel>;
  @useResult
  $Res call({
    String couponId,
    String couponCode,
    String discountType,
    @JsonKey(fromJson: _numToDouble) double discountAmount,
    @JsonKey(fromJson: _numToDouble) double finalAmountBeforeTax,
  });
}

/// @nodoc
class _$CouponValidationModelCopyWithImpl<
  $Res,
  $Val extends CouponValidationModel
>
    implements $CouponValidationModelCopyWith<$Res> {
  _$CouponValidationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CouponValidationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? couponId = null,
    Object? couponCode = null,
    Object? discountType = null,
    Object? discountAmount = null,
    Object? finalAmountBeforeTax = null,
  }) {
    return _then(
      _value.copyWith(
            couponId: null == couponId
                ? _value.couponId
                : couponId // ignore: cast_nullable_to_non_nullable
                      as String,
            couponCode: null == couponCode
                ? _value.couponCode
                : couponCode // ignore: cast_nullable_to_non_nullable
                      as String,
            discountType: null == discountType
                ? _value.discountType
                : discountType // ignore: cast_nullable_to_non_nullable
                      as String,
            discountAmount: null == discountAmount
                ? _value.discountAmount
                : discountAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            finalAmountBeforeTax: null == finalAmountBeforeTax
                ? _value.finalAmountBeforeTax
                : finalAmountBeforeTax // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CouponValidationModelImplCopyWith<$Res>
    implements $CouponValidationModelCopyWith<$Res> {
  factory _$$CouponValidationModelImplCopyWith(
    _$CouponValidationModelImpl value,
    $Res Function(_$CouponValidationModelImpl) then,
  ) = __$$CouponValidationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String couponId,
    String couponCode,
    String discountType,
    @JsonKey(fromJson: _numToDouble) double discountAmount,
    @JsonKey(fromJson: _numToDouble) double finalAmountBeforeTax,
  });
}

/// @nodoc
class __$$CouponValidationModelImplCopyWithImpl<$Res>
    extends
        _$CouponValidationModelCopyWithImpl<$Res, _$CouponValidationModelImpl>
    implements _$$CouponValidationModelImplCopyWith<$Res> {
  __$$CouponValidationModelImplCopyWithImpl(
    _$CouponValidationModelImpl _value,
    $Res Function(_$CouponValidationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CouponValidationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? couponId = null,
    Object? couponCode = null,
    Object? discountType = null,
    Object? discountAmount = null,
    Object? finalAmountBeforeTax = null,
  }) {
    return _then(
      _$CouponValidationModelImpl(
        couponId: null == couponId
            ? _value.couponId
            : couponId // ignore: cast_nullable_to_non_nullable
                  as String,
        couponCode: null == couponCode
            ? _value.couponCode
            : couponCode // ignore: cast_nullable_to_non_nullable
                  as String,
        discountType: null == discountType
            ? _value.discountType
            : discountType // ignore: cast_nullable_to_non_nullable
                  as String,
        discountAmount: null == discountAmount
            ? _value.discountAmount
            : discountAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        finalAmountBeforeTax: null == finalAmountBeforeTax
            ? _value.finalAmountBeforeTax
            : finalAmountBeforeTax // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CouponValidationModelImpl implements _CouponValidationModel {
  const _$CouponValidationModelImpl({
    required this.couponId,
    required this.couponCode,
    required this.discountType,
    @JsonKey(fromJson: _numToDouble) required this.discountAmount,
    @JsonKey(fromJson: _numToDouble) required this.finalAmountBeforeTax,
  });

  factory _$CouponValidationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CouponValidationModelImplFromJson(json);

  @override
  final String couponId;
  @override
  final String couponCode;
  @override
  final String discountType;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double discountAmount;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double finalAmountBeforeTax;

  @override
  String toString() {
    return 'CouponValidationModel(couponId: $couponId, couponCode: $couponCode, discountType: $discountType, discountAmount: $discountAmount, finalAmountBeforeTax: $finalAmountBeforeTax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CouponValidationModelImpl &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
            (identical(other.couponCode, couponCode) ||
                other.couponCode == couponCode) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.finalAmountBeforeTax, finalAmountBeforeTax) ||
                other.finalAmountBeforeTax == finalAmountBeforeTax));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    couponId,
    couponCode,
    discountType,
    discountAmount,
    finalAmountBeforeTax,
  );

  /// Create a copy of CouponValidationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CouponValidationModelImplCopyWith<_$CouponValidationModelImpl>
  get copyWith =>
      __$$CouponValidationModelImplCopyWithImpl<_$CouponValidationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CouponValidationModelImplToJson(this);
  }
}

abstract class _CouponValidationModel implements CouponValidationModel {
  const factory _CouponValidationModel({
    required final String couponId,
    required final String couponCode,
    required final String discountType,
    @JsonKey(fromJson: _numToDouble) required final double discountAmount,
    @JsonKey(fromJson: _numToDouble) required final double finalAmountBeforeTax,
  }) = _$CouponValidationModelImpl;

  factory _CouponValidationModel.fromJson(Map<String, dynamic> json) =
      _$CouponValidationModelImpl.fromJson;

  @override
  String get couponId;
  @override
  String get couponCode;
  @override
  String get discountType;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get discountAmount;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get finalAmountBeforeTax;

  /// Create a copy of CouponValidationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CouponValidationModelImplCopyWith<_$CouponValidationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

InventoryItemModel _$InventoryItemModelFromJson(Map<String, dynamic> json) {
  return _InventoryItemModel.fromJson(json);
}

/// @nodoc
mixin _$InventoryItemModel {
  String get id => throw _privateConstructorUsedError;
  String get itemName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get estimatedVolumeCuft => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToNullableDouble)
  double? get estimatedWeightKg => throw _privateConstructorUsedError;
  bool get requiresDismantling => throw _privateConstructorUsedError;
  bool get fragile => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get basePackingCharge => throw _privateConstructorUsedError;

  /// Serializes this InventoryItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InventoryItemModelCopyWith<InventoryItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryItemModelCopyWith<$Res> {
  factory $InventoryItemModelCopyWith(
    InventoryItemModel value,
    $Res Function(InventoryItemModel) then,
  ) = _$InventoryItemModelCopyWithImpl<$Res, InventoryItemModel>;
  @useResult
  $Res call({
    String id,
    String itemName,
    @JsonKey(fromJson: _numToDouble) double estimatedVolumeCuft,
    @JsonKey(fromJson: _numToNullableDouble) double? estimatedWeightKg,
    bool requiresDismantling,
    bool fragile,
    @JsonKey(fromJson: _numToDouble) double basePackingCharge,
  });
}

/// @nodoc
class _$InventoryItemModelCopyWithImpl<$Res, $Val extends InventoryItemModel>
    implements $InventoryItemModelCopyWith<$Res> {
  _$InventoryItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemName = null,
    Object? estimatedVolumeCuft = null,
    Object? estimatedWeightKg = freezed,
    Object? requiresDismantling = null,
    Object? fragile = null,
    Object? basePackingCharge = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            estimatedVolumeCuft: null == estimatedVolumeCuft
                ? _value.estimatedVolumeCuft
                : estimatedVolumeCuft // ignore: cast_nullable_to_non_nullable
                      as double,
            estimatedWeightKg: freezed == estimatedWeightKg
                ? _value.estimatedWeightKg
                : estimatedWeightKg // ignore: cast_nullable_to_non_nullable
                      as double?,
            requiresDismantling: null == requiresDismantling
                ? _value.requiresDismantling
                : requiresDismantling // ignore: cast_nullable_to_non_nullable
                      as bool,
            fragile: null == fragile
                ? _value.fragile
                : fragile // ignore: cast_nullable_to_non_nullable
                      as bool,
            basePackingCharge: null == basePackingCharge
                ? _value.basePackingCharge
                : basePackingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InventoryItemModelImplCopyWith<$Res>
    implements $InventoryItemModelCopyWith<$Res> {
  factory _$$InventoryItemModelImplCopyWith(
    _$InventoryItemModelImpl value,
    $Res Function(_$InventoryItemModelImpl) then,
  ) = __$$InventoryItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemName,
    @JsonKey(fromJson: _numToDouble) double estimatedVolumeCuft,
    @JsonKey(fromJson: _numToNullableDouble) double? estimatedWeightKg,
    bool requiresDismantling,
    bool fragile,
    @JsonKey(fromJson: _numToDouble) double basePackingCharge,
  });
}

/// @nodoc
class __$$InventoryItemModelImplCopyWithImpl<$Res>
    extends _$InventoryItemModelCopyWithImpl<$Res, _$InventoryItemModelImpl>
    implements _$$InventoryItemModelImplCopyWith<$Res> {
  __$$InventoryItemModelImplCopyWithImpl(
    _$InventoryItemModelImpl _value,
    $Res Function(_$InventoryItemModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemName = null,
    Object? estimatedVolumeCuft = null,
    Object? estimatedWeightKg = freezed,
    Object? requiresDismantling = null,
    Object? fragile = null,
    Object? basePackingCharge = null,
  }) {
    return _then(
      _$InventoryItemModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        estimatedVolumeCuft: null == estimatedVolumeCuft
            ? _value.estimatedVolumeCuft
            : estimatedVolumeCuft // ignore: cast_nullable_to_non_nullable
                  as double,
        estimatedWeightKg: freezed == estimatedWeightKg
            ? _value.estimatedWeightKg
            : estimatedWeightKg // ignore: cast_nullable_to_non_nullable
                  as double?,
        requiresDismantling: null == requiresDismantling
            ? _value.requiresDismantling
            : requiresDismantling // ignore: cast_nullable_to_non_nullable
                  as bool,
        fragile: null == fragile
            ? _value.fragile
            : fragile // ignore: cast_nullable_to_non_nullable
                  as bool,
        basePackingCharge: null == basePackingCharge
            ? _value.basePackingCharge
            : basePackingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryItemModelImpl implements _InventoryItemModel {
  const _$InventoryItemModelImpl({
    required this.id,
    required this.itemName,
    @JsonKey(fromJson: _numToDouble) this.estimatedVolumeCuft = 0,
    @JsonKey(fromJson: _numToNullableDouble) this.estimatedWeightKg,
    this.requiresDismantling = false,
    this.fragile = false,
    @JsonKey(fromJson: _numToDouble) this.basePackingCharge = 0,
  });

  factory _$InventoryItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String itemName;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double estimatedVolumeCuft;
  @override
  @JsonKey(fromJson: _numToNullableDouble)
  final double? estimatedWeightKg;
  @override
  @JsonKey()
  final bool requiresDismantling;
  @override
  @JsonKey()
  final bool fragile;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double basePackingCharge;

  @override
  String toString() {
    return 'InventoryItemModel(id: $id, itemName: $itemName, estimatedVolumeCuft: $estimatedVolumeCuft, estimatedWeightKg: $estimatedWeightKg, requiresDismantling: $requiresDismantling, fragile: $fragile, basePackingCharge: $basePackingCharge)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.estimatedVolumeCuft, estimatedVolumeCuft) ||
                other.estimatedVolumeCuft == estimatedVolumeCuft) &&
            (identical(other.estimatedWeightKg, estimatedWeightKg) ||
                other.estimatedWeightKg == estimatedWeightKg) &&
            (identical(other.requiresDismantling, requiresDismantling) ||
                other.requiresDismantling == requiresDismantling) &&
            (identical(other.fragile, fragile) || other.fragile == fragile) &&
            (identical(other.basePackingCharge, basePackingCharge) ||
                other.basePackingCharge == basePackingCharge));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemName,
    estimatedVolumeCuft,
    estimatedWeightKg,
    requiresDismantling,
    fragile,
    basePackingCharge,
  );

  /// Create a copy of InventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryItemModelImplCopyWith<_$InventoryItemModelImpl> get copyWith =>
      __$$InventoryItemModelImplCopyWithImpl<_$InventoryItemModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryItemModelImplToJson(this);
  }
}

abstract class _InventoryItemModel implements InventoryItemModel {
  const factory _InventoryItemModel({
    required final String id,
    required final String itemName,
    @JsonKey(fromJson: _numToDouble) final double estimatedVolumeCuft,
    @JsonKey(fromJson: _numToNullableDouble) final double? estimatedWeightKg,
    final bool requiresDismantling,
    final bool fragile,
    @JsonKey(fromJson: _numToDouble) final double basePackingCharge,
  }) = _$InventoryItemModelImpl;

  factory _InventoryItemModel.fromJson(Map<String, dynamic> json) =
      _$InventoryItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get itemName;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get estimatedVolumeCuft;
  @override
  @JsonKey(fromJson: _numToNullableDouble)
  double? get estimatedWeightKg;
  @override
  bool get requiresDismantling;
  @override
  bool get fragile;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get basePackingCharge;

  /// Create a copy of InventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InventoryItemModelImplCopyWith<_$InventoryItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InventoryCategoryModel _$InventoryCategoryModelFromJson(
  Map<String, dynamic> json,
) {
  return _InventoryCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$InventoryCategoryModel {
  String get id => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  int get displayOrder => throw _privateConstructorUsedError;
  List<InventoryItemModel> get items => throw _privateConstructorUsedError;

  /// Serializes this InventoryCategoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InventoryCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InventoryCategoryModelCopyWith<InventoryCategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCategoryModelCopyWith<$Res> {
  factory $InventoryCategoryModelCopyWith(
    InventoryCategoryModel value,
    $Res Function(InventoryCategoryModel) then,
  ) = _$InventoryCategoryModelCopyWithImpl<$Res, InventoryCategoryModel>;
  @useResult
  $Res call({
    String id,
    String categoryName,
    int displayOrder,
    List<InventoryItemModel> items,
  });
}

/// @nodoc
class _$InventoryCategoryModelCopyWithImpl<
  $Res,
  $Val extends InventoryCategoryModel
>
    implements $InventoryCategoryModelCopyWith<$Res> {
  _$InventoryCategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InventoryCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryName = null,
    Object? displayOrder = null,
    Object? items = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<InventoryItemModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InventoryCategoryModelImplCopyWith<$Res>
    implements $InventoryCategoryModelCopyWith<$Res> {
  factory _$$InventoryCategoryModelImplCopyWith(
    _$InventoryCategoryModelImpl value,
    $Res Function(_$InventoryCategoryModelImpl) then,
  ) = __$$InventoryCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String categoryName,
    int displayOrder,
    List<InventoryItemModel> items,
  });
}

/// @nodoc
class __$$InventoryCategoryModelImplCopyWithImpl<$Res>
    extends
        _$InventoryCategoryModelCopyWithImpl<$Res, _$InventoryCategoryModelImpl>
    implements _$$InventoryCategoryModelImplCopyWith<$Res> {
  __$$InventoryCategoryModelImplCopyWithImpl(
    _$InventoryCategoryModelImpl _value,
    $Res Function(_$InventoryCategoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InventoryCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryName = null,
    Object? displayOrder = null,
    Object? items = null,
  }) {
    return _then(
      _$InventoryCategoryModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<InventoryItemModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCategoryModelImpl implements _InventoryCategoryModel {
  const _$InventoryCategoryModelImpl({
    required this.id,
    required this.categoryName,
    this.displayOrder = 0,
    final List<InventoryItemModel> items = const <InventoryItemModel>[],
  }) : _items = items;

  factory _$InventoryCategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryCategoryModelImplFromJson(json);

  @override
  final String id;
  @override
  final String categoryName;
  @override
  @JsonKey()
  final int displayOrder;
  final List<InventoryItemModel> _items;
  @override
  @JsonKey()
  List<InventoryItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'InventoryCategoryModel(id: $id, categoryName: $categoryName, displayOrder: $displayOrder, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    categoryName,
    displayOrder,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of InventoryCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCategoryModelImplCopyWith<_$InventoryCategoryModelImpl>
  get copyWith =>
      __$$InventoryCategoryModelImplCopyWithImpl<_$InventoryCategoryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCategoryModelImplToJson(this);
  }
}

abstract class _InventoryCategoryModel implements InventoryCategoryModel {
  const factory _InventoryCategoryModel({
    required final String id,
    required final String categoryName,
    final int displayOrder,
    final List<InventoryItemModel> items,
  }) = _$InventoryCategoryModelImpl;

  factory _InventoryCategoryModel.fromJson(Map<String, dynamic> json) =
      _$InventoryCategoryModelImpl.fromJson;

  @override
  String get id;
  @override
  String get categoryName;
  @override
  int get displayOrder;
  @override
  List<InventoryItemModel> get items;

  /// Create a copy of InventoryCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InventoryCategoryModelImplCopyWith<_$InventoryCategoryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VehicleTypeModel _$VehicleTypeModelFromJson(Map<String, dynamic> json) {
  return _VehicleTypeModel.fromJson(json);
}

/// @nodoc
mixin _$VehicleTypeModel {
  String get id => throw _privateConstructorUsedError;
  String get serviceCategoryId => throw _privateConstructorUsedError;
  String get typeCode => throw _privateConstructorUsedError;
  String get typeName => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get capacityKg => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToNullableDouble)
  double? get volumeCuft => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get baseFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get perKmRate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numToDouble)
  double get perMinuteRate => throw _privateConstructorUsedError;
  String? get iconUrl => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this VehicleTypeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VehicleTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VehicleTypeModelCopyWith<VehicleTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VehicleTypeModelCopyWith<$Res> {
  factory $VehicleTypeModelCopyWith(
    VehicleTypeModel value,
    $Res Function(VehicleTypeModel) then,
  ) = _$VehicleTypeModelCopyWithImpl<$Res, VehicleTypeModel>;
  @useResult
  $Res call({
    String id,
    String serviceCategoryId,
    String typeCode,
    String typeName,
    String? displayName,
    @JsonKey(fromJson: _numToDouble) double capacityKg,
    @JsonKey(fromJson: _numToNullableDouble) double? volumeCuft,
    @JsonKey(fromJson: _numToDouble) double baseFare,
    @JsonKey(fromJson: _numToDouble) double perKmRate,
    @JsonKey(fromJson: _numToDouble) double perMinuteRate,
    String? iconUrl,
    bool isActive,
  });
}

/// @nodoc
class _$VehicleTypeModelCopyWithImpl<$Res, $Val extends VehicleTypeModel>
    implements $VehicleTypeModelCopyWith<$Res> {
  _$VehicleTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VehicleTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceCategoryId = null,
    Object? typeCode = null,
    Object? typeName = null,
    Object? displayName = freezed,
    Object? capacityKg = null,
    Object? volumeCuft = freezed,
    Object? baseFare = null,
    Object? perKmRate = null,
    Object? perMinuteRate = null,
    Object? iconUrl = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceCategoryId: null == serviceCategoryId
                ? _value.serviceCategoryId
                : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            typeCode: null == typeCode
                ? _value.typeCode
                : typeCode // ignore: cast_nullable_to_non_nullable
                      as String,
            typeName: null == typeName
                ? _value.typeName
                : typeName // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: freezed == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String?,
            capacityKg: null == capacityKg
                ? _value.capacityKg
                : capacityKg // ignore: cast_nullable_to_non_nullable
                      as double,
            volumeCuft: freezed == volumeCuft
                ? _value.volumeCuft
                : volumeCuft // ignore: cast_nullable_to_non_nullable
                      as double?,
            baseFare: null == baseFare
                ? _value.baseFare
                : baseFare // ignore: cast_nullable_to_non_nullable
                      as double,
            perKmRate: null == perKmRate
                ? _value.perKmRate
                : perKmRate // ignore: cast_nullable_to_non_nullable
                      as double,
            perMinuteRate: null == perMinuteRate
                ? _value.perMinuteRate
                : perMinuteRate // ignore: cast_nullable_to_non_nullable
                      as double,
            iconUrl: freezed == iconUrl
                ? _value.iconUrl
                : iconUrl // ignore: cast_nullable_to_non_nullable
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
abstract class _$$VehicleTypeModelImplCopyWith<$Res>
    implements $VehicleTypeModelCopyWith<$Res> {
  factory _$$VehicleTypeModelImplCopyWith(
    _$VehicleTypeModelImpl value,
    $Res Function(_$VehicleTypeModelImpl) then,
  ) = __$$VehicleTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String serviceCategoryId,
    String typeCode,
    String typeName,
    String? displayName,
    @JsonKey(fromJson: _numToDouble) double capacityKg,
    @JsonKey(fromJson: _numToNullableDouble) double? volumeCuft,
    @JsonKey(fromJson: _numToDouble) double baseFare,
    @JsonKey(fromJson: _numToDouble) double perKmRate,
    @JsonKey(fromJson: _numToDouble) double perMinuteRate,
    String? iconUrl,
    bool isActive,
  });
}

/// @nodoc
class __$$VehicleTypeModelImplCopyWithImpl<$Res>
    extends _$VehicleTypeModelCopyWithImpl<$Res, _$VehicleTypeModelImpl>
    implements _$$VehicleTypeModelImplCopyWith<$Res> {
  __$$VehicleTypeModelImplCopyWithImpl(
    _$VehicleTypeModelImpl _value,
    $Res Function(_$VehicleTypeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VehicleTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceCategoryId = null,
    Object? typeCode = null,
    Object? typeName = null,
    Object? displayName = freezed,
    Object? capacityKg = null,
    Object? volumeCuft = freezed,
    Object? baseFare = null,
    Object? perKmRate = null,
    Object? perMinuteRate = null,
    Object? iconUrl = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$VehicleTypeModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceCategoryId: null == serviceCategoryId
            ? _value.serviceCategoryId
            : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        typeCode: null == typeCode
            ? _value.typeCode
            : typeCode // ignore: cast_nullable_to_non_nullable
                  as String,
        typeName: null == typeName
            ? _value.typeName
            : typeName // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: freezed == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacityKg: null == capacityKg
            ? _value.capacityKg
            : capacityKg // ignore: cast_nullable_to_non_nullable
                  as double,
        volumeCuft: freezed == volumeCuft
            ? _value.volumeCuft
            : volumeCuft // ignore: cast_nullable_to_non_nullable
                  as double?,
        baseFare: null == baseFare
            ? _value.baseFare
            : baseFare // ignore: cast_nullable_to_non_nullable
                  as double,
        perKmRate: null == perKmRate
            ? _value.perKmRate
            : perKmRate // ignore: cast_nullable_to_non_nullable
                  as double,
        perMinuteRate: null == perMinuteRate
            ? _value.perMinuteRate
            : perMinuteRate // ignore: cast_nullable_to_non_nullable
                  as double,
        iconUrl: freezed == iconUrl
            ? _value.iconUrl
            : iconUrl // ignore: cast_nullable_to_non_nullable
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
class _$VehicleTypeModelImpl implements _VehicleTypeModel {
  const _$VehicleTypeModelImpl({
    required this.id,
    required this.serviceCategoryId,
    required this.typeCode,
    required this.typeName,
    this.displayName,
    @JsonKey(fromJson: _numToDouble) this.capacityKg = 0,
    @JsonKey(fromJson: _numToNullableDouble) this.volumeCuft,
    @JsonKey(fromJson: _numToDouble) this.baseFare = 0,
    @JsonKey(fromJson: _numToDouble) this.perKmRate = 0,
    @JsonKey(fromJson: _numToDouble) this.perMinuteRate = 0,
    this.iconUrl,
    this.isActive = true,
  });

  factory _$VehicleTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$VehicleTypeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String serviceCategoryId;
  @override
  final String typeCode;
  @override
  final String typeName;
  @override
  final String? displayName;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double capacityKg;
  @override
  @JsonKey(fromJson: _numToNullableDouble)
  final double? volumeCuft;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double baseFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double perKmRate;
  @override
  @JsonKey(fromJson: _numToDouble)
  final double perMinuteRate;
  @override
  final String? iconUrl;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'VehicleTypeModel(id: $id, serviceCategoryId: $serviceCategoryId, typeCode: $typeCode, typeName: $typeName, displayName: $displayName, capacityKg: $capacityKg, volumeCuft: $volumeCuft, baseFare: $baseFare, perKmRate: $perKmRate, perMinuteRate: $perMinuteRate, iconUrl: $iconUrl, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VehicleTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.serviceCategoryId, serviceCategoryId) ||
                other.serviceCategoryId == serviceCategoryId) &&
            (identical(other.typeCode, typeCode) ||
                other.typeCode == typeCode) &&
            (identical(other.typeName, typeName) ||
                other.typeName == typeName) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.capacityKg, capacityKg) ||
                other.capacityKg == capacityKg) &&
            (identical(other.volumeCuft, volumeCuft) ||
                other.volumeCuft == volumeCuft) &&
            (identical(other.baseFare, baseFare) ||
                other.baseFare == baseFare) &&
            (identical(other.perKmRate, perKmRate) ||
                other.perKmRate == perKmRate) &&
            (identical(other.perMinuteRate, perMinuteRate) ||
                other.perMinuteRate == perMinuteRate) &&
            (identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    serviceCategoryId,
    typeCode,
    typeName,
    displayName,
    capacityKg,
    volumeCuft,
    baseFare,
    perKmRate,
    perMinuteRate,
    iconUrl,
    isActive,
  );

  /// Create a copy of VehicleTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VehicleTypeModelImplCopyWith<_$VehicleTypeModelImpl> get copyWith =>
      __$$VehicleTypeModelImplCopyWithImpl<_$VehicleTypeModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VehicleTypeModelImplToJson(this);
  }
}

abstract class _VehicleTypeModel implements VehicleTypeModel {
  const factory _VehicleTypeModel({
    required final String id,
    required final String serviceCategoryId,
    required final String typeCode,
    required final String typeName,
    final String? displayName,
    @JsonKey(fromJson: _numToDouble) final double capacityKg,
    @JsonKey(fromJson: _numToNullableDouble) final double? volumeCuft,
    @JsonKey(fromJson: _numToDouble) final double baseFare,
    @JsonKey(fromJson: _numToDouble) final double perKmRate,
    @JsonKey(fromJson: _numToDouble) final double perMinuteRate,
    final String? iconUrl,
    final bool isActive,
  }) = _$VehicleTypeModelImpl;

  factory _VehicleTypeModel.fromJson(Map<String, dynamic> json) =
      _$VehicleTypeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get serviceCategoryId;
  @override
  String get typeCode;
  @override
  String get typeName;
  @override
  String? get displayName;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get capacityKg;
  @override
  @JsonKey(fromJson: _numToNullableDouble)
  double? get volumeCuft;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get baseFare;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get perKmRate;
  @override
  @JsonKey(fromJson: _numToDouble)
  double get perMinuteRate;
  @override
  String? get iconUrl;
  @override
  bool get isActive;

  /// Create a copy of VehicleTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VehicleTypeModelImplCopyWith<_$VehicleTypeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
