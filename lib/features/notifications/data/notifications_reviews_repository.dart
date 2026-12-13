import 'package:customer_app/core/core.dart';

class NotificationsReviewsRepository {
  NotificationsReviewsRepository(this._client);

  final ApiClient _client;

  Future<PaginatedResult<AppNotificationModel>> listNotifications({
    int page = 1,
    int limit = 20,
  }) async {
    final env = await _client.get(
      ApiPaths.notifications,
      queryParameters: {'page': page, 'limit': limit},
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => AppNotificationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return PaginatedResult(
      items: env.data,
      meta: env.meta != null
          ? PaginationMeta.fromJson(env.meta!)
          : PaginationMeta(total: env.data.length, page: page, limit: limit, totalPages: 1),
    );
  }

  Future<void> markRead(String notificationId) async {
    await _client.patch(ApiPaths.notificationRead(notificationId), parser: (raw) => raw);
  }

  Future<void> markAllRead() async {
    await _client.patch(ApiPaths.notificationsReadAll, parser: (raw) => raw);
  }

  Future<ReviewModel> submitReview({
    required String bookingId,
    required int rating,
    String? revieweeUserId,
    String? reviewTitle,
    String? comment,
    List<String> tags = const [],
  }) async {
    final env = await _client.post(
      ApiPaths.reviews,
      data: {
        'bookingId': bookingId,
        'rating': rating,
        'revieweeUserId': ?revieweeUserId,
        if (reviewTitle != null && reviewTitle.trim().isNotEmpty)
          'reviewTitle': reviewTitle.trim(),
        if (comment != null && comment.trim().isNotEmpty) 'comment': comment.trim(),
        if (tags.isNotEmpty) 'tags': tags,
        'isPublic': true,
      },
      parser: (raw) => ReviewModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<ReviewModel>> getBookingReviews(String bookingId) async {
    final env = await _client.get(
      ApiPaths.reviewsForBooking(bookingId),
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => ReviewModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<UserRatingsSummaryModel> getUserRatings(String userId) async {
    final env = await _client.get(
      ApiPaths.reviewsForUser(userId),
      parser: (raw) => UserRatingsSummaryModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }
}
