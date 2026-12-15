import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

extension L10nContext on BuildContext {
  /// Translates [key] and subscribes the widget to locale changes, so the UI
  /// refreshes instantly when the language is switched.
  String t(String key, {List<String>? args}) {
    Localizations.localeOf(this); // Registers the dependency on the locale.
    return key.tr(args: args);
  }
}
