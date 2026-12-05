import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../domain/models/visit_history.dart';

/// Ready-to-render visit wording; clinical status and instructions stay server-owned.
@immutable
class VisitPresentation {
  const VisitPresentation({
    required this.status,
    required this.waitingFor,
    required this.facility,
    required this.source,
    required this.instruction,
    required this.checkedInDate,
    required this.stages,
  });

  factory VisitPresentation.from(CurrentVisit visit, String locale) =>
      VisitPresentation(
        status: visit.statusLabel,
        waitingFor: visit.waitingFor,
        facility: visit.facilityName,
        source: visit.source,
        instruction: visit.instruction,
        checkedInDate: DateFormat.yMMMd(locale)
            .formatOrmoc(visit.startedAt),
        stages: List.unmodifiable(
          visit.stages.map(
            (stage) => VisitStagePresentation(
              description: stage.description,
              recordedAt: DateFormat.yMMMd(locale)
                  .add_jm()
                  .formatOrmoc(stage.occurredAt),
            ),
          ),
        ),
      );

  final String status;
  final String? waitingFor;
  final String facility;
  final String source;
  final String instruction;
  final String checkedInDate;
  final List<VisitStagePresentation> stages;
}

/// One server-recorded event, formatted at the presentation boundary.
@immutable
class VisitStagePresentation {
  const VisitStagePresentation({
    required this.description,
    required this.recordedAt,
  });

  final String description;
  final String recordedAt;
}
