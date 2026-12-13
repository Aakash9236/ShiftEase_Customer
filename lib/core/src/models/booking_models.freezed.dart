// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FareBreakdownModel _$FareBreakdownModelFromJson(Map<String, dynamic> json) {
  return _FareBreakdownModel.fromJson(json);
}

/// @nodoc
mixin _$FareBreakdownModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get baseFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get distanceFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get itemsFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get inventoryVolumeFare => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get laborCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get floorCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get packingCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get waitingCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get surgeCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get discountAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get taxesAndFees => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get totalFare => throw _privateConstructorUsedError;

  /// Serializes this FareBreakdownModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FareBreakdownModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FareBreakdownModelCopyWith<FareBreakdownModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FareBreakdownModelCopyWith<$Res> {
  factory $FareBreakdownModelCopyWith(
    FareBreakdownModel value,
    $Res Function(FareBreakdownModel) then,
  ) = _$FareBreakdownModelCopyWithImpl<$Res, FareBreakdownModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _toDouble) double baseFare,
    @JsonKey(fromJson: _toDouble) double distanceFare,
    @JsonKey(fromJson: _toDouble) double itemsFare,
    @JsonKey(fromJson: _toDouble) double inventoryVolumeFare,
    @JsonKey(fromJson: _toDouble) double laborCharge,
    @JsonKey(fromJson: _toDouble) double floorCharge,
    @JsonKey(fromJson: _toDouble) double packingCharge,
    @JsonKey(fromJson: _toDouble) double waitingCharge,
    @JsonKey(fromJson: _toDouble) double surgeCharge,
    @JsonKey(fromJson: _toDouble) double discountAmount,
    @JsonKey(fromJson: _toDouble) double taxesAndFees,
    @JsonKey(fromJson: _toDouble) double totalFare,
  });
}

/// @nodoc
class _$FareBreakdownModelCopyWithImpl<$Res, $Val extends FareBreakdownModel>
    implements $FareBreakdownModelCopyWith<$Res> {
  _$FareBreakdownModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FareBreakdownModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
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
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FareBreakdownModelImplCopyWith<$Res>
    implements $FareBreakdownModelCopyWith<$Res> {
  factory _$$FareBreakdownModelImplCopyWith(
    _$FareBreakdownModelImpl value,
    $Res Function(_$FareBreakdownModelImpl) then,
  ) = __$$FareBreakdownModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _toDouble) double baseFare,
    @JsonKey(fromJson: _toDouble) double distanceFare,
    @JsonKey(fromJson: _toDouble) double itemsFare,
    @JsonKey(fromJson: _toDouble) double inventoryVolumeFare,
    @JsonKey(fromJson: _toDouble) double laborCharge,
    @JsonKey(fromJson: _toDouble) double floorCharge,
    @JsonKey(fromJson: _toDouble) double packingCharge,
    @JsonKey(fromJson: _toDouble) double waitingCharge,
    @JsonKey(fromJson: _toDouble) double surgeCharge,
    @JsonKey(fromJson: _toDouble) double discountAmount,
    @JsonKey(fromJson: _toDouble) double taxesAndFees,
    @JsonKey(fromJson: _toDouble) double totalFare,
  });
}

/// @nodoc
class __$$FareBreakdownModelImplCopyWithImpl<$Res>
    extends _$FareBreakdownModelCopyWithImpl<$Res, _$FareBreakdownModelImpl>
    implements _$$FareBreakdownModelImplCopyWith<$Res> {
  __$$FareBreakdownModelImplCopyWithImpl(
    _$FareBreakdownModelImpl _value,
    $Res Function(_$FareBreakdownModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FareBreakdownModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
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
  }) {
    return _then(
      _$FareBreakdownModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FareBreakdownModelImpl implements _FareBreakdownModel {
  const _$FareBreakdownModelImpl({
    required this.id,
    @JsonKey(fromJson: _toDouble) this.baseFare = 0,
    @JsonKey(fromJson: _toDouble) this.distanceFare = 0,
    @JsonKey(fromJson: _toDouble) this.itemsFare = 0,
    @JsonKey(fromJson: _toDouble) this.inventoryVolumeFare = 0,
    @JsonKey(fromJson: _toDouble) this.laborCharge = 0,
    @JsonKey(fromJson: _toDouble) this.floorCharge = 0,
    @JsonKey(fromJson: _toDouble) this.packingCharge = 0,
    @JsonKey(fromJson: _toDouble) this.waitingCharge = 0,
    @JsonKey(fromJson: _toDouble) this.surgeCharge = 0,
    @JsonKey(fromJson: _toDouble) this.discountAmount = 0,
    @JsonKey(fromJson: _toDouble) this.taxesAndFees = 0,
    @JsonKey(fromJson: _toDouble) this.totalFare = 0,
  });

  factory _$FareBreakdownModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FareBreakdownModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _toDouble)
  final double baseFare;
  @override
  @JsonKey(fromJson: _toDouble)
  final double distanceFare;
  @override
  @JsonKey(fromJson: _toDouble)
  final double itemsFare;
  @override
  @JsonKey(fromJson: _toDouble)
  final double inventoryVolumeFare;
  @override
  @JsonKey(fromJson: _toDouble)
  final double laborCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double floorCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double packingCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double waitingCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double surgeCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double discountAmount;
  @override
  @JsonKey(fromJson: _toDouble)
  final double taxesAndFees;
  @override
  @JsonKey(fromJson: _toDouble)
  final double totalFare;

  @override
  String toString() {
    return 'FareBreakdownModel(id: $id, baseFare: $baseFare, distanceFare: $distanceFare, itemsFare: $itemsFare, inventoryVolumeFare: $inventoryVolumeFare, laborCharge: $laborCharge, floorCharge: $floorCharge, packingCharge: $packingCharge, waitingCharge: $waitingCharge, surgeCharge: $surgeCharge, discountAmount: $discountAmount, taxesAndFees: $taxesAndFees, totalFare: $totalFare)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FareBreakdownModelImpl &&
            (identical(other.id, id) || other.id == id) &&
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
                other.totalFare == totalFare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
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
  );

  /// Create a copy of FareBreakdownModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FareBreakdownModelImplCopyWith<_$FareBreakdownModelImpl> get copyWith =>
      __$$FareBreakdownModelImplCopyWithImpl<_$FareBreakdownModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FareBreakdownModelImplToJson(this);
  }
}

abstract class _FareBreakdownModel implements FareBreakdownModel {
  const factory _FareBreakdownModel({
    required final String id,
    @JsonKey(fromJson: _toDouble) final double baseFare,
    @JsonKey(fromJson: _toDouble) final double distanceFare,
    @JsonKey(fromJson: _toDouble) final double itemsFare,
    @JsonKey(fromJson: _toDouble) final double inventoryVolumeFare,
    @JsonKey(fromJson: _toDouble) final double laborCharge,
    @JsonKey(fromJson: _toDouble) final double floorCharge,
    @JsonKey(fromJson: _toDouble) final double packingCharge,
    @JsonKey(fromJson: _toDouble) final double waitingCharge,
    @JsonKey(fromJson: _toDouble) final double surgeCharge,
    @JsonKey(fromJson: _toDouble) final double discountAmount,
    @JsonKey(fromJson: _toDouble) final double taxesAndFees,
    @JsonKey(fromJson: _toDouble) final double totalFare,
  }) = _$FareBreakdownModelImpl;

  factory _FareBreakdownModel.fromJson(Map<String, dynamic> json) =
      _$FareBreakdownModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _toDouble)
  double get baseFare;
  @override
  @JsonKey(fromJson: _toDouble)
  double get distanceFare;
  @override
  @JsonKey(fromJson: _toDouble)
  double get itemsFare;
  @override
  @JsonKey(fromJson: _toDouble)
  double get inventoryVolumeFare;
  @override
  @JsonKey(fromJson: _toDouble)
  double get laborCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get floorCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get packingCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get waitingCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get surgeCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get discountAmount;
  @override
  @JsonKey(fromJson: _toDouble)
  double get taxesAndFees;
  @override
  @JsonKey(fromJson: _toDouble)
  double get totalFare;

  /// Create a copy of FareBreakdownModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FareBreakdownModelImplCopyWith<_$FareBreakdownModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BookingItemModel _$BookingItemModelFromJson(Map<String, dynamic> json) {
  return _BookingItemModel.fromJson(json);
}

/// @nodoc
mixin _$BookingItemModel {
  String get id => throw _privateConstructorUsedError;
  String get serviceId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get unitPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get totalPrice => throw _privateConstructorUsedError;

  /// Serializes this BookingItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingItemModelCopyWith<BookingItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingItemModelCopyWith<$Res> {
  factory $BookingItemModelCopyWith(
    BookingItemModel value,
    $Res Function(BookingItemModel) then,
  ) = _$BookingItemModelCopyWithImpl<$Res, BookingItemModel>;
  @useResult
  $Res call({
    String id,
    String serviceId,
    int quantity,
    @JsonKey(fromJson: _toDouble) double unitPrice,
    @JsonKey(fromJson: _toDouble) double totalPrice,
  });
}

/// @nodoc
class _$BookingItemModelCopyWithImpl<$Res, $Val extends BookingItemModel>
    implements $BookingItemModelCopyWith<$Res> {
  _$BookingItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceId = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? totalPrice = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceId: null == serviceId
                ? _value.serviceId
                : serviceId // ignore: cast_nullable_to_non_nullable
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
abstract class _$$BookingItemModelImplCopyWith<$Res>
    implements $BookingItemModelCopyWith<$Res> {
  factory _$$BookingItemModelImplCopyWith(
    _$BookingItemModelImpl value,
    $Res Function(_$BookingItemModelImpl) then,
  ) = __$$BookingItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String serviceId,
    int quantity,
    @JsonKey(fromJson: _toDouble) double unitPrice,
    @JsonKey(fromJson: _toDouble) double totalPrice,
  });
}

/// @nodoc
class __$$BookingItemModelImplCopyWithImpl<$Res>
    extends _$BookingItemModelCopyWithImpl<$Res, _$BookingItemModelImpl>
    implements _$$BookingItemModelImplCopyWith<$Res> {
  __$$BookingItemModelImplCopyWithImpl(
    _$BookingItemModelImpl _value,
    $Res Function(_$BookingItemModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceId = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? totalPrice = null,
  }) {
    return _then(
      _$BookingItemModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceId: null == serviceId
            ? _value.serviceId
            : serviceId // ignore: cast_nullable_to_non_nullable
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
class _$BookingItemModelImpl implements _BookingItemModel {
  const _$BookingItemModelImpl({
    required this.id,
    required this.serviceId,
    required this.quantity,
    @JsonKey(fromJson: _toDouble) this.unitPrice = 0,
    @JsonKey(fromJson: _toDouble) this.totalPrice = 0,
  });

  factory _$BookingItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String serviceId;
  @override
  final int quantity;
  @override
  @JsonKey(fromJson: _toDouble)
  final double unitPrice;
  @override
  @JsonKey(fromJson: _toDouble)
  final double totalPrice;

  @override
  String toString() {
    return 'BookingItemModel(id: $id, serviceId: $serviceId, quantity: $quantity, unitPrice: $unitPrice, totalPrice: $totalPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, serviceId, quantity, unitPrice, totalPrice);

  /// Create a copy of BookingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingItemModelImplCopyWith<_$BookingItemModelImpl> get copyWith =>
      __$$BookingItemModelImplCopyWithImpl<_$BookingItemModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingItemModelImplToJson(this);
  }
}

abstract class _BookingItemModel implements BookingItemModel {
  const factory _BookingItemModel({
    required final String id,
    required final String serviceId,
    required final int quantity,
    @JsonKey(fromJson: _toDouble) final double unitPrice,
    @JsonKey(fromJson: _toDouble) final double totalPrice,
  }) = _$BookingItemModelImpl;

  factory _BookingItemModel.fromJson(Map<String, dynamic> json) =
      _$BookingItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get serviceId;
  @override
  int get quantity;
  @override
  @JsonKey(fromJson: _toDouble)
  double get unitPrice;
  @override
  @JsonKey(fromJson: _toDouble)
  double get totalPrice;

  /// Create a copy of BookingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingItemModelImplCopyWith<_$BookingItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BookingInventoryItemModel _$BookingInventoryItemModelFromJson(
  Map<String, dynamic> json,
) {
  return _BookingInventoryItemModel.fromJson(json);
}

/// @nodoc
mixin _$BookingInventoryItemModel {
  String get id => throw _privateConstructorUsedError;
  String get inventoryItemId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  bool get needsPacking => throw _privateConstructorUsedError;
  bool get needsDismantling => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get itemVolumeCuft => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get packingCharge => throw _privateConstructorUsedError;

  /// Serializes this BookingInventoryItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingInventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingInventoryItemModelCopyWith<BookingInventoryItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingInventoryItemModelCopyWith<$Res> {
  factory $BookingInventoryItemModelCopyWith(
    BookingInventoryItemModel value,
    $Res Function(BookingInventoryItemModel) then,
  ) = _$BookingInventoryItemModelCopyWithImpl<$Res, BookingInventoryItemModel>;
  @useResult
  $Res call({
    String id,
    String inventoryItemId,
    int quantity,
    bool needsPacking,
    bool needsDismantling,
    @JsonKey(fromJson: _toDouble) double itemVolumeCuft,
    @JsonKey(fromJson: _toDouble) double packingCharge,
  });
}

/// @nodoc
class _$BookingInventoryItemModelCopyWithImpl<
  $Res,
  $Val extends BookingInventoryItemModel
>
    implements $BookingInventoryItemModelCopyWith<$Res> {
  _$BookingInventoryItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingInventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? inventoryItemId = null,
    Object? quantity = null,
    Object? needsPacking = null,
    Object? needsDismantling = null,
    Object? itemVolumeCuft = null,
    Object? packingCharge = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            inventoryItemId: null == inventoryItemId
                ? _value.inventoryItemId
                : inventoryItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            needsPacking: null == needsPacking
                ? _value.needsPacking
                : needsPacking // ignore: cast_nullable_to_non_nullable
                      as bool,
            needsDismantling: null == needsDismantling
                ? _value.needsDismantling
                : needsDismantling // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$BookingInventoryItemModelImplCopyWith<$Res>
    implements $BookingInventoryItemModelCopyWith<$Res> {
  factory _$$BookingInventoryItemModelImplCopyWith(
    _$BookingInventoryItemModelImpl value,
    $Res Function(_$BookingInventoryItemModelImpl) then,
  ) = __$$BookingInventoryItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String inventoryItemId,
    int quantity,
    bool needsPacking,
    bool needsDismantling,
    @JsonKey(fromJson: _toDouble) double itemVolumeCuft,
    @JsonKey(fromJson: _toDouble) double packingCharge,
  });
}

/// @nodoc
class __$$BookingInventoryItemModelImplCopyWithImpl<$Res>
    extends
        _$BookingInventoryItemModelCopyWithImpl<
          $Res,
          _$BookingInventoryItemModelImpl
        >
    implements _$$BookingInventoryItemModelImplCopyWith<$Res> {
  __$$BookingInventoryItemModelImplCopyWithImpl(
    _$BookingInventoryItemModelImpl _value,
    $Res Function(_$BookingInventoryItemModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingInventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? inventoryItemId = null,
    Object? quantity = null,
    Object? needsPacking = null,
    Object? needsDismantling = null,
    Object? itemVolumeCuft = null,
    Object? packingCharge = null,
  }) {
    return _then(
      _$BookingInventoryItemModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        inventoryItemId: null == inventoryItemId
            ? _value.inventoryItemId
            : inventoryItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        needsPacking: null == needsPacking
            ? _value.needsPacking
            : needsPacking // ignore: cast_nullable_to_non_nullable
                  as bool,
        needsDismantling: null == needsDismantling
            ? _value.needsDismantling
            : needsDismantling // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$BookingInventoryItemModelImpl implements _BookingInventoryItemModel {
  const _$BookingInventoryItemModelImpl({
    required this.id,
    required this.inventoryItemId,
    required this.quantity,
    this.needsPacking = true,
    this.needsDismantling = false,
    @JsonKey(fromJson: _toDouble) this.itemVolumeCuft = 0,
    @JsonKey(fromJson: _toDouble) this.packingCharge = 0,
  });

  factory _$BookingInventoryItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingInventoryItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String inventoryItemId;
  @override
  final int quantity;
  @override
  @JsonKey()
  final bool needsPacking;
  @override
  @JsonKey()
  final bool needsDismantling;
  @override
  @JsonKey(fromJson: _toDouble)
  final double itemVolumeCuft;
  @override
  @JsonKey(fromJson: _toDouble)
  final double packingCharge;

  @override
  String toString() {
    return 'BookingInventoryItemModel(id: $id, inventoryItemId: $inventoryItemId, quantity: $quantity, needsPacking: $needsPacking, needsDismantling: $needsDismantling, itemVolumeCuft: $itemVolumeCuft, packingCharge: $packingCharge)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingInventoryItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.inventoryItemId, inventoryItemId) ||
                other.inventoryItemId == inventoryItemId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.needsPacking, needsPacking) ||
                other.needsPacking == needsPacking) &&
            (identical(other.needsDismantling, needsDismantling) ||
                other.needsDismantling == needsDismantling) &&
            (identical(other.itemVolumeCuft, itemVolumeCuft) ||
                other.itemVolumeCuft == itemVolumeCuft) &&
            (identical(other.packingCharge, packingCharge) ||
                other.packingCharge == packingCharge));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    inventoryItemId,
    quantity,
    needsPacking,
    needsDismantling,
    itemVolumeCuft,
    packingCharge,
  );

  /// Create a copy of BookingInventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingInventoryItemModelImplCopyWith<_$BookingInventoryItemModelImpl>
  get copyWith =>
      __$$BookingInventoryItemModelImplCopyWithImpl<
        _$BookingInventoryItemModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingInventoryItemModelImplToJson(this);
  }
}

abstract class _BookingInventoryItemModel implements BookingInventoryItemModel {
  const factory _BookingInventoryItemModel({
    required final String id,
    required final String inventoryItemId,
    required final int quantity,
    final bool needsPacking,
    final bool needsDismantling,
    @JsonKey(fromJson: _toDouble) final double itemVolumeCuft,
    @JsonKey(fromJson: _toDouble) final double packingCharge,
  }) = _$BookingInventoryItemModelImpl;

  factory _BookingInventoryItemModel.fromJson(Map<String, dynamic> json) =
      _$BookingInventoryItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get inventoryItemId;
  @override
  int get quantity;
  @override
  bool get needsPacking;
  @override
  bool get needsDismantling;
  @override
  @JsonKey(fromJson: _toDouble)
  double get itemVolumeCuft;
  @override
  @JsonKey(fromJson: _toDouble)
  double get packingCharge;

  /// Create a copy of BookingInventoryItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingInventoryItemModelImplCopyWith<_$BookingInventoryItemModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

BookingLaborModel _$BookingLaborModelFromJson(Map<String, dynamic> json) {
  return _BookingLaborModel.fromJson(json);
}

/// @nodoc
mixin _$BookingLaborModel {
  int get pickupFloor => throw _privateConstructorUsedError;
  bool get pickupHasElevator => throw _privateConstructorUsedError;
  int get dropFloor => throw _privateConstructorUsedError;
  bool get dropHasElevator => throw _privateConstructorUsedError;
  int get helpersCountRequested => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get laborCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get floorCharge => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get packingCharge => throw _privateConstructorUsedError;

  /// Serializes this BookingLaborModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingLaborModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingLaborModelCopyWith<BookingLaborModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingLaborModelCopyWith<$Res> {
  factory $BookingLaborModelCopyWith(
    BookingLaborModel value,
    $Res Function(BookingLaborModel) then,
  ) = _$BookingLaborModelCopyWithImpl<$Res, BookingLaborModel>;
  @useResult
  $Res call({
    int pickupFloor,
    bool pickupHasElevator,
    int dropFloor,
    bool dropHasElevator,
    int helpersCountRequested,
    @JsonKey(fromJson: _toDouble) double laborCharge,
    @JsonKey(fromJson: _toDouble) double floorCharge,
    @JsonKey(fromJson: _toDouble) double packingCharge,
  });
}

/// @nodoc
class _$BookingLaborModelCopyWithImpl<$Res, $Val extends BookingLaborModel>
    implements $BookingLaborModelCopyWith<$Res> {
  _$BookingLaborModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingLaborModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pickupFloor = null,
    Object? pickupHasElevator = null,
    Object? dropFloor = null,
    Object? dropHasElevator = null,
    Object? helpersCountRequested = null,
    Object? laborCharge = null,
    Object? floorCharge = null,
    Object? packingCharge = null,
  }) {
    return _then(
      _value.copyWith(
            pickupFloor: null == pickupFloor
                ? _value.pickupFloor
                : pickupFloor // ignore: cast_nullable_to_non_nullable
                      as int,
            pickupHasElevator: null == pickupHasElevator
                ? _value.pickupHasElevator
                : pickupHasElevator // ignore: cast_nullable_to_non_nullable
                      as bool,
            dropFloor: null == dropFloor
                ? _value.dropFloor
                : dropFloor // ignore: cast_nullable_to_non_nullable
                      as int,
            dropHasElevator: null == dropHasElevator
                ? _value.dropHasElevator
                : dropHasElevator // ignore: cast_nullable_to_non_nullable
                      as bool,
            helpersCountRequested: null == helpersCountRequested
                ? _value.helpersCountRequested
                : helpersCountRequested // ignore: cast_nullable_to_non_nullable
                      as int,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BookingLaborModelImplCopyWith<$Res>
    implements $BookingLaborModelCopyWith<$Res> {
  factory _$$BookingLaborModelImplCopyWith(
    _$BookingLaborModelImpl value,
    $Res Function(_$BookingLaborModelImpl) then,
  ) = __$$BookingLaborModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int pickupFloor,
    bool pickupHasElevator,
    int dropFloor,
    bool dropHasElevator,
    int helpersCountRequested,
    @JsonKey(fromJson: _toDouble) double laborCharge,
    @JsonKey(fromJson: _toDouble) double floorCharge,
    @JsonKey(fromJson: _toDouble) double packingCharge,
  });
}

/// @nodoc
class __$$BookingLaborModelImplCopyWithImpl<$Res>
    extends _$BookingLaborModelCopyWithImpl<$Res, _$BookingLaborModelImpl>
    implements _$$BookingLaborModelImplCopyWith<$Res> {
  __$$BookingLaborModelImplCopyWithImpl(
    _$BookingLaborModelImpl _value,
    $Res Function(_$BookingLaborModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingLaborModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pickupFloor = null,
    Object? pickupHasElevator = null,
    Object? dropFloor = null,
    Object? dropHasElevator = null,
    Object? helpersCountRequested = null,
    Object? laborCharge = null,
    Object? floorCharge = null,
    Object? packingCharge = null,
  }) {
    return _then(
      _$BookingLaborModelImpl(
        pickupFloor: null == pickupFloor
            ? _value.pickupFloor
            : pickupFloor // ignore: cast_nullable_to_non_nullable
                  as int,
        pickupHasElevator: null == pickupHasElevator
            ? _value.pickupHasElevator
            : pickupHasElevator // ignore: cast_nullable_to_non_nullable
                  as bool,
        dropFloor: null == dropFloor
            ? _value.dropFloor
            : dropFloor // ignore: cast_nullable_to_non_nullable
                  as int,
        dropHasElevator: null == dropHasElevator
            ? _value.dropHasElevator
            : dropHasElevator // ignore: cast_nullable_to_non_nullable
                  as bool,
        helpersCountRequested: null == helpersCountRequested
            ? _value.helpersCountRequested
            : helpersCountRequested // ignore: cast_nullable_to_non_nullable
                  as int,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BookingLaborModelImpl implements _BookingLaborModel {
  const _$BookingLaborModelImpl({
    this.pickupFloor = 0,
    this.pickupHasElevator = false,
    this.dropFloor = 0,
    this.dropHasElevator = false,
    this.helpersCountRequested = 0,
    @JsonKey(fromJson: _toDouble) this.laborCharge = 0,
    @JsonKey(fromJson: _toDouble) this.floorCharge = 0,
    @JsonKey(fromJson: _toDouble) this.packingCharge = 0,
  });

  factory _$BookingLaborModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingLaborModelImplFromJson(json);

  @override
  @JsonKey()
  final int pickupFloor;
  @override
  @JsonKey()
  final bool pickupHasElevator;
  @override
  @JsonKey()
  final int dropFloor;
  @override
  @JsonKey()
  final bool dropHasElevator;
  @override
  @JsonKey()
  final int helpersCountRequested;
  @override
  @JsonKey(fromJson: _toDouble)
  final double laborCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double floorCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  final double packingCharge;

  @override
  String toString() {
    return 'BookingLaborModel(pickupFloor: $pickupFloor, pickupHasElevator: $pickupHasElevator, dropFloor: $dropFloor, dropHasElevator: $dropHasElevator, helpersCountRequested: $helpersCountRequested, laborCharge: $laborCharge, floorCharge: $floorCharge, packingCharge: $packingCharge)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingLaborModelImpl &&
            (identical(other.pickupFloor, pickupFloor) ||
                other.pickupFloor == pickupFloor) &&
            (identical(other.pickupHasElevator, pickupHasElevator) ||
                other.pickupHasElevator == pickupHasElevator) &&
            (identical(other.dropFloor, dropFloor) ||
                other.dropFloor == dropFloor) &&
            (identical(other.dropHasElevator, dropHasElevator) ||
                other.dropHasElevator == dropHasElevator) &&
            (identical(other.helpersCountRequested, helpersCountRequested) ||
                other.helpersCountRequested == helpersCountRequested) &&
            (identical(other.laborCharge, laborCharge) ||
                other.laborCharge == laborCharge) &&
            (identical(other.floorCharge, floorCharge) ||
                other.floorCharge == floorCharge) &&
            (identical(other.packingCharge, packingCharge) ||
                other.packingCharge == packingCharge));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    pickupFloor,
    pickupHasElevator,
    dropFloor,
    dropHasElevator,
    helpersCountRequested,
    laborCharge,
    floorCharge,
    packingCharge,
  );

  /// Create a copy of BookingLaborModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingLaborModelImplCopyWith<_$BookingLaborModelImpl> get copyWith =>
      __$$BookingLaborModelImplCopyWithImpl<_$BookingLaborModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingLaborModelImplToJson(this);
  }
}

abstract class _BookingLaborModel implements BookingLaborModel {
  const factory _BookingLaborModel({
    final int pickupFloor,
    final bool pickupHasElevator,
    final int dropFloor,
    final bool dropHasElevator,
    final int helpersCountRequested,
    @JsonKey(fromJson: _toDouble) final double laborCharge,
    @JsonKey(fromJson: _toDouble) final double floorCharge,
    @JsonKey(fromJson: _toDouble) final double packingCharge,
  }) = _$BookingLaborModelImpl;

  factory _BookingLaborModel.fromJson(Map<String, dynamic> json) =
      _$BookingLaborModelImpl.fromJson;

  @override
  int get pickupFloor;
  @override
  bool get pickupHasElevator;
  @override
  int get dropFloor;
  @override
  bool get dropHasElevator;
  @override
  int get helpersCountRequested;
  @override
  @JsonKey(fromJson: _toDouble)
  double get laborCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get floorCharge;
  @override
  @JsonKey(fromJson: _toDouble)
  double get packingCharge;

  /// Create a copy of BookingLaborModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingLaborModelImplCopyWith<_$BookingLaborModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BookingAssignmentModel _$BookingAssignmentModelFromJson(
  Map<String, dynamic> json,
) {
  return _BookingAssignmentModel.fromJson(json);
}

/// @nodoc
mixin _$BookingAssignmentModel {
  String get id => throw _privateConstructorUsedError;
  String? get partnerId => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String get roleAssigned => throw _privateConstructorUsedError;
  String get assignmentStatus => throw _privateConstructorUsedError;
  String get assignedAt => throw _privateConstructorUsedError;
  String? get respondedAt => throw _privateConstructorUsedError;

  /// Serializes this BookingAssignmentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingAssignmentModelCopyWith<BookingAssignmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingAssignmentModelCopyWith<$Res> {
  factory $BookingAssignmentModelCopyWith(
    BookingAssignmentModel value,
    $Res Function(BookingAssignmentModel) then,
  ) = _$BookingAssignmentModelCopyWithImpl<$Res, BookingAssignmentModel>;
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String? workerId,
    String roleAssigned,
    String assignmentStatus,
    String assignedAt,
    String? respondedAt,
  });
}

/// @nodoc
class _$BookingAssignmentModelCopyWithImpl<
  $Res,
  $Val extends BookingAssignmentModel
>
    implements $BookingAssignmentModelCopyWith<$Res> {
  _$BookingAssignmentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? workerId = freezed,
    Object? roleAssigned = null,
    Object? assignmentStatus = null,
    Object? assignedAt = null,
    Object? respondedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: freezed == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerId: freezed == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            roleAssigned: null == roleAssigned
                ? _value.roleAssigned
                : roleAssigned // ignore: cast_nullable_to_non_nullable
                      as String,
            assignmentStatus: null == assignmentStatus
                ? _value.assignmentStatus
                : assignmentStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            assignedAt: null == assignedAt
                ? _value.assignedAt
                : assignedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            respondedAt: freezed == respondedAt
                ? _value.respondedAt
                : respondedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BookingAssignmentModelImplCopyWith<$Res>
    implements $BookingAssignmentModelCopyWith<$Res> {
  factory _$$BookingAssignmentModelImplCopyWith(
    _$BookingAssignmentModelImpl value,
    $Res Function(_$BookingAssignmentModelImpl) then,
  ) = __$$BookingAssignmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String? workerId,
    String roleAssigned,
    String assignmentStatus,
    String assignedAt,
    String? respondedAt,
  });
}

/// @nodoc
class __$$BookingAssignmentModelImplCopyWithImpl<$Res>
    extends
        _$BookingAssignmentModelCopyWithImpl<$Res, _$BookingAssignmentModelImpl>
    implements _$$BookingAssignmentModelImplCopyWith<$Res> {
  __$$BookingAssignmentModelImplCopyWithImpl(
    _$BookingAssignmentModelImpl _value,
    $Res Function(_$BookingAssignmentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? workerId = freezed,
    Object? roleAssigned = null,
    Object? assignmentStatus = null,
    Object? assignedAt = null,
    Object? respondedAt = freezed,
  }) {
    return _then(
      _$BookingAssignmentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: freezed == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerId: freezed == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        roleAssigned: null == roleAssigned
            ? _value.roleAssigned
            : roleAssigned // ignore: cast_nullable_to_non_nullable
                  as String,
        assignmentStatus: null == assignmentStatus
            ? _value.assignmentStatus
            : assignmentStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        assignedAt: null == assignedAt
            ? _value.assignedAt
            : assignedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        respondedAt: freezed == respondedAt
            ? _value.respondedAt
            : respondedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BookingAssignmentModelImpl implements _BookingAssignmentModel {
  const _$BookingAssignmentModelImpl({
    required this.id,
    this.partnerId,
    this.workerId,
    required this.roleAssigned,
    required this.assignmentStatus,
    required this.assignedAt,
    this.respondedAt,
  });

  factory _$BookingAssignmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingAssignmentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? partnerId;
  @override
  final String? workerId;
  @override
  final String roleAssigned;
  @override
  final String assignmentStatus;
  @override
  final String assignedAt;
  @override
  final String? respondedAt;

  @override
  String toString() {
    return 'BookingAssignmentModel(id: $id, partnerId: $partnerId, workerId: $workerId, roleAssigned: $roleAssigned, assignmentStatus: $assignmentStatus, assignedAt: $assignedAt, respondedAt: $respondedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingAssignmentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.roleAssigned, roleAssigned) ||
                other.roleAssigned == roleAssigned) &&
            (identical(other.assignmentStatus, assignmentStatus) ||
                other.assignmentStatus == assignmentStatus) &&
            (identical(other.assignedAt, assignedAt) ||
                other.assignedAt == assignedAt) &&
            (identical(other.respondedAt, respondedAt) ||
                other.respondedAt == respondedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    workerId,
    roleAssigned,
    assignmentStatus,
    assignedAt,
    respondedAt,
  );

  /// Create a copy of BookingAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingAssignmentModelImplCopyWith<_$BookingAssignmentModelImpl>
  get copyWith =>
      __$$BookingAssignmentModelImplCopyWithImpl<_$BookingAssignmentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingAssignmentModelImplToJson(this);
  }
}

abstract class _BookingAssignmentModel implements BookingAssignmentModel {
  const factory _BookingAssignmentModel({
    required final String id,
    final String? partnerId,
    final String? workerId,
    required final String roleAssigned,
    required final String assignmentStatus,
    required final String assignedAt,
    final String? respondedAt,
  }) = _$BookingAssignmentModelImpl;

  factory _BookingAssignmentModel.fromJson(Map<String, dynamic> json) =
      _$BookingAssignmentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get partnerId;
  @override
  String? get workerId;
  @override
  String get roleAssigned;
  @override
  String get assignmentStatus;
  @override
  String get assignedAt;
  @override
  String? get respondedAt;

  /// Create a copy of BookingAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingAssignmentModelImplCopyWith<_$BookingAssignmentModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

BookingStatusHistoryModel _$BookingStatusHistoryModelFromJson(
  Map<String, dynamic> json,
) {
  return _BookingStatusHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$BookingStatusHistoryModel {
  String get id => throw _privateConstructorUsedError;
  String? get fromStatus => throw _privateConstructorUsedError;
  String get toStatus => throw _privateConstructorUsedError;
  String? get changedBy => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  String get changedAt => throw _privateConstructorUsedError;

  /// Serializes this BookingStatusHistoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingStatusHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingStatusHistoryModelCopyWith<BookingStatusHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingStatusHistoryModelCopyWith<$Res> {
  factory $BookingStatusHistoryModelCopyWith(
    BookingStatusHistoryModel value,
    $Res Function(BookingStatusHistoryModel) then,
  ) = _$BookingStatusHistoryModelCopyWithImpl<$Res, BookingStatusHistoryModel>;
  @useResult
  $Res call({
    String id,
    String? fromStatus,
    String toStatus,
    String? changedBy,
    String? comment,
    String changedAt,
  });
}

/// @nodoc
class _$BookingStatusHistoryModelCopyWithImpl<
  $Res,
  $Val extends BookingStatusHistoryModel
>
    implements $BookingStatusHistoryModelCopyWith<$Res> {
  _$BookingStatusHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingStatusHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromStatus = freezed,
    Object? toStatus = null,
    Object? changedBy = freezed,
    Object? comment = freezed,
    Object? changedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            fromStatus: freezed == fromStatus
                ? _value.fromStatus
                : fromStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            toStatus: null == toStatus
                ? _value.toStatus
                : toStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            changedBy: freezed == changedBy
                ? _value.changedBy
                : changedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            changedAt: null == changedAt
                ? _value.changedAt
                : changedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BookingStatusHistoryModelImplCopyWith<$Res>
    implements $BookingStatusHistoryModelCopyWith<$Res> {
  factory _$$BookingStatusHistoryModelImplCopyWith(
    _$BookingStatusHistoryModelImpl value,
    $Res Function(_$BookingStatusHistoryModelImpl) then,
  ) = __$$BookingStatusHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? fromStatus,
    String toStatus,
    String? changedBy,
    String? comment,
    String changedAt,
  });
}

/// @nodoc
class __$$BookingStatusHistoryModelImplCopyWithImpl<$Res>
    extends
        _$BookingStatusHistoryModelCopyWithImpl<
          $Res,
          _$BookingStatusHistoryModelImpl
        >
    implements _$$BookingStatusHistoryModelImplCopyWith<$Res> {
  __$$BookingStatusHistoryModelImplCopyWithImpl(
    _$BookingStatusHistoryModelImpl _value,
    $Res Function(_$BookingStatusHistoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingStatusHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromStatus = freezed,
    Object? toStatus = null,
    Object? changedBy = freezed,
    Object? comment = freezed,
    Object? changedAt = null,
  }) {
    return _then(
      _$BookingStatusHistoryModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fromStatus: freezed == fromStatus
            ? _value.fromStatus
            : fromStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        toStatus: null == toStatus
            ? _value.toStatus
            : toStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        changedBy: freezed == changedBy
            ? _value.changedBy
            : changedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        changedAt: null == changedAt
            ? _value.changedAt
            : changedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BookingStatusHistoryModelImpl implements _BookingStatusHistoryModel {
  const _$BookingStatusHistoryModelImpl({
    required this.id,
    this.fromStatus,
    required this.toStatus,
    this.changedBy,
    this.comment,
    required this.changedAt,
  });

  factory _$BookingStatusHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingStatusHistoryModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? fromStatus;
  @override
  final String toStatus;
  @override
  final String? changedBy;
  @override
  final String? comment;
  @override
  final String changedAt;

  @override
  String toString() {
    return 'BookingStatusHistoryModel(id: $id, fromStatus: $fromStatus, toStatus: $toStatus, changedBy: $changedBy, comment: $comment, changedAt: $changedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingStatusHistoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromStatus, fromStatus) ||
                other.fromStatus == fromStatus) &&
            (identical(other.toStatus, toStatus) ||
                other.toStatus == toStatus) &&
            (identical(other.changedBy, changedBy) ||
                other.changedBy == changedBy) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.changedAt, changedAt) ||
                other.changedAt == changedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fromStatus,
    toStatus,
    changedBy,
    comment,
    changedAt,
  );

  /// Create a copy of BookingStatusHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingStatusHistoryModelImplCopyWith<_$BookingStatusHistoryModelImpl>
  get copyWith =>
      __$$BookingStatusHistoryModelImplCopyWithImpl<
        _$BookingStatusHistoryModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingStatusHistoryModelImplToJson(this);
  }
}

abstract class _BookingStatusHistoryModel implements BookingStatusHistoryModel {
  const factory _BookingStatusHistoryModel({
    required final String id,
    final String? fromStatus,
    required final String toStatus,
    final String? changedBy,
    final String? comment,
    required final String changedAt,
  }) = _$BookingStatusHistoryModelImpl;

  factory _BookingStatusHistoryModel.fromJson(Map<String, dynamic> json) =
      _$BookingStatusHistoryModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get fromStatus;
  @override
  String get toStatus;
  @override
  String? get changedBy;
  @override
  String? get comment;
  @override
  String get changedAt;

  /// Create a copy of BookingStatusHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingStatusHistoryModelImplCopyWith<_$BookingStatusHistoryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

BookingModel _$BookingModelFromJson(Map<String, dynamic> json) {
  return _BookingModel.fromJson(json);
}

/// @nodoc
mixin _$BookingModel {
  String get id => throw _privateConstructorUsedError;
  String get bookingNumber => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String get serviceCategoryId => throw _privateConstructorUsedError;
  String get cityId => throw _privateConstructorUsedError;
  String get bookingType => throw _privateConstructorUsedError;
  String get bookingStatus => throw _privateConstructorUsedError;
  String get scheduledAt => throw _privateConstructorUsedError;
  String get pickupAddressId => throw _privateConstructorUsedError;
  String? get dropAddressId => throw _privateConstructorUsedError;
  String? get vehicleTypeId => throw _privateConstructorUsedError;
  String? get couponId => throw _privateConstructorUsedError;
  String? get specialInstructions => throw _privateConstructorUsedError;
  int? get estimatedDurationMinutes => throw _privateConstructorUsedError;
  String? get cancellationReason => throw _privateConstructorUsedError;
  String? get cancelledAt => throw _privateConstructorUsedError;
  String? get completedAt => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;
  FareBreakdownModel? get fareBreakdown => throw _privateConstructorUsedError;
  List<BookingItemModel> get bookingItems => throw _privateConstructorUsedError;
  List<BookingInventoryItemModel> get inventoryItems =>
      throw _privateConstructorUsedError;
  BookingLaborModel? get laborDetails => throw _privateConstructorUsedError;
  List<BookingAssignmentModel> get assignments =>
      throw _privateConstructorUsedError;
  List<BookingStatusHistoryModel> get statusHistory =>
      throw _privateConstructorUsedError;

  /// Serializes this BookingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingModelCopyWith<BookingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingModelCopyWith<$Res> {
  factory $BookingModelCopyWith(
    BookingModel value,
    $Res Function(BookingModel) then,
  ) = _$BookingModelCopyWithImpl<$Res, BookingModel>;
  @useResult
  $Res call({
    String id,
    String bookingNumber,
    String customerId,
    String serviceCategoryId,
    String cityId,
    String bookingType,
    String bookingStatus,
    String scheduledAt,
    String pickupAddressId,
    String? dropAddressId,
    String? vehicleTypeId,
    String? couponId,
    String? specialInstructions,
    int? estimatedDurationMinutes,
    String? cancellationReason,
    String? cancelledAt,
    String? completedAt,
    String createdAt,
    String updatedAt,
    FareBreakdownModel? fareBreakdown,
    List<BookingItemModel> bookingItems,
    List<BookingInventoryItemModel> inventoryItems,
    BookingLaborModel? laborDetails,
    List<BookingAssignmentModel> assignments,
    List<BookingStatusHistoryModel> statusHistory,
  });

  $FareBreakdownModelCopyWith<$Res>? get fareBreakdown;
  $BookingLaborModelCopyWith<$Res>? get laborDetails;
}

/// @nodoc
class _$BookingModelCopyWithImpl<$Res, $Val extends BookingModel>
    implements $BookingModelCopyWith<$Res> {
  _$BookingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingNumber = null,
    Object? customerId = null,
    Object? serviceCategoryId = null,
    Object? cityId = null,
    Object? bookingType = null,
    Object? bookingStatus = null,
    Object? scheduledAt = null,
    Object? pickupAddressId = null,
    Object? dropAddressId = freezed,
    Object? vehicleTypeId = freezed,
    Object? couponId = freezed,
    Object? specialInstructions = freezed,
    Object? estimatedDurationMinutes = freezed,
    Object? cancellationReason = freezed,
    Object? cancelledAt = freezed,
    Object? completedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? fareBreakdown = freezed,
    Object? bookingItems = null,
    Object? inventoryItems = null,
    Object? laborDetails = freezed,
    Object? assignments = null,
    Object? statusHistory = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingNumber: null == bookingNumber
                ? _value.bookingNumber
                : bookingNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            customerId: null == customerId
                ? _value.customerId
                : customerId // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceCategoryId: null == serviceCategoryId
                ? _value.serviceCategoryId
                : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            cityId: null == cityId
                ? _value.cityId
                : cityId // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingType: null == bookingType
                ? _value.bookingType
                : bookingType // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingStatus: null == bookingStatus
                ? _value.bookingStatus
                : bookingStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledAt: null == scheduledAt
                ? _value.scheduledAt
                : scheduledAt // ignore: cast_nullable_to_non_nullable
                      as String,
            pickupAddressId: null == pickupAddressId
                ? _value.pickupAddressId
                : pickupAddressId // ignore: cast_nullable_to_non_nullable
                      as String,
            dropAddressId: freezed == dropAddressId
                ? _value.dropAddressId
                : dropAddressId // ignore: cast_nullable_to_non_nullable
                      as String?,
            vehicleTypeId: freezed == vehicleTypeId
                ? _value.vehicleTypeId
                : vehicleTypeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            couponId: freezed == couponId
                ? _value.couponId
                : couponId // ignore: cast_nullable_to_non_nullable
                      as String?,
            specialInstructions: freezed == specialInstructions
                ? _value.specialInstructions
                : specialInstructions // ignore: cast_nullable_to_non_nullable
                      as String?,
            estimatedDurationMinutes: freezed == estimatedDurationMinutes
                ? _value.estimatedDurationMinutes
                : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
                      as int?,
            cancellationReason: freezed == cancellationReason
                ? _value.cancellationReason
                : cancellationReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            fareBreakdown: freezed == fareBreakdown
                ? _value.fareBreakdown
                : fareBreakdown // ignore: cast_nullable_to_non_nullable
                      as FareBreakdownModel?,
            bookingItems: null == bookingItems
                ? _value.bookingItems
                : bookingItems // ignore: cast_nullable_to_non_nullable
                      as List<BookingItemModel>,
            inventoryItems: null == inventoryItems
                ? _value.inventoryItems
                : inventoryItems // ignore: cast_nullable_to_non_nullable
                      as List<BookingInventoryItemModel>,
            laborDetails: freezed == laborDetails
                ? _value.laborDetails
                : laborDetails // ignore: cast_nullable_to_non_nullable
                      as BookingLaborModel?,
            assignments: null == assignments
                ? _value.assignments
                : assignments // ignore: cast_nullable_to_non_nullable
                      as List<BookingAssignmentModel>,
            statusHistory: null == statusHistory
                ? _value.statusHistory
                : statusHistory // ignore: cast_nullable_to_non_nullable
                      as List<BookingStatusHistoryModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FareBreakdownModelCopyWith<$Res>? get fareBreakdown {
    if (_value.fareBreakdown == null) {
      return null;
    }

    return $FareBreakdownModelCopyWith<$Res>(_value.fareBreakdown!, (value) {
      return _then(_value.copyWith(fareBreakdown: value) as $Val);
    });
  }

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BookingLaborModelCopyWith<$Res>? get laborDetails {
    if (_value.laborDetails == null) {
      return null;
    }

    return $BookingLaborModelCopyWith<$Res>(_value.laborDetails!, (value) {
      return _then(_value.copyWith(laborDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BookingModelImplCopyWith<$Res>
    implements $BookingModelCopyWith<$Res> {
  factory _$$BookingModelImplCopyWith(
    _$BookingModelImpl value,
    $Res Function(_$BookingModelImpl) then,
  ) = __$$BookingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String bookingNumber,
    String customerId,
    String serviceCategoryId,
    String cityId,
    String bookingType,
    String bookingStatus,
    String scheduledAt,
    String pickupAddressId,
    String? dropAddressId,
    String? vehicleTypeId,
    String? couponId,
    String? specialInstructions,
    int? estimatedDurationMinutes,
    String? cancellationReason,
    String? cancelledAt,
    String? completedAt,
    String createdAt,
    String updatedAt,
    FareBreakdownModel? fareBreakdown,
    List<BookingItemModel> bookingItems,
    List<BookingInventoryItemModel> inventoryItems,
    BookingLaborModel? laborDetails,
    List<BookingAssignmentModel> assignments,
    List<BookingStatusHistoryModel> statusHistory,
  });

  @override
  $FareBreakdownModelCopyWith<$Res>? get fareBreakdown;
  @override
  $BookingLaborModelCopyWith<$Res>? get laborDetails;
}

/// @nodoc
class __$$BookingModelImplCopyWithImpl<$Res>
    extends _$BookingModelCopyWithImpl<$Res, _$BookingModelImpl>
    implements _$$BookingModelImplCopyWith<$Res> {
  __$$BookingModelImplCopyWithImpl(
    _$BookingModelImpl _value,
    $Res Function(_$BookingModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingNumber = null,
    Object? customerId = null,
    Object? serviceCategoryId = null,
    Object? cityId = null,
    Object? bookingType = null,
    Object? bookingStatus = null,
    Object? scheduledAt = null,
    Object? pickupAddressId = null,
    Object? dropAddressId = freezed,
    Object? vehicleTypeId = freezed,
    Object? couponId = freezed,
    Object? specialInstructions = freezed,
    Object? estimatedDurationMinutes = freezed,
    Object? cancellationReason = freezed,
    Object? cancelledAt = freezed,
    Object? completedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? fareBreakdown = freezed,
    Object? bookingItems = null,
    Object? inventoryItems = null,
    Object? laborDetails = freezed,
    Object? assignments = null,
    Object? statusHistory = null,
  }) {
    return _then(
      _$BookingModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingNumber: null == bookingNumber
            ? _value.bookingNumber
            : bookingNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        customerId: null == customerId
            ? _value.customerId
            : customerId // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceCategoryId: null == serviceCategoryId
            ? _value.serviceCategoryId
            : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        cityId: null == cityId
            ? _value.cityId
            : cityId // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingType: null == bookingType
            ? _value.bookingType
            : bookingType // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingStatus: null == bookingStatus
            ? _value.bookingStatus
            : bookingStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledAt: null == scheduledAt
            ? _value.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as String,
        pickupAddressId: null == pickupAddressId
            ? _value.pickupAddressId
            : pickupAddressId // ignore: cast_nullable_to_non_nullable
                  as String,
        dropAddressId: freezed == dropAddressId
            ? _value.dropAddressId
            : dropAddressId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleTypeId: freezed == vehicleTypeId
            ? _value.vehicleTypeId
            : vehicleTypeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        couponId: freezed == couponId
            ? _value.couponId
            : couponId // ignore: cast_nullable_to_non_nullable
                  as String?,
        specialInstructions: freezed == specialInstructions
            ? _value.specialInstructions
            : specialInstructions // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedDurationMinutes: freezed == estimatedDurationMinutes
            ? _value.estimatedDurationMinutes
            : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        cancellationReason: freezed == cancellationReason
            ? _value.cancellationReason
            : cancellationReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        fareBreakdown: freezed == fareBreakdown
            ? _value.fareBreakdown
            : fareBreakdown // ignore: cast_nullable_to_non_nullable
                  as FareBreakdownModel?,
        bookingItems: null == bookingItems
            ? _value._bookingItems
            : bookingItems // ignore: cast_nullable_to_non_nullable
                  as List<BookingItemModel>,
        inventoryItems: null == inventoryItems
            ? _value._inventoryItems
            : inventoryItems // ignore: cast_nullable_to_non_nullable
                  as List<BookingInventoryItemModel>,
        laborDetails: freezed == laborDetails
            ? _value.laborDetails
            : laborDetails // ignore: cast_nullable_to_non_nullable
                  as BookingLaborModel?,
        assignments: null == assignments
            ? _value._assignments
            : assignments // ignore: cast_nullable_to_non_nullable
                  as List<BookingAssignmentModel>,
        statusHistory: null == statusHistory
            ? _value._statusHistory
            : statusHistory // ignore: cast_nullable_to_non_nullable
                  as List<BookingStatusHistoryModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BookingModelImpl implements _BookingModel {
  const _$BookingModelImpl({
    required this.id,
    required this.bookingNumber,
    required this.customerId,
    required this.serviceCategoryId,
    required this.cityId,
    required this.bookingType,
    required this.bookingStatus,
    required this.scheduledAt,
    required this.pickupAddressId,
    this.dropAddressId,
    this.vehicleTypeId,
    this.couponId,
    this.specialInstructions,
    this.estimatedDurationMinutes,
    this.cancellationReason,
    this.cancelledAt,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
    this.fareBreakdown,
    final List<BookingItemModel> bookingItems = const <BookingItemModel>[],
    final List<BookingInventoryItemModel> inventoryItems =
        const <BookingInventoryItemModel>[],
    this.laborDetails,
    final List<BookingAssignmentModel> assignments =
        const <BookingAssignmentModel>[],
    final List<BookingStatusHistoryModel> statusHistory =
        const <BookingStatusHistoryModel>[],
  }) : _bookingItems = bookingItems,
       _inventoryItems = inventoryItems,
       _assignments = assignments,
       _statusHistory = statusHistory;

  factory _$BookingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingModelImplFromJson(json);

  @override
  final String id;
  @override
  final String bookingNumber;
  @override
  final String customerId;
  @override
  final String serviceCategoryId;
  @override
  final String cityId;
  @override
  final String bookingType;
  @override
  final String bookingStatus;
  @override
  final String scheduledAt;
  @override
  final String pickupAddressId;
  @override
  final String? dropAddressId;
  @override
  final String? vehicleTypeId;
  @override
  final String? couponId;
  @override
  final String? specialInstructions;
  @override
  final int? estimatedDurationMinutes;
  @override
  final String? cancellationReason;
  @override
  final String? cancelledAt;
  @override
  final String? completedAt;
  @override
  final String createdAt;
  @override
  final String updatedAt;
  @override
  final FareBreakdownModel? fareBreakdown;
  final List<BookingItemModel> _bookingItems;
  @override
  @JsonKey()
  List<BookingItemModel> get bookingItems {
    if (_bookingItems is EqualUnmodifiableListView) return _bookingItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bookingItems);
  }

  final List<BookingInventoryItemModel> _inventoryItems;
  @override
  @JsonKey()
  List<BookingInventoryItemModel> get inventoryItems {
    if (_inventoryItems is EqualUnmodifiableListView) return _inventoryItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventoryItems);
  }

  @override
  final BookingLaborModel? laborDetails;
  final List<BookingAssignmentModel> _assignments;
  @override
  @JsonKey()
  List<BookingAssignmentModel> get assignments {
    if (_assignments is EqualUnmodifiableListView) return _assignments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignments);
  }

  final List<BookingStatusHistoryModel> _statusHistory;
  @override
  @JsonKey()
  List<BookingStatusHistoryModel> get statusHistory {
    if (_statusHistory is EqualUnmodifiableListView) return _statusHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_statusHistory);
  }

  @override
  String toString() {
    return 'BookingModel(id: $id, bookingNumber: $bookingNumber, customerId: $customerId, serviceCategoryId: $serviceCategoryId, cityId: $cityId, bookingType: $bookingType, bookingStatus: $bookingStatus, scheduledAt: $scheduledAt, pickupAddressId: $pickupAddressId, dropAddressId: $dropAddressId, vehicleTypeId: $vehicleTypeId, couponId: $couponId, specialInstructions: $specialInstructions, estimatedDurationMinutes: $estimatedDurationMinutes, cancellationReason: $cancellationReason, cancelledAt: $cancelledAt, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt, fareBreakdown: $fareBreakdown, bookingItems: $bookingItems, inventoryItems: $inventoryItems, laborDetails: $laborDetails, assignments: $assignments, statusHistory: $statusHistory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bookingNumber, bookingNumber) ||
                other.bookingNumber == bookingNumber) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.serviceCategoryId, serviceCategoryId) ||
                other.serviceCategoryId == serviceCategoryId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.bookingType, bookingType) ||
                other.bookingType == bookingType) &&
            (identical(other.bookingStatus, bookingStatus) ||
                other.bookingStatus == bookingStatus) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            (identical(other.pickupAddressId, pickupAddressId) ||
                other.pickupAddressId == pickupAddressId) &&
            (identical(other.dropAddressId, dropAddressId) ||
                other.dropAddressId == dropAddressId) &&
            (identical(other.vehicleTypeId, vehicleTypeId) ||
                other.vehicleTypeId == vehicleTypeId) &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
            (identical(other.specialInstructions, specialInstructions) ||
                other.specialInstructions == specialInstructions) &&
            (identical(
                  other.estimatedDurationMinutes,
                  estimatedDurationMinutes,
                ) ||
                other.estimatedDurationMinutes == estimatedDurationMinutes) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.fareBreakdown, fareBreakdown) ||
                other.fareBreakdown == fareBreakdown) &&
            const DeepCollectionEquality().equals(
              other._bookingItems,
              _bookingItems,
            ) &&
            const DeepCollectionEquality().equals(
              other._inventoryItems,
              _inventoryItems,
            ) &&
            (identical(other.laborDetails, laborDetails) ||
                other.laborDetails == laborDetails) &&
            const DeepCollectionEquality().equals(
              other._assignments,
              _assignments,
            ) &&
            const DeepCollectionEquality().equals(
              other._statusHistory,
              _statusHistory,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    bookingNumber,
    customerId,
    serviceCategoryId,
    cityId,
    bookingType,
    bookingStatus,
    scheduledAt,
    pickupAddressId,
    dropAddressId,
    vehicleTypeId,
    couponId,
    specialInstructions,
    estimatedDurationMinutes,
    cancellationReason,
    cancelledAt,
    completedAt,
    createdAt,
    updatedAt,
    fareBreakdown,
    const DeepCollectionEquality().hash(_bookingItems),
    const DeepCollectionEquality().hash(_inventoryItems),
    laborDetails,
    const DeepCollectionEquality().hash(_assignments),
    const DeepCollectionEquality().hash(_statusHistory),
  ]);

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingModelImplCopyWith<_$BookingModelImpl> get copyWith =>
      __$$BookingModelImplCopyWithImpl<_$BookingModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingModelImplToJson(this);
  }
}

abstract class _BookingModel implements BookingModel {
  const factory _BookingModel({
    required final String id,
    required final String bookingNumber,
    required final String customerId,
    required final String serviceCategoryId,
    required final String cityId,
    required final String bookingType,
    required final String bookingStatus,
    required final String scheduledAt,
    required final String pickupAddressId,
    final String? dropAddressId,
    final String? vehicleTypeId,
    final String? couponId,
    final String? specialInstructions,
    final int? estimatedDurationMinutes,
    final String? cancellationReason,
    final String? cancelledAt,
    final String? completedAt,
    required final String createdAt,
    required final String updatedAt,
    final FareBreakdownModel? fareBreakdown,
    final List<BookingItemModel> bookingItems,
    final List<BookingInventoryItemModel> inventoryItems,
    final BookingLaborModel? laborDetails,
    final List<BookingAssignmentModel> assignments,
    final List<BookingStatusHistoryModel> statusHistory,
  }) = _$BookingModelImpl;

  factory _BookingModel.fromJson(Map<String, dynamic> json) =
      _$BookingModelImpl.fromJson;

  @override
  String get id;
  @override
  String get bookingNumber;
  @override
  String get customerId;
  @override
  String get serviceCategoryId;
  @override
  String get cityId;
  @override
  String get bookingType;
  @override
  String get bookingStatus;
  @override
  String get scheduledAt;
  @override
  String get pickupAddressId;
  @override
  String? get dropAddressId;
  @override
  String? get vehicleTypeId;
  @override
  String? get couponId;
  @override
  String? get specialInstructions;
  @override
  int? get estimatedDurationMinutes;
  @override
  String? get cancellationReason;
  @override
  String? get cancelledAt;
  @override
  String? get completedAt;
  @override
  String get createdAt;
  @override
  String get updatedAt;
  @override
  FareBreakdownModel? get fareBreakdown;
  @override
  List<BookingItemModel> get bookingItems;
  @override
  List<BookingInventoryItemModel> get inventoryItems;
  @override
  BookingLaborModel? get laborDetails;
  @override
  List<BookingAssignmentModel> get assignments;
  @override
  List<BookingStatusHistoryModel> get statusHistory;

  /// Create a copy of BookingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingModelImplCopyWith<_$BookingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DispatchOfferModel _$DispatchOfferModelFromJson(Map<String, dynamic> json) {
  return _DispatchOfferModel.fromJson(json);
}

/// @nodoc
mixin _$DispatchOfferModel {
  String get assignmentId => throw _privateConstructorUsedError;
  String get bookingId => throw _privateConstructorUsedError;
  String get bookingNumber => throw _privateConstructorUsedError;
  String get bookingType => throw _privateConstructorUsedError;
  String get scheduledAt => throw _privateConstructorUsedError;
  String get assignmentStatus => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get totalFare => throw _privateConstructorUsedError;
  String get assignedAt => throw _privateConstructorUsedError;

  /// Serializes this DispatchOfferModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DispatchOfferModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DispatchOfferModelCopyWith<DispatchOfferModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DispatchOfferModelCopyWith<$Res> {
  factory $DispatchOfferModelCopyWith(
    DispatchOfferModel value,
    $Res Function(DispatchOfferModel) then,
  ) = _$DispatchOfferModelCopyWithImpl<$Res, DispatchOfferModel>;
  @useResult
  $Res call({
    String assignmentId,
    String bookingId,
    String bookingNumber,
    String bookingType,
    String scheduledAt,
    String assignmentStatus,
    @JsonKey(fromJson: _toNullableDouble) double? totalFare,
    String assignedAt,
  });
}

/// @nodoc
class _$DispatchOfferModelCopyWithImpl<$Res, $Val extends DispatchOfferModel>
    implements $DispatchOfferModelCopyWith<$Res> {
  _$DispatchOfferModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DispatchOfferModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignmentId = null,
    Object? bookingId = null,
    Object? bookingNumber = null,
    Object? bookingType = null,
    Object? scheduledAt = null,
    Object? assignmentStatus = null,
    Object? totalFare = freezed,
    Object? assignedAt = null,
  }) {
    return _then(
      _value.copyWith(
            assignmentId: null == assignmentId
                ? _value.assignmentId
                : assignmentId // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingId: null == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingNumber: null == bookingNumber
                ? _value.bookingNumber
                : bookingNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingType: null == bookingType
                ? _value.bookingType
                : bookingType // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledAt: null == scheduledAt
                ? _value.scheduledAt
                : scheduledAt // ignore: cast_nullable_to_non_nullable
                      as String,
            assignmentStatus: null == assignmentStatus
                ? _value.assignmentStatus
                : assignmentStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            totalFare: freezed == totalFare
                ? _value.totalFare
                : totalFare // ignore: cast_nullable_to_non_nullable
                      as double?,
            assignedAt: null == assignedAt
                ? _value.assignedAt
                : assignedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DispatchOfferModelImplCopyWith<$Res>
    implements $DispatchOfferModelCopyWith<$Res> {
  factory _$$DispatchOfferModelImplCopyWith(
    _$DispatchOfferModelImpl value,
    $Res Function(_$DispatchOfferModelImpl) then,
  ) = __$$DispatchOfferModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String assignmentId,
    String bookingId,
    String bookingNumber,
    String bookingType,
    String scheduledAt,
    String assignmentStatus,
    @JsonKey(fromJson: _toNullableDouble) double? totalFare,
    String assignedAt,
  });
}

/// @nodoc
class __$$DispatchOfferModelImplCopyWithImpl<$Res>
    extends _$DispatchOfferModelCopyWithImpl<$Res, _$DispatchOfferModelImpl>
    implements _$$DispatchOfferModelImplCopyWith<$Res> {
  __$$DispatchOfferModelImplCopyWithImpl(
    _$DispatchOfferModelImpl _value,
    $Res Function(_$DispatchOfferModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DispatchOfferModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignmentId = null,
    Object? bookingId = null,
    Object? bookingNumber = null,
    Object? bookingType = null,
    Object? scheduledAt = null,
    Object? assignmentStatus = null,
    Object? totalFare = freezed,
    Object? assignedAt = null,
  }) {
    return _then(
      _$DispatchOfferModelImpl(
        assignmentId: null == assignmentId
            ? _value.assignmentId
            : assignmentId // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingId: null == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingNumber: null == bookingNumber
            ? _value.bookingNumber
            : bookingNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingType: null == bookingType
            ? _value.bookingType
            : bookingType // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledAt: null == scheduledAt
            ? _value.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as String,
        assignmentStatus: null == assignmentStatus
            ? _value.assignmentStatus
            : assignmentStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        totalFare: freezed == totalFare
            ? _value.totalFare
            : totalFare // ignore: cast_nullable_to_non_nullable
                  as double?,
        assignedAt: null == assignedAt
            ? _value.assignedAt
            : assignedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DispatchOfferModelImpl implements _DispatchOfferModel {
  const _$DispatchOfferModelImpl({
    required this.assignmentId,
    required this.bookingId,
    required this.bookingNumber,
    required this.bookingType,
    required this.scheduledAt,
    required this.assignmentStatus,
    @JsonKey(fromJson: _toNullableDouble) this.totalFare,
    required this.assignedAt,
  });

  factory _$DispatchOfferModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DispatchOfferModelImplFromJson(json);

  @override
  final String assignmentId;
  @override
  final String bookingId;
  @override
  final String bookingNumber;
  @override
  final String bookingType;
  @override
  final String scheduledAt;
  @override
  final String assignmentStatus;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? totalFare;
  @override
  final String assignedAt;

  @override
  String toString() {
    return 'DispatchOfferModel(assignmentId: $assignmentId, bookingId: $bookingId, bookingNumber: $bookingNumber, bookingType: $bookingType, scheduledAt: $scheduledAt, assignmentStatus: $assignmentStatus, totalFare: $totalFare, assignedAt: $assignedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DispatchOfferModelImpl &&
            (identical(other.assignmentId, assignmentId) ||
                other.assignmentId == assignmentId) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.bookingNumber, bookingNumber) ||
                other.bookingNumber == bookingNumber) &&
            (identical(other.bookingType, bookingType) ||
                other.bookingType == bookingType) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            (identical(other.assignmentStatus, assignmentStatus) ||
                other.assignmentStatus == assignmentStatus) &&
            (identical(other.totalFare, totalFare) ||
                other.totalFare == totalFare) &&
            (identical(other.assignedAt, assignedAt) ||
                other.assignedAt == assignedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    assignmentId,
    bookingId,
    bookingNumber,
    bookingType,
    scheduledAt,
    assignmentStatus,
    totalFare,
    assignedAt,
  );

  /// Create a copy of DispatchOfferModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DispatchOfferModelImplCopyWith<_$DispatchOfferModelImpl> get copyWith =>
      __$$DispatchOfferModelImplCopyWithImpl<_$DispatchOfferModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DispatchOfferModelImplToJson(this);
  }
}

abstract class _DispatchOfferModel implements DispatchOfferModel {
  const factory _DispatchOfferModel({
    required final String assignmentId,
    required final String bookingId,
    required final String bookingNumber,
    required final String bookingType,
    required final String scheduledAt,
    required final String assignmentStatus,
    @JsonKey(fromJson: _toNullableDouble) final double? totalFare,
    required final String assignedAt,
  }) = _$DispatchOfferModelImpl;

  factory _DispatchOfferModel.fromJson(Map<String, dynamic> json) =
      _$DispatchOfferModelImpl.fromJson;

  @override
  String get assignmentId;
  @override
  String get bookingId;
  @override
  String get bookingNumber;
  @override
  String get bookingType;
  @override
  String get scheduledAt;
  @override
  String get assignmentStatus;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get totalFare;
  @override
  String get assignedAt;

  /// Create a copy of DispatchOfferModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DispatchOfferModelImplCopyWith<_$DispatchOfferModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
