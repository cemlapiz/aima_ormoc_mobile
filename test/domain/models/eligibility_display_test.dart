import 'package:aima_ormoc_mobile/domain/models/donor_session.dart';
import 'package:aima_ormoc_mobile/domain/models/eligibility_display.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 11, 5, 9);
  String format(DateTime date) => '${date.year}-${date.month}-${date.day}';

  EligibilityDisplay show({String? status, DateTime? date}) =>
      EligibilityDisplay.of(
        DonorSession(
          displayName: 'Aima Donor',
          email: 'donor@example.test',
          eligibilityStatus: status,
          nextEligibleDate: date,
        ),
        now: now,
        formatDate: format,
      );

  group('EligibilityDisplay (R6.3, B110)', () {
    test('a donor past the oldest age reads Not eligible, with the server\'s own sentence (R4.1)', () {
      final display = EligibilityDisplay.of(
        const DonorSession(
          displayName: 'Aima Donor',
          email: 'donor@example.test',
          eligibilityStatus: 'age_limit',
          nextDonation: 'Over the donation age limit (65)',
        ),
        now: now,
        formatDate: format,
      );

      expect(display.headline, 'Not eligible');
      expect(display.detail, 'Over the donation age limit (65)');
      expect(display.isEligible, isFalse);
    });

    test('a donor past the interval reads Eligible, as the web home does', () {
      final display = show(
        status: 'eligible',
        date: now.subtract(const Duration(days: 3)),
      );

      expect(display.headline, 'Eligible');
      expect(display.isEligible, isTrue);
    });

    test(
      'a first-time donor reads Eligible, with screening as the line under it',
      () {
        final display = show(status: 'first_donation');

        expect(display.headline, 'Eligible');
        expect(display.detail, contains('screening required'));
        expect(display.isEligible, isTrue);
      },
    );

    test('a donor inside the interval reads Not eligible with the date', () {
      final display = show(
        status: 'waiting',
        date: now.add(const Duration(days: 12)),
      );

      expect(display.headline, 'Not eligible');
      expect(display.detail, 'Eligible again 2026-11-17.');
      expect(display.isEligible, isFalse);
    });

    test(
      'a donor deferred for good reads Not eligible, never a bare verdict',
      () {
        final display = show(status: 'deferred');

        expect(display.headline, 'Not eligible');
        expect(display.detail, 'Deferred. See your eligibility details.');
      },
    );

    test(
      'a session from before the server named the state is judged by its date',
      () {
        expect(
          show(date: now.add(const Duration(days: 5))).headline,
          'Not eligible',
        );
        expect(
          show(date: now.subtract(const Duration(days: 1))).headline,
          'Eligible',
        );
        expect(show().headline, 'Eligibility unavailable');
      },
    );
  });
}
