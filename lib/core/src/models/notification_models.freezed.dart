// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AppNotificationModel _$AppNotificationModelFromJson(Map<String, dynamic> json) {
  return _AppNotificationModel.fromJson(json);
}

/// @nodoc
mixin _$AppNotificationModel {
  String get id => throw _privateConstructorUsedError;
  String? get bookingId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get notificationType => throw _privateConstructorUsedError;
  String get channel => throw _privateConstructorUsedError;
  Map<String, dynamic>? get payload => throw _privateConstructorUsedError;
  bool get isRead => throw _privateConstructorUsedError;
  String? get readAt => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AppNotificationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppNotificationModelCopyWith<AppNotificationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppNotificationModelCopyWith<$Res> {
  factory $AppNotificationModelCopyWith(
    AppNotificationModel value,
    $Res Function(AppNotificationModel) then,
  ) = _$AppNotificationModelCopyWithImpl<$Res, AppNotificationModel>;
  @useResult
  $Res call({
    String id,
    String? bookingId,
    String title,
    String message,
    String notificationType,
    String channel,
    Map<String, dynamic>? payload,
    bool isRead,
    String? readAt,
    String createdAt,
  });
}

/// @nodoc
class _$AppNotificationModelCopyWithImpl<
  $Res,
  $Val extends AppNotificationModel
>
    implements $AppNotificationModelCopyWith<$Res> {
  _$AppNotificationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = freezed,
    Object? title = null,
    Object? message = null,
    Object? notificationType = null,
    Object? channel = null,
    Object? payload = freezed,
    Object? isRead = null,
    Object? readAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingId: freezed == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            notificationType: null == notificationType
                ? _value.notificationType
                : notificationType // ignore: cast_nullable_to_non_nullable
                      as String,
            channel: null == channel
                ? _value.channel
                : channel // ignore: cast_nullable_to_non_nullable
                      as String,
            payload: freezed == payload
                ? _value.payload
                : payload // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            isRead: null == isRead
                ? _value.isRead
                : isRead // ignore: cast_nullable_to_non_nullable
                      as bool,
            readAt: freezed == readAt
                ? _value.readAt
                : readAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppNotificationModelImplCopyWith<$Res>
    implements $AppNotificationModelCopyWith<$Res> {
  factory _$$AppNotificationModelImplCopyWith(
    _$AppNotificationModelImpl value,
    $Res Function(_$AppNotificationModelImpl) then,
  ) = __$$AppNotificationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? bookingId,
    String title,
    String message,
    String notificationType,
    String channel,
    Map<String, dynamic>? payload,
    bool isRead,
    String? readAt,
    String createdAt,
  });
}

/// @nodoc
class __$$AppNotificationModelImplCopyWithImpl<$Res>
    extends _$AppNotificationModelCopyWithImpl<$Res, _$AppNotificationModelImpl>
    implements _$$AppNotificationModelImplCopyWith<$Res> {
  __$$AppNotificationModelImplCopyWithImpl(
    _$AppNotificationModelImpl _value,
    $Res Function(_$AppNotificationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = freezed,
    Object? title = null,
    Object? message = null,
    Object? notificationType = null,
    Object? channel = null,
    Object? payload = freezed,
    Object? isRead = null,
    Object? readAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$AppNotificationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingId: freezed == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        notificationType: null == notificationType
            ? _value.notificationType
            : notificationType // ignore: cast_nullable_to_non_nullable
                  as String,
        channel: null == channel
            ? _value.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as String,
        payload: freezed == payload
            ? _value._payload
            : payload // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRead: null == isRead
            ? _value.isRead
            : isRead // ignore: cast_nullable_to_non_nullable
                  as bool,
        readAt: freezed == readAt
            ? _value.readAt
            : readAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppNotificationModelImpl implements _AppNotificationModel {
  const _$AppNotificationModelImpl({
    required this.id,
    this.bookingId,
    required this.title,
    required this.message,
    required this.notificationType,
    this.channel = 'IN_APP',
    final Map<String, dynamic>? payload,
    this.isRead = false,
    this.readAt,
    required this.createdAt,
  }) : _payload = payload;

  factory _$AppNotificationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppNotificationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? bookingId;
  @override
  final String title;
  @override
  final String message;
  @override
  final String notificationType;
  @override
  @JsonKey()
  final String channel;
  final Map<String, dynamic>? _payload;
  @override
  Map<String, dynamic>? get payload {
    final value = _payload;
    if (value == null) return null;
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRead;
  @override
  final String? readAt;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'AppNotificationModel(id: $id, bookingId: $bookingId, title: $title, message: $message, notificationType: $notificationType, channel: $channel, payload: $payload, isRead: $isRead, readAt: $readAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppNotificationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.notificationType, notificationType) ||
                other.notificationType == notificationType) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            const DeepCollectionEquality().equals(other._payload, _payload) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.readAt, readAt) || other.readAt == readAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    bookingId,
    title,
    message,
    notificationType,
    channel,
    const DeepCollectionEquality().hash(_payload),
    isRead,
    readAt,
    createdAt,
  );

  /// Create a copy of AppNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppNotificationModelImplCopyWith<_$AppNotificationModelImpl>
  get copyWith =>
      __$$AppNotificationModelImplCopyWithImpl<_$AppNotificationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppNotificationModelImplToJson(this);
  }
}

abstract class _AppNotificationModel implements AppNotificationModel {
  const factory _AppNotificationModel({
    required final String id,
    final String? bookingId,
    required final String title,
    required final String message,
    required final String notificationType,
    final String channel,
    final Map<String, dynamic>? payload,
    final bool isRead,
    final String? readAt,
    required final String createdAt,
  }) = _$AppNotificationModelImpl;

  factory _AppNotificationModel.fromJson(Map<String, dynamic> json) =
      _$AppNotificationModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get bookingId;
  @override
  String get title;
  @override
  String get message;
  @override
  String get notificationType;
  @override
  String get channel;
  @override
  Map<String, dynamic>? get payload;
  @override
  bool get isRead;
  @override
  String? get readAt;
  @override
  String get createdAt;

  /// Create a copy of AppNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppNotificationModelImplCopyWith<_$AppNotificationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ReviewModel _$ReviewModelFromJson(Map<String, dynamic> json) {
  return _ReviewModel.fromJson(json);
}

/// @nodoc
mixin _$ReviewModel {
  String get id => throw _privateConstructorUsedError;
  String get bookingId => throw _privateConstructorUsedError;
  String? get reviewerUserId => throw _privateConstructorUsedError;
  String? get revieweeUserId => throw _privateConstructorUsedError;
  int get rating => throw _privateConstructorUsedError;
  String? get reviewTitle => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  bool get isPublic => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ReviewModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReviewModelCopyWith<ReviewModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewModelCopyWith<$Res> {
  factory $ReviewModelCopyWith(
    ReviewModel value,
    $Res Function(ReviewModel) then,
  ) = _$ReviewModelCopyWithImpl<$Res, ReviewModel>;
  @useResult
  $Res call({
    String id,
    String bookingId,
    String? reviewerUserId,
    String? revieweeUserId,
    int rating,
    String? reviewTitle,
    String? comment,
    List<String> tags,
    bool isPublic,
    String createdAt,
  });
}

/// @nodoc
class _$ReviewModelCopyWithImpl<$Res, $Val extends ReviewModel>
    implements $ReviewModelCopyWith<$Res> {
  _$ReviewModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = null,
    Object? reviewerUserId = freezed,
    Object? revieweeUserId = freezed,
    Object? rating = null,
    Object? reviewTitle = freezed,
    Object? comment = freezed,
    Object? tags = null,
    Object? isPublic = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingId: null == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String,
            reviewerUserId: freezed == reviewerUserId
                ? _value.reviewerUserId
                : reviewerUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            revieweeUserId: freezed == revieweeUserId
                ? _value.revieweeUserId
                : revieweeUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int,
            reviewTitle: freezed == reviewTitle
                ? _value.reviewTitle
                : reviewTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            isPublic: null == isPublic
                ? _value.isPublic
                : isPublic // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReviewModelImplCopyWith<$Res>
    implements $ReviewModelCopyWith<$Res> {
  factory _$$ReviewModelImplCopyWith(
    _$ReviewModelImpl value,
    $Res Function(_$ReviewModelImpl) then,
  ) = __$$ReviewModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String bookingId,
    String? reviewerUserId,
    String? revieweeUserId,
    int rating,
    String? reviewTitle,
    String? comment,
    List<String> tags,
    bool isPublic,
    String createdAt,
  });
}

/// @nodoc
class __$$ReviewModelImplCopyWithImpl<$Res>
    extends _$ReviewModelCopyWithImpl<$Res, _$ReviewModelImpl>
    implements _$$ReviewModelImplCopyWith<$Res> {
  __$$ReviewModelImplCopyWithImpl(
    _$ReviewModelImpl _value,
    $Res Function(_$ReviewModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = null,
    Object? reviewerUserId = freezed,
    Object? revieweeUserId = freezed,
    Object? rating = null,
    Object? reviewTitle = freezed,
    Object? comment = freezed,
    Object? tags = null,
    Object? isPublic = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$ReviewModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingId: null == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String,
        reviewerUserId: freezed == reviewerUserId
            ? _value.reviewerUserId
            : reviewerUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        revieweeUserId: freezed == revieweeUserId
            ? _value.revieweeUserId
            : revieweeUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int,
        reviewTitle: freezed == reviewTitle
            ? _value.reviewTitle
            : reviewTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isPublic: null == isPublic
            ? _value.isPublic
            : isPublic // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReviewModelImpl implements _ReviewModel {
  const _$ReviewModelImpl({
    required this.id,
    required this.bookingId,
    this.reviewerUserId,
    this.revieweeUserId,
    required this.rating,
    this.reviewTitle,
    this.comment,
    final List<String> tags = const <String>[],
    this.isPublic = true,
    required this.createdAt,
  }) : _tags = tags;

  factory _$ReviewModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReviewModelImplFromJson(json);

  @override
  final String id;
  @override
  final String bookingId;
  @override
  final String? reviewerUserId;
  @override
  final String? revieweeUserId;
  @override
  final int rating;
  @override
  final String? reviewTitle;
  @override
  final String? comment;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final bool isPublic;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'ReviewModel(id: $id, bookingId: $bookingId, reviewerUserId: $reviewerUserId, revieweeUserId: $revieweeUserId, rating: $rating, reviewTitle: $reviewTitle, comment: $comment, tags: $tags, isPublic: $isPublic, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.reviewerUserId, reviewerUserId) ||
                other.reviewerUserId == reviewerUserId) &&
            (identical(other.revieweeUserId, revieweeUserId) ||
                other.revieweeUserId == revieweeUserId) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.reviewTitle, reviewTitle) ||
                other.reviewTitle == reviewTitle) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    bookingId,
    reviewerUserId,
    revieweeUserId,
    rating,
    reviewTitle,
    comment,
    const DeepCollectionEquality().hash(_tags),
    isPublic,
    createdAt,
  );

  /// Create a copy of ReviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewModelImplCopyWith<_$ReviewModelImpl> get copyWith =>
      __$$ReviewModelImplCopyWithImpl<_$ReviewModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReviewModelImplToJson(this);
  }
}

abstract class _ReviewModel implements ReviewModel {
  const factory _ReviewModel({
    required final String id,
    required final String bookingId,
    final String? reviewerUserId,
    final String? revieweeUserId,
    required final int rating,
    final String? reviewTitle,
    final String? comment,
    final List<String> tags,
    final bool isPublic,
    required final String createdAt,
  }) = _$ReviewModelImpl;

  factory _ReviewModel.fromJson(Map<String, dynamic> json) =
      _$ReviewModelImpl.fromJson;

  @override
  String get id;
  @override
  String get bookingId;
  @override
  String? get reviewerUserId;
  @override
  String? get revieweeUserId;
  @override
  int get rating;
  @override
  String? get reviewTitle;
  @override
  String? get comment;
  @override
  List<String> get tags;
  @override
  bool get isPublic;
  @override
  String get createdAt;

  /// Create a copy of ReviewModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReviewModelImplCopyWith<_$ReviewModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserRatingsSummaryModel _$UserRatingsSummaryModelFromJson(
  Map<String, dynamic> json,
) {
  return _UserRatingsSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$UserRatingsSummaryModel {
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get averageRating => throw _privateConstructorUsedError;
  int get totalReviews => throw _privateConstructorUsedError;
  List<ReviewModel> get reviews => throw _privateConstructorUsedError;

  /// Serializes this UserRatingsSummaryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserRatingsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserRatingsSummaryModelCopyWith<UserRatingsSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserRatingsSummaryModelCopyWith<$Res> {
  factory $UserRatingsSummaryModelCopyWith(
    UserRatingsSummaryModel value,
    $Res Function(UserRatingsSummaryModel) then,
  ) = _$UserRatingsSummaryModelCopyWithImpl<$Res, UserRatingsSummaryModel>;
  @useResult
  $Res call({
    String userId,
    @JsonKey(fromJson: _toDouble) double averageRating,
    int totalReviews,
    List<ReviewModel> reviews,
  });
}

/// @nodoc
class _$UserRatingsSummaryModelCopyWithImpl<
  $Res,
  $Val extends UserRatingsSummaryModel
>
    implements $UserRatingsSummaryModelCopyWith<$Res> {
  _$UserRatingsSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserRatingsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? averageRating = null,
    Object? totalReviews = null,
    Object? reviews = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            averageRating: null == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as double,
            totalReviews: null == totalReviews
                ? _value.totalReviews
                : totalReviews // ignore: cast_nullable_to_non_nullable
                      as int,
            reviews: null == reviews
                ? _value.reviews
                : reviews // ignore: cast_nullable_to_non_nullable
                      as List<ReviewModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserRatingsSummaryModelImplCopyWith<$Res>
    implements $UserRatingsSummaryModelCopyWith<$Res> {
  factory _$$UserRatingsSummaryModelImplCopyWith(
    _$UserRatingsSummaryModelImpl value,
    $Res Function(_$UserRatingsSummaryModelImpl) then,
  ) = __$$UserRatingsSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    @JsonKey(fromJson: _toDouble) double averageRating,
    int totalReviews,
    List<ReviewModel> reviews,
  });
}

/// @nodoc
class __$$UserRatingsSummaryModelImplCopyWithImpl<$Res>
    extends
        _$UserRatingsSummaryModelCopyWithImpl<
          $Res,
          _$UserRatingsSummaryModelImpl
        >
    implements _$$UserRatingsSummaryModelImplCopyWith<$Res> {
  __$$UserRatingsSummaryModelImplCopyWithImpl(
    _$UserRatingsSummaryModelImpl _value,
    $Res Function(_$UserRatingsSummaryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserRatingsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? averageRating = null,
    Object? totalReviews = null,
    Object? reviews = null,
  }) {
    return _then(
      _$UserRatingsSummaryModelImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        averageRating: null == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as double,
        totalReviews: null == totalReviews
            ? _value.totalReviews
            : totalReviews // ignore: cast_nullable_to_non_nullable
                  as int,
        reviews: null == reviews
            ? _value._reviews
            : reviews // ignore: cast_nullable_to_non_nullable
                  as List<ReviewModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserRatingsSummaryModelImpl implements _UserRatingsSummaryModel {
  const _$UserRatingsSummaryModelImpl({
    required this.userId,
    @JsonKey(fromJson: _toDouble) this.averageRating = 0,
    this.totalReviews = 0,
    final List<ReviewModel> reviews = const <ReviewModel>[],
  }) : _reviews = reviews;

  factory _$UserRatingsSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserRatingsSummaryModelImplFromJson(json);

  @override
  final String userId;
  @override
  @JsonKey(fromJson: _toDouble)
  final double averageRating;
  @override
  @JsonKey()
  final int totalReviews;
  final List<ReviewModel> _reviews;
  @override
  @JsonKey()
  List<ReviewModel> get reviews {
    if (_reviews is EqualUnmodifiableListView) return _reviews;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reviews);
  }

  @override
  String toString() {
    return 'UserRatingsSummaryModel(userId: $userId, averageRating: $averageRating, totalReviews: $totalReviews, reviews: $reviews)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserRatingsSummaryModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.totalReviews, totalReviews) ||
                other.totalReviews == totalReviews) &&
            const DeepCollectionEquality().equals(other._reviews, _reviews));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    averageRating,
    totalReviews,
    const DeepCollectionEquality().hash(_reviews),
  );

  /// Create a copy of UserRatingsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserRatingsSummaryModelImplCopyWith<_$UserRatingsSummaryModelImpl>
  get copyWith =>
      __$$UserRatingsSummaryModelImplCopyWithImpl<
        _$UserRatingsSummaryModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserRatingsSummaryModelImplToJson(this);
  }
}

abstract class _UserRatingsSummaryModel implements UserRatingsSummaryModel {
  const factory _UserRatingsSummaryModel({
    required final String userId,
    @JsonKey(fromJson: _toDouble) final double averageRating,
    final int totalReviews,
    final List<ReviewModel> reviews,
  }) = _$UserRatingsSummaryModelImpl;

  factory _UserRatingsSummaryModel.fromJson(Map<String, dynamic> json) =
      _$UserRatingsSummaryModelImpl.fromJson;

  @override
  String get userId;
  @override
  @JsonKey(fromJson: _toDouble)
  double get averageRating;
  @override
  int get totalReviews;
  @override
  List<ReviewModel> get reviews;

  /// Create a copy of UserRatingsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserRatingsSummaryModelImplCopyWith<_$UserRatingsSummaryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
