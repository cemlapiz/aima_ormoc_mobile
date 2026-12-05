import 'dart:io';

import 'package:aima_ormoc_mobile/core/ormoc_time.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

void main() {
  group('Ormoc time (B141)', () {
    // What the server sends is a moment with its offset; the screens show it on Ormoc's clock (Asia/Manila, UTC+8, no
    // daylight saving), whatever zone the phone is set to or the server is hosted in.
    test('a moment from the server reads as Ormoc\'s clock', () {
      final fromOffset = DateTime.parse('2026-11-15T20:49:00+08:00');
      final fromUtc = DateTime.parse('2026-11-15T12:49:00.000000Z');

      for (final moment in [fromOffset, fromUtc]) {
        expect(DateFormat('h:mm a').formatOrmoc(moment), '8:49 PM');
        expect(DateFormat('MMM d, yyyy').formatOrmoc(moment), 'Nov 15, 2026');
      }
    });

    test('a time written in another zone is shown in Ormoc\'s, so a server hosted elsewhere reads the same', () {
      // The same moment as seen from Sydney (UTC+11 in November) and from UTC.
      final sydney = DateTime.parse('2026-11-15T23:49:00+11:00');
      final utc = DateTime.parse('2026-11-15T12:49:00Z');

      expect(DateFormat('h:mm a').formatOrmoc(sydney), '8:49 PM');
      expect(ormocClock(sydney), ormocClock(utc));
    });

    test('it is the same whether the moment is held as UTC or as the phone\'s own time', () {
      final utc = DateTime.utc(2026, 11, 15, 12, 49);

      expect(ormocClock(utc.toLocal()), ormocClock(utc));
      expect(ormocClock(utc).hour, 20);
      expect(ormocClock(utc).minute, 49);
    });

    test('the date is Ormoc\'s: a morning donation is on its own day, not the day before', () {
      // 7:30 AM on 15 November in Manila is 11:30 PM on the 14th in UTC.
      final morning = DateTime.parse('2026-11-14T23:30:00Z');

      expect(
        DateFormat('MMM d, yyyy h:mm a').formatOrmoc(morning),
        'Nov 15, 2026 7:30 AM',
      );
    });

    test('the year is Ormoc\'s too, so the history filter groups a New Year\'s morning with the new year', () {
      final newYear = DateTime.parse('2025-12-31T16:30:00Z');

      expect(ormocClock(newYear).year, 2026);
      expect(ormocClock(newYear).month, 1);
      expect(ormocClock(newYear).day, 1);
    });
  });

  group('Every screen shows a server moment on Ormoc\'s clock (B141)', () {
    // The fields that hold a moment the server sent. Printing one with a plain format() shows UTC (or the phone's zone),
    // which is how a notification came to read eight hours behind. A new screen that does it again fails here.
    final moment = RegExp(
      r'\.format\([^)]*\b(startDate|endDate|createdAt|publishedAt|occurredAt|donationDate|startedAt|lastUsed|until)\b',
    );

    test('none prints one without formatOrmoc', () {
      final offenders = <String>[];
      for (final file in Directory('lib/ui').listSync(recursive: true)) {
        if (file is! File || !file.path.endsWith('.dart')) continue;
        final lines = file.readAsLinesSync();
        for (var i = 0; i < lines.length; i++) {
          final line = lines[i];
          if (line.trimLeft().startsWith('//')) continue;
          if (moment.hasMatch(line)) {
            offenders.add('${file.path}:${i + 1}: ${line.trim()}');
          }
        }
      }

      expect(offenders, isEmpty);
    });
  });
}
