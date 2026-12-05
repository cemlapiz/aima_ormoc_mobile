import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// The localizations Flutter's own Material widgets look up (the labels of a text field's selection menu, a date picker,
/// a tooltip). The app's expressive wrapper provides none of them, so a plain Flutter `TextField` under it fails to build
/// ("No MaterialLocalizations found"): in a release build that shows as grey boxes where the field should be, which is
/// how the verification code boxes broke. Giving them here, once, keeps every Flutter widget working, so a screen does not
/// have to remember to use only the expressive ones.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates =
    GlobalMaterialLocalizations.delegates;
