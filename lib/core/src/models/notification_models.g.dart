// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppNotificationModelImpl _$$AppNotificationModelImplFromJson(
  Map<String, dynamic> json,
) => _$AppNotificationModelImpl(
  id: json['id'] as String,
  bookingId: json['bookingId'] as String?,
  title: json['title'] as String,
  message: json['message'] as String,
  notificationType: json['notificationType'] as String,
  channel: json['channel'] as String? ?? 'IN_APP',
  payload: json['payload'] as Map<String, dynamic>?,
  isRead: json['isRead'] as bool? ?? false,
  readAt: json['readAt'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$$AppNotificationModelImplToJson(
  _$AppNotificationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'bookingId': instance.bookingId,
  'title': instance.title,
  'message': instance.message,
  'notificationType': instance.notificationType,
  'channel': instance.channel,
  'payload': instance.payload,
  'isRead': instance.isRead,
  'readAt': instance.readAt,
  'createdAt': instance.createdAt,
};

_$ReviewModelImpl _$$ReviewModelImplFromJson(Map<String, dynamic> json) =>
    _$ReviewModelImpl(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      reviewerUserId: json['reviewerUserId'] as String?,
      revieweeUserId: json['revieweeUserId'] as String?,
      rating: (json['rating'] as num).toInt(),
      reviewTitle: json['reviewTitle'] as String?,
      comment: json['comment'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      isPublic: json['isPublic'] as bool? ?? true,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$$ReviewModelImplToJson(_$ReviewModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'reviewerUserId': instance.reviewerUserId,
      'revieweeUserId': instance.revieweeUserId,
      'rating': instance.rating,
      'reviewTitle': instance.reviewTitle,
      'comment': instance.comment,
      'tags': instance.tags,
      'isPublic': instance.isPublic,
      'createdAt': instance.createdAt,
    };

_$UserRatingsSummaryModelImpl _$$UserRatingsSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$UserRatingsSummaryModelImpl(
  userId: json['userId'] as String,
  averageRating: json['averageRating'] == null
      ? 0
      : _toDouble(json['averageRating']),
  totalReviews: (json['totalReviews'] as num?)?.toInt() ?? 0,
  reviews:
      (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReviewModel>[],
);

Map<String, dynamic> _$$UserRatingsSummaryModelImplToJson(
  _$UserRatingsSummaryModelImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'averageRating': instance.averageRating,
  'totalReviews': instance.totalReviews,
  'reviews': instance.reviews,
};
