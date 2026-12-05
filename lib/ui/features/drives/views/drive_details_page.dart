import 'dart:math' as math;

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../view_models/drive_schedule_labels.dart';
import 'drive_details_body.dart';
import 'drive_willingness_button.dart';
import 'view_location_button.dart';

/// Full-screen schedule, venue, preparation checklist, and willingness action.
final class DriveDetailsPage extends StatelessWidget {
  const DriveDetailsPage({
    super.key,
    required this.drive,
    required this.repository,
  });

  final BloodDrive drive;
  final DonorRepository repository;

  static void show(
    BuildContext context, {
    required BloodDrive drive,
    required DonorRepository repository,
  }) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) =>
            DriveDetailsPage(drive: drive, repository: repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: repository,
      builder: (context, child) {
        final current = repository.getBloodDrives().firstWhere(
          (entry) => entry.id == drive.id,
          orElse: () => drive,
        );
        return DriveWillingnessButton(
          drive: current,
          repository: repository,
          builder: (context, button, toolbarButton) => _DriveDetailsScaffold(
            drive: current,
            repository: repository,
            willingnessButton: button,
            willingnessToolbarButton: toolbarButton,
          ),
        );
      },
    );
  }
}

final class _DriveDetailsScaffold extends StatelessWidget {
  const _DriveDetailsScaffold({
    required this.drive,
    required this.repository,
    required this.willingnessButton,
    required this.willingnessToolbarButton,
  });

  final BloodDrive drive;
  final DonorRepository repository;
  final Widget willingnessButton;
  final Widget willingnessToolbarButton;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final background = theme.colorScheme.surfaceContainerLowest;
    final appBarTheme = theme.appBarTheme;
    const medium = M3EAppBarVariant.mediumFlexible;
    final metrics = appBarTheme.metrics(M3EAppBarDensity.regular);
    final viewport = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    final titleWidth = math.max(
      0.0,
      viewport.width - padding.horizontal - 2 * metrics.titleInset,
    );
    final titleHeight = _textHeight(
      context,
      drive.venue,
      appBarTheme.titleStyle(
        theme.typeScale,
        collapsed: false,
        variant: medium,
      ),
      titleWidth,
    );
    final height = math.max(
      metrics.expandedHeight(medium, hasSubtitle: false),
      appBarTheme.flexibleTopPadding +
          appBarTheme.actionRowHeight +
          titleHeight +
          metrics.flexibleBottomPadding,
    );
    final showTitleInBar = height <= (viewport.height - padding.vertical) / 2;
    final appBar = M3EAppBar.top(
      variant: showTitleInBar ? medium : M3EAppBarVariant.small,
      toolbarHeight: showTitleInBar ? height : metrics.smallHeight,
      backgroundColor: background,
      leading: const BackButton(),
      titleText: showTitleInBar ? drive.venue : null,
      actions: [
        willingnessToolbarButton,
        ViewLocationButton.icon(drive: drive),
      ],
    );
    return Scaffold(
      backgroundColor: background,
      appBar: PreferredSize(
        preferredSize: appBar.preferredSize,
        child: SafeArea(
          top: false,
          bottom: false,
          // Keep the measured multiline header expanded while details scroll.
          child: PrimaryScrollController.none(
            child: ScrollNotificationObserver(child: appBar),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: DriveDetailsBody(
              drive: drive,
              repository: repository,
              schedule: DriveScheduleLabels.fromDrive(drive),
              willingnessButton: willingnessButton,
              showVenueHeading: !showTitleInBar,
            ),
          ),
        ),
      ),
    );
  }

  double _textHeight(
    BuildContext context,
    String text,
    TextStyle style,
    double width,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: MediaQuery.boldTextOf(context)
            ? style.copyWith(fontWeight: FontWeight.bold)
            : style,
      ),
      locale: Localizations.maybeLocaleOf(context),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: width);
    final height = painter.height.ceilToDouble();
    painter.dispose();
    return height;
  }
}
