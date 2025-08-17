// Modern API response wrapper with pattern matching
import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;

sealed class ApiResponse<T> {
  const ApiResponse();
}

class ApiSuccess<T> extends ApiResponse<T> {
  final T data;
  final Map<String, String> headers;
  final int statusCode;

  const ApiSuccess({
    required this.data,
    required this.headers,
    required this.statusCode,
  });
}

class ApiError<T> extends ApiResponse<T> {
  final String message;
  final int? statusCode;
  final dynamic originalError;
  final NetworkErrorType type;

  const ApiError({
    required this.message,
    required this.type,
    this.statusCode,
    this.originalError,
  });
}

enum NetworkErrorType {
  noConnection,
  timeout,
  notFound,
  unauthorized,
  serverError,
  badRequest,
  parseError,
  unknown,
}

class ApiErrorHandler {
  static ApiError<T> handleError<T>(dynamic error, {http.Response? response}) {
    return switch (error) {
      SocketException() => ApiError<T>(
        message: 'No internet connection',
        type: NetworkErrorType.noConnection,
        originalError: error,
      ),

      TimeoutException() => ApiError<T>(
        message: 'Request timeout',
        type: NetworkErrorType.timeout,
        originalError: error,
      ),

      FormatException() => ApiError<T>(
        message: 'Invalid data format',
        type: NetworkErrorType.parseError,
        originalError: error,
      ),

      _ when response != null => switch (response.statusCode) {
        400 => ApiError<T>(
          message: 'Bad request',
          type: NetworkErrorType.badRequest,
          statusCode: response.statusCode,
        ),
        401 => ApiError<T>(
          message: 'Unauthorized',
          type: NetworkErrorType.unauthorized,
          statusCode: response.statusCode,
        ),
        404 => ApiError<T>(
          message: 'Not found',
          type: NetworkErrorType.notFound,
          statusCode: response.statusCode,
        ),
        >= 500 => ApiError<T>(
          message: 'Server error',
          type: NetworkErrorType.serverError,
          statusCode: response.statusCode,
        ),
        _ => ApiError<T>(
          message: 'HTTP ${response.statusCode}: ${response.reasonPhrase}',
          type: NetworkErrorType.unknown,
          statusCode: response.statusCode,
        ),
      },

      _ => ApiError<T>(
        message: 'Unknown error: $error',
        type: NetworkErrorType.unknown,
        originalError: error,
      ),
    };
  }
}
