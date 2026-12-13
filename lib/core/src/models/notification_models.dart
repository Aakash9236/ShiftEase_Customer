import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

double _toDouble(Object? v) =>
    v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

@freezed
class AppNotificationModel with _$AppNotificationModel {
  const factory AppNotificationModel({
    required String id,
    String? bookingId,
    required String title,
    required String message,
    required String notificationType,
    @Default('IN_APP') String channel,
    Map<String, dynamic>? payload,
    @Default(false) bool isRead,
    String? readAt,
    required String createdAt,
  }) = _AppNotificationModel;

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationModelFromJson(json);
}

@freezed
class ReviewModel with _$ReviewModel {
  const factory ReviewModel({
    required String id,
    required String bookingId,
    String? reviewerUserId,
    String? revieweeUserId,
    required int rating,
    String? reviewTitle,
    String? comment,
    @Default(<String>[]) List<String> tags,
    @Default(true) bool isPublic,
    required String createdAt,
  }) = _ReviewModel;

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);
}

@freezed
class UserRatingsSummaryModel with _$UserRatingsSummaryModel {
  const factory UserRatingsSummaryModel({
    required String userId,
    @JsonKey(fromJson: _toDouble) @Default(0) double averageRating,
    @Default(0) int totalReviews,
    @Default(<ReviewModel>[]) List<ReviewModel> reviews,
  }) = _UserRatingsSummaryModel;

  factory UserRatingsSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$UserRatingsSummaryModelFromJson(json);
}
