import 'package:material_ui/material_ui.dart' as material;
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:sonora/l10n/app_localizations.dart';

class L10n {
  static const defaultLocale = material.Locale('en');

  static const supportedLocales = [
    material.Locale('en'),
    material.Locale('uk'),
  ];

  static const localizationsDelegates = [
    AppLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    material.GlobalMaterialLocalizations.delegate,
    cupertino.GlobalCupertinoLocalizations.delegate,
  ];
}

extension L10nX on material.BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

extension ThemeModeX on material.ThemeMode {
  String label(AppLocalizations l10n) => switch (this) {
    material.ThemeMode.system => l10n.themeSystem,
    material.ThemeMode.light => l10n.themeLight,
    material.ThemeMode.dark => l10n.themeDark,
  };
}