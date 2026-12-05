import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

/// A drive's own cover photo (B187), as wide as its card or page, in the 16:9 the web asks hosts for.
///
/// A photo that cannot load leaves a quiet tinted block with an icon, never a broken-image mark.
final class DriveCover extends StatelessWidget {
  const DriveCover({super.key, required this.url, required this.venue});

  final String url;
  final String venue;

  @override
  Widget build(BuildContext context) {
    final colors = M3ETheme.of(context).colorScheme;
    final label = AppLocalizations.of(context)!.driveCoverLabel(venue);
    final placeholder = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Symbols.photo_rounded,
          size: 40,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
    return Semantics(
      image: true,
      label: label,
      child: ExcludeSemantics(
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.network(
            url,
            fit: BoxFit.cover,
            webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
            // Shown while the photo loads and if it never does.
            frameBuilder: (_, child, frame, wasSynchronouslyLoaded) =>
                wasSynchronouslyLoaded || frame != null ? child : placeholder,
            errorBuilder: (_, _, _) => placeholder,
          ),
        ),
      ),
    );
  }
}
