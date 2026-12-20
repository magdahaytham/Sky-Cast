import 'package:dio/dio.dart';

class AppException implements Exception {
  const AppException(this.message);

  factory AppException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return const AppException(
          'No internet connection. Check your network and try again.',
        );
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException(
          'The request timed out. Your connection seems too slow.',
        );
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        return AppException(
          'Server error${code == null ? '' : ' ($code)'}. Please try again later.',
        );
      case DioExceptionType.badCertificate:
        return const AppException('Secure connection failed.');
      case DioExceptionType.cancel:
        return const AppException('The request was cancelled.');
      case DioExceptionType.unknown:
      default:
        return const AppException('Something went wrong. Please try again.');
    }
  }

  final String message;

  @override
  String toString() => message;
}

String errorMessage(Object error) =>
    error is AppException ? error.message : 'Something unexpected happened.';
