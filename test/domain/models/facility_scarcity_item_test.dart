import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('splits the combined label and status sentences', () {
    const item = FacilityScarcityItem(
      label: 'B+ \u2014 Fresh frozen plasma',
      text: 'Critical low supply \u2014 1 units left',
      urgency: ScarcityUrgency.critical,
    );

    expect(item.bloodGroup, 'B+');
    expect(item.component, 'Fresh frozen plasma');
    expect(item.description, 'Critical low supply');
    expect(item.units, '1 units left');
  });

  test('keeps an uncombined label and count whole', () {
    const item = FacilityScarcityItem(
      label: 'Whole blood',
      text: '7 units available',
      urgency: ScarcityUrgency.adequate,
    );

    expect(item.bloodGroup, isEmpty);
    expect(item.component, 'Whole blood');
    expect(item.description, isEmpty);
    expect(item.units, '7 units available');
  });
}
