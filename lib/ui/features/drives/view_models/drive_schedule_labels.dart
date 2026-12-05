import 'package:intl/intl.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../domain/models/donor_models.dart';

/// Ready-to-render schedule values, calculated once when a card is created.
final class DriveScheduleLabels {
  const DriveScheduleLabels({
    required this.date,
    required this.time,
    required this.daysUntil,
  });

  factory DriveScheduleLabels.fromDrive(BloodDrive drive, {DateTime? now}) {
    // Every time the app shows is on Ormoc's clock (B141), so the day, the range and the countdown are Ormoc's too.
    final start = ormocClock(drive.startDate);
    final end = ormocClock(drive.endDate);
    final today = ormocClock(now ?? DateTime.now());
    final sameDay =
        start.year == end.year &&
        start.month == end.month &&
        start.day == end.day;
    final startDay = DateTime.utc(start.year, start.month, start.day);
    final currentDay = DateTime.utc(today.year, today.month, today.day);
    return DriveScheduleLabels(
      date: sameDay
          ? DateFormat.yMMMd().format(start)
          : '${DateFormat.yMMMd().format(start)} \u2013 '
                '${DateFormat.yMMMd().format(end)}',
      time:
          '${DateFormat.jm().format(start)} \u2013 '
          '${DateFormat.jm().format(end)}',
      daysUntil: startDay.difference(currentDay).inDays,
    );
  }

  final String date;
  final String time;
  final int daysUntil;
}
