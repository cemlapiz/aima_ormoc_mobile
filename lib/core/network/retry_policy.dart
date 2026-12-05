import 'dart:math';

import 'package:dio/dio.dart';

/// When and how long the app retries a failed call: exponential backoff with jitter, about 1s, 2s, then 4s, after which
/// the failure is shown (workspace rules, section 5).
///
/// Only a read is retried. A repeated write can do harm: willingness is a toggle (a retry after a lost reply would
/// withdraw it), a repeated password change would then report the old password as wrong, and a repeated sign-in sends a
/// second code and spends the sign-in limit. The web does the same: it never repeats a write, it stops a double click
/// before it happens. A 429 is never retried either, since asking again is what the server asked the app not to do.
class RetryPolicy {
  const RetryPolicy({
    this.delays = const [
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 4),
    ],
    this.jitter = 0.25,
  });

  /// No waiting and no retries, for the places that must fail at once.
  static const none = RetryPolicy(delays: []);

  /// The base wait before each retry; its length is the number of retries.
  final List<Duration> delays;

  /// How far a wait may stray from its base, as a fraction: 0.25 makes 1s anywhere from 0.75s to 1.25s, so a crowd of
  /// phones that lost the server together does not come back together.
  final double jitter;

  int get maxRetries => delays.length;

  /// The wait before retry number [retry] (0 for the first), spread by [jitter].
  Duration delayFor(int retry, Random random) {
    final base = delays[retry].inMilliseconds;
    final spread = (random.nextDouble() * 2 - 1) * jitter;
    return Duration(milliseconds: (base * (1 + spread)).round());
  }

  /// True when [error] is a read that failed for a reason that may pass: the connection could not be made or dropped,
  /// it timed out, or the server (or a proxy before it) was briefly unavailable.
  bool shouldRetry(DioException error) {
    final method = error.requestOptions.method.toUpperCase();
    if (method != 'GET' && method != 'HEAD') return false;

    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return true;
      case DioExceptionType.badResponse:
        final status = error.response?.statusCode;
        return status == 502 || status == 503 || status == 504;
      default:
        // A cancelled call, a bad certificate or an unknown fault will not pass by waiting.
        return false;
    }
  }
}
