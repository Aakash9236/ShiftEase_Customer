/// Generic pagination metadata matching backend `meta` payload.
class PaginationMeta {
  const PaginationMeta({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
    this.unreadCount,
  });

  final int total;
  final int page;
  final int limit;
  final int totalPages;
  final int? unreadCount;

  bool get hasNextPage => page < totalPages;

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      total: (json['total'] as num?)?.toInt() ?? 0,
      page: (json['page'] as num?)?.toInt() ?? 1,
      limit: (json['limit'] as num?)?.toInt() ?? 20,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
      unreadCount: (json['unreadCount'] as num?)?.toInt(),
    );
  }
}

/// Paginated list wrapper pairing decoded items with `PaginationMeta`.
class PaginatedResult<T> {
  const PaginatedResult({
    required this.items,
    required this.meta,
  });

  final List<T> items;
  final PaginationMeta meta;
}

/// Standard API response envelope `{ success, message, data, meta, timestamp }`.
class ApiEnvelope<T> {
  const ApiEnvelope({
    required this.success,
    required this.message,
    required this.data,
    this.meta,
    this.timestamp,
  });

  final bool success;
  final String message;
  final T data;
  final Map<String, dynamic>? meta;
  final String? timestamp;

  static ApiEnvelope<T> fromJson<T>(
    Map<String, dynamic> json,
    T Function(Object? raw) parser,
  ) {
    return ApiEnvelope<T>(
      success: json['success'] as bool? ?? false,
      message: (json['message'] ?? '').toString(),
      data: parser(json['data']),
      meta: json['meta'] is Map<String, dynamic>
          ? json['meta'] as Map<String, dynamic>
          : null,
      timestamp: json['timestamp']?.toString(),
    );
  }
}
