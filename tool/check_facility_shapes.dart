import 'package:flutter/widgets.dart';

import 'package:aima_ormoc_mobile/theme/home_card_theme.dart';

/// Run manually with `flutter run -d chrome -t tool/check_facility_shapes.dart`.
void main() {
  const expected = {
    'gatchalian-medical-center': 'cookie9Sided',
    'Gatchalian Medical Center': 'cookie9Sided',
    'ospa-fmc': 'clover4Leaf',
    'OSPA - FMC': 'clover4Leaf',
    'prc-ormoc-city': 'square',
    'PRC Ormoc City': 'square',
    'new-clinic': 'clover4Leaf',
    'another-facility': 'cookie9Sided',
    'blood-center-2026': 'square',
  };
  for (final theme in [HomeCardTheme.light, HomeCardTheme.dark]) {
    for (final entries in [
      expected.entries,
      expected.entries.toList().reversed,
    ]) {
      for (final entry in entries) {
        if (theme.facilityShape(entry.key).name != entry.value) {
          throw StateError('Unexpected shape for ${entry.key}');
        }
      }
    }
  }
  debugPrint('Facility shape checks passed.');
  runApp(
    const Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: Text('Facility shape checks passed.')),
    ),
  );
}
