import 'package:aima_ormoc_mobile/core/platform/link_opener.dart';
import 'package:aima_ormoc_mobile/domain/models/drive_location.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('View Location (R3.6)', () {
    test('a venue with coordinates opens at those coordinates, not a search for its name', () {
      final link = driveLocationLink('11.005900,124.607500');

      expect(link.scheme, 'https');
      expect(link.queryParameters['query'], '11.005900,124.607500');
    });

    test(
      'an address with spaces, commas and a hash survives into the link whole',
      () {
        final link = driveLocationLink('Rizal St #4, Ormoc City, Leyte');

        expect(link.queryParameters['query'], 'Rizal St #4, Ormoc City, Leyte');
        expect(isOpenableLink(link), isTrue);
      },
    );
  });

  group('links the app will open', () {
    test('a web link opens', () {
      expect(isOpenableLink(Uri.parse('https://example.test/x')), isTrue);
      expect(isOpenableLink(Uri.parse('http://example.test/x')), isTrue);
    });

    test('a phone number opens the dialer, written without the spaces and dashes it was typed with', () {
      final link = phoneLink(
        '(053) 561-4567 / 0917 123 4567'.split(' / ').first,
      );

      expect(link.scheme, 'tel');
      expect(link.path, '0535614567');
      expect(isOpenableLink(link), isTrue);
      expect(isOpenableLink(Uri(scheme: 'tel')), isFalse);
    });

    test('anything that could start something else is refused', () {
      for (final link in [
        'file:///etc/hosts',
        'intent://scan/#Intent;scheme=zxing;end',
        'sms:+639170000000',
        'javascript:alert(1)',
        'https:///no-host',
        '#section',
      ]) {
        expect(isOpenableLink(Uri.parse(link)), isFalse, reason: link);
      }
    });
  });
}
