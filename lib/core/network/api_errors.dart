import 'package:dio/dio.dart';

/// Shown on a 429. The server's own "Too Many Attempts." says nothing about what to do.
const tooManyAttemptsMessage =
    'Too many attempts. Please wait a minute and try again.';

/// Shown on a 409 that carries no reason of its own: the record changed elsewhere (the web, or staff) after the app read
/// it, so what the donor asked for was not applied.
const updatedElsewhereMessage =
    'This was updated elsewhere. Please refresh and try again.';

/// Shown when the call could not reach the server at all, after the retries a read gets.
const serverUnreachableMessage =
    'Unable to reach the Aima server. Check your connection and try again.';

bool isConnectionFailure(DioException error) =>
    error.type == DioExceptionType.connectionTimeout ||
    error.type == DioExceptionType.connectionError ||
    error.type == DioExceptionType.receiveTimeout;

/// The first message the server gave for each field it rejected (Laravel's `errors`), keyed by the field's name.
Map<String, String> _fieldMessages(Object? data) {
  final fields = <String, String>{};
  if (data is Map) {
    final errors = data['errors'];
    if (errors is Map) {
      for (final entry in errors.entries) {
        final value = entry.value;
        final first = value is List && value.isNotEmpty ? value.first : value;
        if (first is String && first.isNotEmpty) {
          fields[entry.key.toString()] = first;
        }
      }
    }
  }
  return fields;
}

/// The one place a failed call becomes words the donor can read, so every screen says the same thing.
///
/// In order: too many attempts (429) reads as waiting, never as a wrong answer; a rejected field's reason; the
/// server's own message, which for a 409 says what changed; a 409 with no message reads as "updated elsewhere"; no
/// connection; and last the sentence the caller chose.
String describeApiError(DioException error, {required String fallback}) {
  final status = error.response?.statusCode;
  if (status == 429) return tooManyAttemptsMessage;
  // A 5xx body can be a debug dump (SQL, stack traces), never donor-facing words.
  if (status != null && status >= 500) return fallback;

  final data = error.response?.data;
  final fields = _fieldMessages(data);
  if (fields.isNotEmpty) return fields.values.first;

  if (data is Map) {
    final message = data['message'];
    if (message is String && message.isNotEmpty) return message;
  }
  if (status == 409) return updatedElsewhereMessage;
  if (isConnectionFailure(error)) return serverUnreachableMessage;
  return fallback;
}

/// A request the server refused or that could not be made, with the reason in words the donor can read.
///
/// [fields] holds the first message for each field the server rejected (Laravel's `errors`), keyed by the field's name,
/// so a form can show "current password is wrong" under that field and "too short" under the new one.
class ApiActionException implements Exception {
  const ApiActionException(this.message, {this.fields = const {}});

  final String message;
  final Map<String, String> fields;

  /// Reads the server's answer to a refused call.
  factory ApiActionException.from(
    DioException error, {
    required String fallback,
  }) {
    final isTooManyAttempts = error.response?.statusCode == 429;
    return ApiActionException(
      describeApiError(error, fallback: fallback),
      fields: isTooManyAttempts
          ? const {}
          : _fieldMessages(error.response?.data),
    );
  }
}
