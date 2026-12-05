import 'package:intl/intl.dart';

/// Ormoc's clock is Asia/Manila: UTC+8, with no daylight saving since 1978, so a fixed offset is exact.
const ormocUtcOffset = Duration(hours: 8);

/// The wall clock in Ormoc at [instant], as a [DateTime] whose fields (hour, day, month, year) read that clock.
///
/// Every time the app shows is on Ormoc's clock, whatever zone the phone is set to and wherever the server is hosted
/// (owner, 2026-11-16: the system's scope is Ormoc). The server sends a moment with its offset, which Dart reads as UTC; a
/// plain `DateFormat.format` of it prints UTC, eight hours behind Ormoc, which is how a notification came to show the wrong
/// time (B141).
///
/// This is for showing only. Its result is not a real moment: compare, subtract and sort the moments themselves, and
/// shift one of them with this only to print it or to read its Ormoc day, month or year.
DateTime ormocClock(DateTime instant) => instant.toUtc().add(ormocUtcOffset);

/// Showing a moment on Ormoc's clock.
extension OrmocDateFormat on DateFormat {
  /// [instant] formatted as Ormoc's wall clock reads it.
  String formatOrmoc(DateTime instant) => format(ormocClock(instant));
}
