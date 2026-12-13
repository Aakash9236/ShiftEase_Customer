// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TrackingPartnerRef _$TrackingPartnerRefFromJson(Map<String, dynamic> json) {
  return _TrackingPartnerRef.fromJson(json);
}

/// @nodoc
mixin _$TrackingPartnerRef {
  String get partnerId => throw _privateConstructorUsedError;
  String get businessName => throw _privateConstructorUsedError;

  /// Serializes this TrackingPartnerRef to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackingPartnerRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackingPartnerRefCopyWith<TrackingPartnerRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackingPartnerRefCopyWith<$Res> {
  factory $TrackingPartnerRefCopyWith(
    TrackingPartnerRef value,
    $Res Function(TrackingPartnerRef) then,
  ) = _$TrackingPartnerRefCopyWithImpl<$Res, TrackingPartnerRef>;
  @useResult
  $Res call({String partnerId, String businessName});
}

/// @nodoc
class _$TrackingPartnerRefCopyWithImpl<$Res, $Val extends TrackingPartnerRef>
    implements $TrackingPartnerRefCopyWith<$Res> {
  _$TrackingPartnerRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackingPartnerRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? partnerId = null, Object? businessName = null}) {
    return _then(
      _value.copyWith(
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            businessName: null == businessName
                ? _value.businessName
                : businessName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrackingPartnerRefImplCopyWith<$Res>
    implements $TrackingPartnerRefCopyWith<$Res> {
  factory _$$TrackingPartnerRefImplCopyWith(
    _$TrackingPartnerRefImpl value,
    $Res Function(_$TrackingPartnerRefImpl) then,
  ) = __$$TrackingPartnerRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String partnerId, String businessName});
}

/// @nodoc
class __$$TrackingPartnerRefImplCopyWithImpl<$Res>
    extends _$TrackingPartnerRefCopyWithImpl<$Res, _$TrackingPartnerRefImpl>
    implements _$$TrackingPartnerRefImplCopyWith<$Res> {
  __$$TrackingPartnerRefImplCopyWithImpl(
    _$TrackingPartnerRefImpl _value,
    $Res Function(_$TrackingPartnerRefImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackingPartnerRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? partnerId = null, Object? businessName = null}) {
    return _then(
      _$TrackingPartnerRefImpl(
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        businessName: null == businessName
            ? _value.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackingPartnerRefImpl implements _TrackingPartnerRef {
  const _$TrackingPartnerRefImpl({
    required this.partnerId,
    required this.businessName,
  });

  factory _$TrackingPartnerRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackingPartnerRefImplFromJson(json);

  @override
  final String partnerId;
  @override
  final String businessName;

  @override
  String toString() {
    return 'TrackingPartnerRef(partnerId: $partnerId, businessName: $businessName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackingPartnerRefImpl &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, partnerId, businessName);

  /// Create a copy of TrackingPartnerRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackingPartnerRefImplCopyWith<_$TrackingPartnerRefImpl> get copyWith =>
      __$$TrackingPartnerRefImplCopyWithImpl<_$TrackingPartnerRefImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackingPartnerRefImplToJson(this);
  }
}

abstract class _TrackingPartnerRef implements TrackingPartnerRef {
  const factory _TrackingPartnerRef({
    required final String partnerId,
    required final String businessName,
  }) = _$TrackingPartnerRefImpl;

  factory _TrackingPartnerRef.fromJson(Map<String, dynamic> json) =
      _$TrackingPartnerRefImpl.fromJson;

  @override
  String get partnerId;
  @override
  String get businessName;

  /// Create a copy of TrackingPartnerRef
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackingPartnerRefImplCopyWith<_$TrackingPartnerRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrackingWorkerRef _$TrackingWorkerRefFromJson(Map<String, dynamic> json) {
  return _TrackingWorkerRef.fromJson(json);
}

/// @nodoc
mixin _$TrackingWorkerRef {
  String get workerId => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;

  /// Serializes this TrackingWorkerRef to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackingWorkerRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackingWorkerRefCopyWith<TrackingWorkerRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackingWorkerRefCopyWith<$Res> {
  factory $TrackingWorkerRefCopyWith(
    TrackingWorkerRef value,
    $Res Function(TrackingWorkerRef) then,
  ) = _$TrackingWorkerRefCopyWithImpl<$Res, TrackingWorkerRef>;
  @useResult
  $Res call({String workerId, String firstName});
}

/// @nodoc
class _$TrackingWorkerRefCopyWithImpl<$Res, $Val extends TrackingWorkerRef>
    implements $TrackingWorkerRefCopyWith<$Res> {
  _$TrackingWorkerRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackingWorkerRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? workerId = null, Object? firstName = null}) {
    return _then(
      _value.copyWith(
            workerId: null == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrackingWorkerRefImplCopyWith<$Res>
    implements $TrackingWorkerRefCopyWith<$Res> {
  factory _$$TrackingWorkerRefImplCopyWith(
    _$TrackingWorkerRefImpl value,
    $Res Function(_$TrackingWorkerRefImpl) then,
  ) = __$$TrackingWorkerRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String workerId, String firstName});
}

/// @nodoc
class __$$TrackingWorkerRefImplCopyWithImpl<$Res>
    extends _$TrackingWorkerRefCopyWithImpl<$Res, _$TrackingWorkerRefImpl>
    implements _$$TrackingWorkerRefImplCopyWith<$Res> {
  __$$TrackingWorkerRefImplCopyWithImpl(
    _$TrackingWorkerRefImpl _value,
    $Res Function(_$TrackingWorkerRefImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackingWorkerRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? workerId = null, Object? firstName = null}) {
    return _then(
      _$TrackingWorkerRefImpl(
        workerId: null == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackingWorkerRefImpl implements _TrackingWorkerRef {
  const _$TrackingWorkerRefImpl({
    required this.workerId,
    required this.firstName,
  });

  factory _$TrackingWorkerRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackingWorkerRefImplFromJson(json);

  @override
  final String workerId;
  @override
  final String firstName;

  @override
  String toString() {
    return 'TrackingWorkerRef(workerId: $workerId, firstName: $firstName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackingWorkerRefImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workerId, firstName);

  /// Create a copy of TrackingWorkerRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackingWorkerRefImplCopyWith<_$TrackingWorkerRefImpl> get copyWith =>
      __$$TrackingWorkerRefImplCopyWithImpl<_$TrackingWorkerRefImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackingWorkerRefImplToJson(this);
  }
}

abstract class _TrackingWorkerRef implements TrackingWorkerRef {
  const factory _TrackingWorkerRef({
    required final String workerId,
    required final String firstName,
  }) = _$TrackingWorkerRefImpl;

  factory _TrackingWorkerRef.fromJson(Map<String, dynamic> json) =
      _$TrackingWorkerRefImpl.fromJson;

  @override
  String get workerId;
  @override
  String get firstName;

  /// Create a copy of TrackingWorkerRef
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackingWorkerRefImplCopyWith<_$TrackingWorkerRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrackingPoint _$TrackingPointFromJson(Map<String, dynamic> json) {
  return _TrackingPoint.fromJson(json);
}

/// @nodoc
mixin _$TrackingPoint {
  @JsonKey(fromJson: _toDouble)
  double get latitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get longitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get heading => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get speedKph => throw _privateConstructorUsedError;
  String get recordedAt => throw _privateConstructorUsedError;

  /// Serializes this TrackingPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackingPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackingPointCopyWith<TrackingPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackingPointCopyWith<$Res> {
  factory $TrackingPointCopyWith(
    TrackingPoint value,
    $Res Function(TrackingPoint) then,
  ) = _$TrackingPointCopyWithImpl<$Res, TrackingPoint>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
    @JsonKey(fromJson: _toNullableDouble) double? heading,
    @JsonKey(fromJson: _toNullableDouble) double? speedKph,
    String recordedAt,
  });
}

/// @nodoc
class _$TrackingPointCopyWithImpl<$Res, $Val extends TrackingPoint>
    implements $TrackingPointCopyWith<$Res> {
  _$TrackingPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackingPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? heading = freezed,
    Object? speedKph = freezed,
    Object? recordedAt = null,
  }) {
    return _then(
      _value.copyWith(
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
            heading: freezed == heading
                ? _value.heading
                : heading // ignore: cast_nullable_to_non_nullable
                      as double?,
            speedKph: freezed == speedKph
                ? _value.speedKph
                : speedKph // ignore: cast_nullable_to_non_nullable
                      as double?,
            recordedAt: null == recordedAt
                ? _value.recordedAt
                : recordedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrackingPointImplCopyWith<$Res>
    implements $TrackingPointCopyWith<$Res> {
  factory _$$TrackingPointImplCopyWith(
    _$TrackingPointImpl value,
    $Res Function(_$TrackingPointImpl) then,
  ) = __$$TrackingPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
    @JsonKey(fromJson: _toNullableDouble) double? heading,
    @JsonKey(fromJson: _toNullableDouble) double? speedKph,
    String recordedAt,
  });
}

/// @nodoc
class __$$TrackingPointImplCopyWithImpl<$Res>
    extends _$TrackingPointCopyWithImpl<$Res, _$TrackingPointImpl>
    implements _$$TrackingPointImplCopyWith<$Res> {
  __$$TrackingPointImplCopyWithImpl(
    _$TrackingPointImpl _value,
    $Res Function(_$TrackingPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackingPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? heading = freezed,
    Object? speedKph = freezed,
    Object? recordedAt = null,
  }) {
    return _then(
      _$TrackingPointImpl(
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        heading: freezed == heading
            ? _value.heading
            : heading // ignore: cast_nullable_to_non_nullable
                  as double?,
        speedKph: freezed == speedKph
            ? _value.speedKph
            : speedKph // ignore: cast_nullable_to_non_nullable
                  as double?,
        recordedAt: null == recordedAt
            ? _value.recordedAt
            : recordedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackingPointImpl implements _TrackingPoint {
  const _$TrackingPointImpl({
    @JsonKey(fromJson: _toDouble) required this.latitude,
    @JsonKey(fromJson: _toDouble) required this.longitude,
    @JsonKey(fromJson: _toNullableDouble) this.heading,
    @JsonKey(fromJson: _toNullableDouble) this.speedKph,
    required this.recordedAt,
  });

  factory _$TrackingPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackingPointImplFromJson(json);

  @override
  @JsonKey(fromJson: _toDouble)
  final double latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  final double longitude;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? heading;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? speedKph;
  @override
  final String recordedAt;

  @override
  String toString() {
    return 'TrackingPoint(latitude: $latitude, longitude: $longitude, heading: $heading, speedKph: $speedKph, recordedAt: $recordedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackingPointImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.speedKph, speedKph) ||
                other.speedKph == speedKph) &&
            (identical(other.recordedAt, recordedAt) ||
                other.recordedAt == recordedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    latitude,
    longitude,
    heading,
    speedKph,
    recordedAt,
  );

  /// Create a copy of TrackingPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackingPointImplCopyWith<_$TrackingPointImpl> get copyWith =>
      __$$TrackingPointImplCopyWithImpl<_$TrackingPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackingPointImplToJson(this);
  }
}

abstract class _TrackingPoint implements TrackingPoint {
  const factory _TrackingPoint({
    @JsonKey(fromJson: _toDouble) required final double latitude,
    @JsonKey(fromJson: _toDouble) required final double longitude,
    @JsonKey(fromJson: _toNullableDouble) final double? heading,
    @JsonKey(fromJson: _toNullableDouble) final double? speedKph,
    required final String recordedAt,
  }) = _$TrackingPointImpl;

  factory _TrackingPoint.fromJson(Map<String, dynamic> json) =
      _$TrackingPointImpl.fromJson;

  @override
  @JsonKey(fromJson: _toDouble)
  double get latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  double get longitude;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get heading;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get speedKph;
  @override
  String get recordedAt;

  /// Create a copy of TrackingPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackingPointImplCopyWith<_$TrackingPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LiveTrackingModel _$LiveTrackingModelFromJson(Map<String, dynamic> json) {
  return _LiveTrackingModel.fromJson(json);
}

/// @nodoc
mixin _$LiveTrackingModel {
  String get bookingId => throw _privateConstructorUsedError;
  String get bookingStatus => throw _privateConstructorUsedError;
  TrackingPartnerRef? get assignedPartner => throw _privateConstructorUsedError;
  TrackingWorkerRef? get assignedWorker => throw _privateConstructorUsedError;
  TrackingPoint? get liveLocation => throw _privateConstructorUsedError;
  List<TrackingPoint> get breadcrumbs => throw _privateConstructorUsedError;

  /// Serializes this LiveTrackingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LiveTrackingModelCopyWith<LiveTrackingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LiveTrackingModelCopyWith<$Res> {
  factory $LiveTrackingModelCopyWith(
    LiveTrackingModel value,
    $Res Function(LiveTrackingModel) then,
  ) = _$LiveTrackingModelCopyWithImpl<$Res, LiveTrackingModel>;
  @useResult
  $Res call({
    String bookingId,
    String bookingStatus,
    TrackingPartnerRef? assignedPartner,
    TrackingWorkerRef? assignedWorker,
    TrackingPoint? liveLocation,
    List<TrackingPoint> breadcrumbs,
  });

  $TrackingPartnerRefCopyWith<$Res>? get assignedPartner;
  $TrackingWorkerRefCopyWith<$Res>? get assignedWorker;
  $TrackingPointCopyWith<$Res>? get liveLocation;
}

/// @nodoc
class _$LiveTrackingModelCopyWithImpl<$Res, $Val extends LiveTrackingModel>
    implements $LiveTrackingModelCopyWith<$Res> {
  _$LiveTrackingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bookingId = null,
    Object? bookingStatus = null,
    Object? assignedPartner = freezed,
    Object? assignedWorker = freezed,
    Object? liveLocation = freezed,
    Object? breadcrumbs = null,
  }) {
    return _then(
      _value.copyWith(
            bookingId: null == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingStatus: null == bookingStatus
                ? _value.bookingStatus
                : bookingStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            assignedPartner: freezed == assignedPartner
                ? _value.assignedPartner
                : assignedPartner // ignore: cast_nullable_to_non_nullable
                      as TrackingPartnerRef?,
            assignedWorker: freezed == assignedWorker
                ? _value.assignedWorker
                : assignedWorker // ignore: cast_nullable_to_non_nullable
                      as TrackingWorkerRef?,
            liveLocation: freezed == liveLocation
                ? _value.liveLocation
                : liveLocation // ignore: cast_nullable_to_non_nullable
                      as TrackingPoint?,
            breadcrumbs: null == breadcrumbs
                ? _value.breadcrumbs
                : breadcrumbs // ignore: cast_nullable_to_non_nullable
                      as List<TrackingPoint>,
          )
          as $Val,
    );
  }

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrackingPartnerRefCopyWith<$Res>? get assignedPartner {
    if (_value.assignedPartner == null) {
      return null;
    }

    return $TrackingPartnerRefCopyWith<$Res>(_value.assignedPartner!, (value) {
      return _then(_value.copyWith(assignedPartner: value) as $Val);
    });
  }

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrackingWorkerRefCopyWith<$Res>? get assignedWorker {
    if (_value.assignedWorker == null) {
      return null;
    }

    return $TrackingWorkerRefCopyWith<$Res>(_value.assignedWorker!, (value) {
      return _then(_value.copyWith(assignedWorker: value) as $Val);
    });
  }

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrackingPointCopyWith<$Res>? get liveLocation {
    if (_value.liveLocation == null) {
      return null;
    }

    return $TrackingPointCopyWith<$Res>(_value.liveLocation!, (value) {
      return _then(_value.copyWith(liveLocation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LiveTrackingModelImplCopyWith<$Res>
    implements $LiveTrackingModelCopyWith<$Res> {
  factory _$$LiveTrackingModelImplCopyWith(
    _$LiveTrackingModelImpl value,
    $Res Function(_$LiveTrackingModelImpl) then,
  ) = __$$LiveTrackingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String bookingId,
    String bookingStatus,
    TrackingPartnerRef? assignedPartner,
    TrackingWorkerRef? assignedWorker,
    TrackingPoint? liveLocation,
    List<TrackingPoint> breadcrumbs,
  });

  @override
  $TrackingPartnerRefCopyWith<$Res>? get assignedPartner;
  @override
  $TrackingWorkerRefCopyWith<$Res>? get assignedWorker;
  @override
  $TrackingPointCopyWith<$Res>? get liveLocation;
}

/// @nodoc
class __$$LiveTrackingModelImplCopyWithImpl<$Res>
    extends _$LiveTrackingModelCopyWithImpl<$Res, _$LiveTrackingModelImpl>
    implements _$$LiveTrackingModelImplCopyWith<$Res> {
  __$$LiveTrackingModelImplCopyWithImpl(
    _$LiveTrackingModelImpl _value,
    $Res Function(_$LiveTrackingModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bookingId = null,
    Object? bookingStatus = null,
    Object? assignedPartner = freezed,
    Object? assignedWorker = freezed,
    Object? liveLocation = freezed,
    Object? breadcrumbs = null,
  }) {
    return _then(
      _$LiveTrackingModelImpl(
        bookingId: null == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingStatus: null == bookingStatus
            ? _value.bookingStatus
            : bookingStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        assignedPartner: freezed == assignedPartner
            ? _value.assignedPartner
            : assignedPartner // ignore: cast_nullable_to_non_nullable
                  as TrackingPartnerRef?,
        assignedWorker: freezed == assignedWorker
            ? _value.assignedWorker
            : assignedWorker // ignore: cast_nullable_to_non_nullable
                  as TrackingWorkerRef?,
        liveLocation: freezed == liveLocation
            ? _value.liveLocation
            : liveLocation // ignore: cast_nullable_to_non_nullable
                  as TrackingPoint?,
        breadcrumbs: null == breadcrumbs
            ? _value._breadcrumbs
            : breadcrumbs // ignore: cast_nullable_to_non_nullable
                  as List<TrackingPoint>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LiveTrackingModelImpl implements _LiveTrackingModel {
  const _$LiveTrackingModelImpl({
    required this.bookingId,
    required this.bookingStatus,
    this.assignedPartner,
    this.assignedWorker,
    this.liveLocation,
    final List<TrackingPoint> breadcrumbs = const <TrackingPoint>[],
  }) : _breadcrumbs = breadcrumbs;

  factory _$LiveTrackingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LiveTrackingModelImplFromJson(json);

  @override
  final String bookingId;
  @override
  final String bookingStatus;
  @override
  final TrackingPartnerRef? assignedPartner;
  @override
  final TrackingWorkerRef? assignedWorker;
  @override
  final TrackingPoint? liveLocation;
  final List<TrackingPoint> _breadcrumbs;
  @override
  @JsonKey()
  List<TrackingPoint> get breadcrumbs {
    if (_breadcrumbs is EqualUnmodifiableListView) return _breadcrumbs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_breadcrumbs);
  }

  @override
  String toString() {
    return 'LiveTrackingModel(bookingId: $bookingId, bookingStatus: $bookingStatus, assignedPartner: $assignedPartner, assignedWorker: $assignedWorker, liveLocation: $liveLocation, breadcrumbs: $breadcrumbs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LiveTrackingModelImpl &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.bookingStatus, bookingStatus) ||
                other.bookingStatus == bookingStatus) &&
            (identical(other.assignedPartner, assignedPartner) ||
                other.assignedPartner == assignedPartner) &&
            (identical(other.assignedWorker, assignedWorker) ||
                other.assignedWorker == assignedWorker) &&
            (identical(other.liveLocation, liveLocation) ||
                other.liveLocation == liveLocation) &&
            const DeepCollectionEquality().equals(
              other._breadcrumbs,
              _breadcrumbs,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    bookingId,
    bookingStatus,
    assignedPartner,
    assignedWorker,
    liveLocation,
    const DeepCollectionEquality().hash(_breadcrumbs),
  );

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LiveTrackingModelImplCopyWith<_$LiveTrackingModelImpl> get copyWith =>
      __$$LiveTrackingModelImplCopyWithImpl<_$LiveTrackingModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LiveTrackingModelImplToJson(this);
  }
}

abstract class _LiveTrackingModel implements LiveTrackingModel {
  const factory _LiveTrackingModel({
    required final String bookingId,
    required final String bookingStatus,
    final TrackingPartnerRef? assignedPartner,
    final TrackingWorkerRef? assignedWorker,
    final TrackingPoint? liveLocation,
    final List<TrackingPoint> breadcrumbs,
  }) = _$LiveTrackingModelImpl;

  factory _LiveTrackingModel.fromJson(Map<String, dynamic> json) =
      _$LiveTrackingModelImpl.fromJson;

  @override
  String get bookingId;
  @override
  String get bookingStatus;
  @override
  TrackingPartnerRef? get assignedPartner;
  @override
  TrackingWorkerRef? get assignedWorker;
  @override
  TrackingPoint? get liveLocation;
  @override
  List<TrackingPoint> get breadcrumbs;

  /// Create a copy of LiveTrackingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LiveTrackingModelImplCopyWith<_$LiveTrackingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NearbyPartnerModel _$NearbyPartnerModelFromJson(Map<String, dynamic> json) {
  return _NearbyPartnerModel.fromJson(json);
}

/// @nodoc
mixin _$NearbyPartnerModel {
  String get partnerId => throw _privateConstructorUsedError;
  String get businessName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get distanceKm => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get latitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get longitude => throw _privateConstructorUsedError;
  String get lastHeartbeatAt => throw _privateConstructorUsedError;

  /// Serializes this NearbyPartnerModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NearbyPartnerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NearbyPartnerModelCopyWith<NearbyPartnerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NearbyPartnerModelCopyWith<$Res> {
  factory $NearbyPartnerModelCopyWith(
    NearbyPartnerModel value,
    $Res Function(NearbyPartnerModel) then,
  ) = _$NearbyPartnerModelCopyWithImpl<$Res, NearbyPartnerModel>;
  @useResult
  $Res call({
    String partnerId,
    String businessName,
    @JsonKey(fromJson: _toDouble) double distanceKm,
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
    String lastHeartbeatAt,
  });
}

/// @nodoc
class _$NearbyPartnerModelCopyWithImpl<$Res, $Val extends NearbyPartnerModel>
    implements $NearbyPartnerModelCopyWith<$Res> {
  _$NearbyPartnerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NearbyPartnerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partnerId = null,
    Object? businessName = null,
    Object? distanceKm = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? lastHeartbeatAt = null,
  }) {
    return _then(
      _value.copyWith(
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            businessName: null == businessName
                ? _value.businessName
                : businessName // ignore: cast_nullable_to_non_nullable
                      as String,
            distanceKm: null == distanceKm
                ? _value.distanceKm
                : distanceKm // ignore: cast_nullable_to_non_nullable
                      as double,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
            lastHeartbeatAt: null == lastHeartbeatAt
                ? _value.lastHeartbeatAt
                : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NearbyPartnerModelImplCopyWith<$Res>
    implements $NearbyPartnerModelCopyWith<$Res> {
  factory _$$NearbyPartnerModelImplCopyWith(
    _$NearbyPartnerModelImpl value,
    $Res Function(_$NearbyPartnerModelImpl) then,
  ) = __$$NearbyPartnerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String partnerId,
    String businessName,
    @JsonKey(fromJson: _toDouble) double distanceKm,
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
    String lastHeartbeatAt,
  });
}

/// @nodoc
class __$$NearbyPartnerModelImplCopyWithImpl<$Res>
    extends _$NearbyPartnerModelCopyWithImpl<$Res, _$NearbyPartnerModelImpl>
    implements _$$NearbyPartnerModelImplCopyWith<$Res> {
  __$$NearbyPartnerModelImplCopyWithImpl(
    _$NearbyPartnerModelImpl _value,
    $Res Function(_$NearbyPartnerModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NearbyPartnerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partnerId = null,
    Object? businessName = null,
    Object? distanceKm = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? lastHeartbeatAt = null,
  }) {
    return _then(
      _$NearbyPartnerModelImpl(
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        businessName: null == businessName
            ? _value.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String,
        distanceKm: null == distanceKm
            ? _value.distanceKm
            : distanceKm // ignore: cast_nullable_to_non_nullable
                  as double,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        lastHeartbeatAt: null == lastHeartbeatAt
            ? _value.lastHeartbeatAt
            : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NearbyPartnerModelImpl implements _NearbyPartnerModel {
  const _$NearbyPartnerModelImpl({
    required this.partnerId,
    required this.businessName,
    @JsonKey(fromJson: _toDouble) required this.distanceKm,
    @JsonKey(fromJson: _toDouble) required this.latitude,
    @JsonKey(fromJson: _toDouble) required this.longitude,
    required this.lastHeartbeatAt,
  });

  factory _$NearbyPartnerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NearbyPartnerModelImplFromJson(json);

  @override
  final String partnerId;
  @override
  final String businessName;
  @override
  @JsonKey(fromJson: _toDouble)
  final double distanceKm;
  @override
  @JsonKey(fromJson: _toDouble)
  final double latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  final double longitude;
  @override
  final String lastHeartbeatAt;

  @override
  String toString() {
    return 'NearbyPartnerModel(partnerId: $partnerId, businessName: $businessName, distanceKm: $distanceKm, latitude: $latitude, longitude: $longitude, lastHeartbeatAt: $lastHeartbeatAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NearbyPartnerModelImpl &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.distanceKm, distanceKm) ||
                other.distanceKm == distanceKm) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.lastHeartbeatAt, lastHeartbeatAt) ||
                other.lastHeartbeatAt == lastHeartbeatAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    partnerId,
    businessName,
    distanceKm,
    latitude,
    longitude,
    lastHeartbeatAt,
  );

  /// Create a copy of NearbyPartnerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NearbyPartnerModelImplCopyWith<_$NearbyPartnerModelImpl> get copyWith =>
      __$$NearbyPartnerModelImplCopyWithImpl<_$NearbyPartnerModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NearbyPartnerModelImplToJson(this);
  }
}

abstract class _NearbyPartnerModel implements NearbyPartnerModel {
  const factory _NearbyPartnerModel({
    required final String partnerId,
    required final String businessName,
    @JsonKey(fromJson: _toDouble) required final double distanceKm,
    @JsonKey(fromJson: _toDouble) required final double latitude,
    @JsonKey(fromJson: _toDouble) required final double longitude,
    required final String lastHeartbeatAt,
  }) = _$NearbyPartnerModelImpl;

  factory _NearbyPartnerModel.fromJson(Map<String, dynamic> json) =
      _$NearbyPartnerModelImpl.fromJson;

  @override
  String get partnerId;
  @override
  String get businessName;
  @override
  @JsonKey(fromJson: _toDouble)
  double get distanceKm;
  @override
  @JsonKey(fromJson: _toDouble)
  double get latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  double get longitude;
  @override
  String get lastHeartbeatAt;

  /// Create a copy of NearbyPartnerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NearbyPartnerModelImplCopyWith<_$NearbyPartnerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PartnerAvailabilityState _$PartnerAvailabilityStateFromJson(
  Map<String, dynamic> json,
) {
  return _PartnerAvailabilityState.fromJson(json);
}

/// @nodoc
mixin _$PartnerAvailabilityState {
  String get partnerId => throw _privateConstructorUsedError;
  bool get isOnline => throw _privateConstructorUsedError;
  bool get isBusy => throw _privateConstructorUsedError;
  String? get currentBookingId => throw _privateConstructorUsedError;
  String get lastHeartbeatAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerAvailabilityState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerAvailabilityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerAvailabilityStateCopyWith<PartnerAvailabilityState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerAvailabilityStateCopyWith<$Res> {
  factory $PartnerAvailabilityStateCopyWith(
    PartnerAvailabilityState value,
    $Res Function(PartnerAvailabilityState) then,
  ) = _$PartnerAvailabilityStateCopyWithImpl<$Res, PartnerAvailabilityState>;
  @useResult
  $Res call({
    String partnerId,
    bool isOnline,
    bool isBusy,
    String? currentBookingId,
    String lastHeartbeatAt,
  });
}

/// @nodoc
class _$PartnerAvailabilityStateCopyWithImpl<
  $Res,
  $Val extends PartnerAvailabilityState
>
    implements $PartnerAvailabilityStateCopyWith<$Res> {
  _$PartnerAvailabilityStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerAvailabilityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partnerId = null,
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentBookingId = freezed,
    Object? lastHeartbeatAt = null,
  }) {
    return _then(
      _value.copyWith(
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            isOnline: null == isOnline
                ? _value.isOnline
                : isOnline // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBusy: null == isBusy
                ? _value.isBusy
                : isBusy // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentBookingId: freezed == currentBookingId
                ? _value.currentBookingId
                : currentBookingId // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastHeartbeatAt: null == lastHeartbeatAt
                ? _value.lastHeartbeatAt
                : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartnerAvailabilityStateImplCopyWith<$Res>
    implements $PartnerAvailabilityStateCopyWith<$Res> {
  factory _$$PartnerAvailabilityStateImplCopyWith(
    _$PartnerAvailabilityStateImpl value,
    $Res Function(_$PartnerAvailabilityStateImpl) then,
  ) = __$$PartnerAvailabilityStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String partnerId,
    bool isOnline,
    bool isBusy,
    String? currentBookingId,
    String lastHeartbeatAt,
  });
}

/// @nodoc
class __$$PartnerAvailabilityStateImplCopyWithImpl<$Res>
    extends
        _$PartnerAvailabilityStateCopyWithImpl<
          $Res,
          _$PartnerAvailabilityStateImpl
        >
    implements _$$PartnerAvailabilityStateImplCopyWith<$Res> {
  __$$PartnerAvailabilityStateImplCopyWithImpl(
    _$PartnerAvailabilityStateImpl _value,
    $Res Function(_$PartnerAvailabilityStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerAvailabilityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partnerId = null,
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentBookingId = freezed,
    Object? lastHeartbeatAt = null,
  }) {
    return _then(
      _$PartnerAvailabilityStateImpl(
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        isOnline: null == isOnline
            ? _value.isOnline
            : isOnline // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBusy: null == isBusy
            ? _value.isBusy
            : isBusy // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentBookingId: freezed == currentBookingId
            ? _value.currentBookingId
            : currentBookingId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastHeartbeatAt: null == lastHeartbeatAt
            ? _value.lastHeartbeatAt
            : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerAvailabilityStateImpl implements _PartnerAvailabilityState {
  const _$PartnerAvailabilityStateImpl({
    required this.partnerId,
    this.isOnline = false,
    this.isBusy = false,
    this.currentBookingId,
    required this.lastHeartbeatAt,
  });

  factory _$PartnerAvailabilityStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerAvailabilityStateImplFromJson(json);

  @override
  final String partnerId;
  @override
  @JsonKey()
  final bool isOnline;
  @override
  @JsonKey()
  final bool isBusy;
  @override
  final String? currentBookingId;
  @override
  final String lastHeartbeatAt;

  @override
  String toString() {
    return 'PartnerAvailabilityState(partnerId: $partnerId, isOnline: $isOnline, isBusy: $isBusy, currentBookingId: $currentBookingId, lastHeartbeatAt: $lastHeartbeatAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerAvailabilityStateImpl &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.isBusy, isBusy) || other.isBusy == isBusy) &&
            (identical(other.currentBookingId, currentBookingId) ||
                other.currentBookingId == currentBookingId) &&
            (identical(other.lastHeartbeatAt, lastHeartbeatAt) ||
                other.lastHeartbeatAt == lastHeartbeatAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    partnerId,
    isOnline,
    isBusy,
    currentBookingId,
    lastHeartbeatAt,
  );

  /// Create a copy of PartnerAvailabilityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerAvailabilityStateImplCopyWith<_$PartnerAvailabilityStateImpl>
  get copyWith =>
      __$$PartnerAvailabilityStateImplCopyWithImpl<
        _$PartnerAvailabilityStateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerAvailabilityStateImplToJson(this);
  }
}

abstract class _PartnerAvailabilityState implements PartnerAvailabilityState {
  const factory _PartnerAvailabilityState({
    required final String partnerId,
    final bool isOnline,
    final bool isBusy,
    final String? currentBookingId,
    required final String lastHeartbeatAt,
  }) = _$PartnerAvailabilityStateImpl;

  factory _PartnerAvailabilityState.fromJson(Map<String, dynamic> json) =
      _$PartnerAvailabilityStateImpl.fromJson;

  @override
  String get partnerId;
  @override
  bool get isOnline;
  @override
  bool get isBusy;
  @override
  String? get currentBookingId;
  @override
  String get lastHeartbeatAt;

  /// Create a copy of PartnerAvailabilityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerAvailabilityStateImplCopyWith<_$PartnerAvailabilityStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
