import 'package:flutter/widget_previews.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/donor_models.dart';
import '../view_models/visit_presentation.dart';
import 'facility_preview_card.dart';
import 'home_component_previews.dart';
import 'home_header_background.dart';
import 'visit_in_progress_panel.dart';

// Preview-only snapshots. The app continues to obtain both cards from the API.
const _facility = BloodFacility(
  id: 'prc-ormoc-city',
  name: 'PRC Ormoc City Chapter',
  address: 'San Pablo St, Ormoc City, Leyte',
  contactNumber: '',
  operatingHours: '8:00 AM – 6:00 PM',
  distanceKm: null,
  scarcities: [],
);

const _visit = VisitPresentation(
  status: 'Visit in progress',
  waitingFor: 'interview',
  facility: 'PRC Ormoc City Chapter',
  source: 'Facility visit',
  instruction: 'Please wait for staff to call you for your interview.',
  checkedInDate: 'Nov 15, 2026',
  stages: [
    VisitStagePresentation(
      description: 'Checked in at the facility',
      recordedAt: 'Nov 15, 2026, 9:00 AM',
    ),
  ],
);

@Preview(
  name: 'Facility · compact',
  group: 'Home cards',
  size: Size(320, 640),
  wrapper: homePreviewLight,
)
@Preview(
  name: 'Facility · dark',
  group: 'Home cards',
  size: Size(390, 700),
  wrapper: homePreviewDark,
)
@Preview(
  name: 'Facility · large text',
  group: 'Home cards',
  size: Size(320, 1000),
  textScaleFactor: 2,
  wrapper: homePreviewLight,
)
Widget facilityCardPreview() =>
    FacilityPreviewCard(facility: _facility, onOpen: (_) {});

@Preview(
  name: 'Active visit · compact',
  group: 'Home cards',
  size: Size(320, 1000),
  wrapper: homePreviewLight,
)
@Preview(
  name: 'Active visit · dark',
  group: 'Home cards',
  size: Size(390, 1000),
  wrapper: homePreviewDark,
)
@Preview(
  name: 'Active visit · large text',
  group: 'Home cards',
  size: Size(320, 1500),
  textScaleFactor: 2,
  wrapper: homePreviewLight,
)
Widget activeVisitCardPreview() =>
    const HomeHeaderBackground(child: VisitInProgressPanel(visit: _visit));
