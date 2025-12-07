import 'dart:convert';

import '../error/exceptions.dart';
import '../error/failures.dart';

class ErrorMessageUtils {
  const ErrorMessageUtils._();

  static String fromException(Object error, {String? fallback}) {
    if (error is Failure) {
      return error.message;
    }
    if (error is ServerException) {
      return error.message;
    }
    if (error is NetworkException) {
      return error.message;
    }
    if (error is CacheException) {
      return error.message;
    }
    if (error is ValidationException) {
      return error.message;
    }
    if (error is AuthenticationException) {
      return error.message;
    }
    if (error is InvalidCredentialsException) {
      return error.message;
    }
    if (error is SessionExpiredException) {
      return error.message;
    }
    if (error is PermissionException) {
      return error.message;
    }
    if (error is NotFoundException) {
      return error.message;
    }
    if (error is PasswordException) {
      return error.message;
    }
    if (error is EmployeeNotFoundException) {
      return error.message;
    }
    if (error is EmployeePermissionException) {
      return error.message;
    }
    if (error is FormatException) {
      return error.message;
    }
    final raw = error.toString();
    final lowerRaw = raw.toLowerCase();

    if (lowerRaw.contains('invalid otp')) {
      return 'Invalid OTP';
    }
    if (lowerRaw.contains('otp has expired') ||
        lowerRaw.contains('otp expired')) {
      return 'OTP has expired';
    }

    final sanitized = sanitizeRawMessage(raw);
    if (sanitized.isNotEmpty) {
      return sanitized;
    }
    return fallback ?? 'An unexpected error occurred';
  }

  static String sanitizeRawMessage(String message) {
    var sanitized = message.trim();
    if (sanitized.isEmpty) {
      return sanitized;
    }

    sanitized = _extractFromStatusBody(sanitized);
    sanitized = _extractFromJson(sanitized);

    var previous = '';
    while (sanitized != previous) {
      previous = sanitized;
      sanitized = _stripTechnicalPrefix(sanitized);
    }

    return sanitized;
  }

  static String _extractFromStatusBody(String message) {
    final bodyIndex = message.indexOf('Body:');
    if (bodyIndex == -1) {
      return message;
    }

    final bodyPart = message.substring(bodyIndex + 5).trim();
    final jsonStart = bodyPart.indexOf('{');
    final jsonEnd = bodyPart.lastIndexOf('}');
    if (jsonStart == -1 || jsonEnd == -1 || jsonEnd <= jsonStart) {
      return message;
    }

    final jsonString = bodyPart.substring(jsonStart, jsonEnd + 1);
    final extracted = _tryDecodeMessageFromJson(jsonString);
    return extracted ?? message;
  }

  static String _extractFromJson(String message) {
    if (!message.startsWith('{') || !message.endsWith('}')) {
      return message;
    }
    final extracted = _tryDecodeMessageFromJson(message);
    return extracted ?? message;
  }

  static String? _tryDecodeMessageFromJson(String jsonString) {
    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is Map<String, dynamic>) {
        final messageValue = decoded['message'];
        if (messageValue is String && messageValue.trim().isNotEmpty) {
          return messageValue.trim();
        }
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  static String _stripTechnicalPrefix(String message) {
    final colonIndex = message.indexOf(':');
    if (colonIndex == -1) {
      return message;
    }

    final prefix = message.substring(0, colonIndex).toLowerCase();
    if (_isTechnicalPrefix(prefix)) {
      final suffix = message.substring(colonIndex + 1).trim();
      if (suffix.isNotEmpty) {
        return suffix;
      }
    }
    return message;
  }

  static bool _isTechnicalPrefix(String prefix) {
    return prefix.contains('error') ||
        prefix.contains('exception') ||
        prefix.contains('failed') ||
        prefix.contains('status') ||
        prefix.contains('code');
  }
}
