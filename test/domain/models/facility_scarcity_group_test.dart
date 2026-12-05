import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:flutter_test/flutter_test.dart';

FacilityScarcityItem _item(
  String label,
  String text,
  ScarcityUrgency urgency,
) => FacilityScarcityItem(label: label, text: text, urgency: urgency);

BloodFacility _facility({
  required List<FacilityScarcityItem> scarcities,
  List<FacilityScarcityGroup>? groups,
}) => BloodFacility(
  id: 'f',
  name: 'Facility',
  address: '',
  contactNumber: '',
  operatingHours: '',
  distanceKm: null,
  scarcities: scarcities,
  scarcityGroups: groups,
);

void main() {
  group('The supply a card to a blood group (R5.4, B188)', () {
    final items = [
      _item('O+ — Plasma', '7 units available', ScarcityUrgency.adequate),
      _item('A+ — Platelets', '3 units available', ScarcityUrgency.adequate),
      _item(
        'O+ — Whole blood',
        'Critical low supply — 1 unit left',
        ScarcityUrgency.critical,
      ),
    ];

    test('groups the flat entries by blood group, in the order they come', () {
      final groups = FacilityScarcityGroup.fromItems(items);

      expect(groups.map((g) => g.bloodGroup), ['O+', 'A+']);
      expect(groups.first.lines.map((l) => l.component), [
        'Whole blood',
        'Plasma',
      ]);
    });

    test('puts the critical components first and calls the group critical when any is', () {
      final groups = FacilityScarcityGroup.fromItems(items);

      expect(groups.first.urgency, ScarcityUrgency.critical);
      expect(groups.first.lines.map((l) => l.isCritical), [true, false]);
      expect(groups.last.urgency, ScarcityUrgency.adequate);
    });

    test('reads the units out of the wording, one and none included', () {
      final groups = FacilityScarcityGroup.fromItems([
        _item(
          'B+ — Whole blood',
          'Critical low supply — 0 units left',
          ScarcityUrgency.critical,
        ),
        _item('B+ — Plasma', '1 unit available', ScarcityUrgency.adequate),
      ]);

      expect(groups.single.lines.map((l) => l.units), [0, 1]);
    });

    test('uses the server\'s groups when there are some, and groups the flat entries otherwise', () {
      const served = FacilityScarcityGroup(
        bloodGroup: 'AB-',
        urgency: ScarcityUrgency.adequate,
        lines: [
          FacilityScarcityLine(
            component: 'Plasma',
            units: 9,
            text: '9 units available',
            urgency: ScarcityUrgency.adequate,
          ),
        ],
      );

      expect(
        _facility(
          scarcities: items,
          groups: [served],
        ).scarcityGroups.single.bloodGroup,
        'AB-',
      );
      expect(
        _facility(scarcities: items).scarcityGroups.map((g) => g.bloodGroup),
        ['O+', 'A+'],
      );
    });
  });
}
