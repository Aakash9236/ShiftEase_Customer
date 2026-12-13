/// Structured representation of a field validation error returned by the backend Zod middleware (HTTP 422).
class ValidationIssue {
  const ValidationIssue({
    required this.field,
    required this.message,
  });

  final String field;
  final String message;

  factory ValidationIssue.fromJson(Map<String, dynamic> json) {
    return ValidationIssue(
      field: (json['field'] ?? '').toString(),
      message: (json['message'] ?? 'Invalid value').toString(),
    );
  }
}

/// Typed domain/network exception taxonomy aligned with backend `AppError` & Dio failures.
sealed class AppException implements Exception {
  const AppException(
    this.message, {
    this.statusCode,
    this.code,
    this.issues = const [],
  });

  final String message;
  final int? statusCode;
  final String? code;
  final List<ValidationIssue> issues;

  bool get isAuthFailure => this is UnauthorizedException || this is SessionExpiredException;
  bool get isRetryable =>
      this is NetworkException || this is TimeoutException || this is ServerException;

  @override
  String toString() => message;
}

final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Unable to connect. Please check your internet connection.',
  ]) : super(code: 'NETWORK_ERROR');
}

final class TimeoutException extends AppException {
  const TimeoutException([
    super.message = 'The request timed out. Please try again.',
  ]) : super(code: 'TIMEOUT');
}

final class BadRequestException extends AppException {
  const BadRequestException(super.message, {super.code}) : super(statusCode: 400);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message = 'Authentication is required.',
    String? code,
  ]) : super(statusCode: 401, code: code);
}

final class SessionExpiredException extends AppException {
  const SessionExpiredException([
    super.message = 'Your session has expired. Please sign in again.',
  ]) : super(statusCode: 401, code: 'SESSION_EXPIRED');
}

final class ForbiddenException extends AppException {
  const ForbiddenException([
    super.message = 'You do not have permission to perform this action.',
  ]) : super(statusCode: 403, code: 'FORBIDDEN');
}

final class NotFoundException extends AppException {
  const NotFoundException([
    super.message = 'The requested resource was not found.',
  ]) : super(statusCode: 404, code: 'NOT_FOUND');
}

final class ConflictException extends AppException {
  const ConflictException(super.message) : super(statusCode: 409, code: 'CONFLICT');
}

final class ValidationException extends AppException {
  const ValidationException(
    super.message, {
    super.issues = const [],
  }) : super(statusCode: 422, code: 'VALIDATION_ERROR');
}

final class ServerException extends AppException {
  const ServerException([
    super.message = 'Something went wrong on our server. Please try again shortly.',
    int statusCode = 500,
  ]) : super(statusCode: statusCode, code: 'SERVER_ERROR');
}

final class UnexpectedResponseException extends AppException {
  const UnexpectedResponseException([
    super.message = 'Unexpected response format received from server.',
  ]) : super(code: 'UNEXPECTED_RESPONSE');
}
