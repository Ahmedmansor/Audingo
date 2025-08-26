import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:audingo/generated/l10n.dart';

abstract class Localization {
  static const localeNames = ['en', 'ar'];

  static const Locale _fallBackLocale = Locale('en');

  static ValueNotifier<Locale> locale = ValueNotifier(_fallBackLocale);

  static late LocaleKeys keys;

  static Future<void> ensureInitialized() async {

    final systemLocale = Platform.localeName;

    for (var localeName in localeNames) {
      if (systemLocale.contains(localeName)) {
        locale.value = Locale(localeName);
        break;
      }
    }
    keys = await LocaleKeys.delegate.load(locale.value);
  }

  static get delegates => [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        LocaleKeys.delegate,
      ];

  static get supportedLocales => LocaleKeys.delegate.supportedLocales;

  static Future<void> changeLocale(String newLocaleLanguageCode) async {
    final newLocale = Locale(newLocaleLanguageCode);
    keys = await LocaleKeys.delegate.load(newLocale);
    locale.value = newLocale;
  }

  static Locale? fall(
      List<Locale>? locales, Iterable<Locale> supportedLocales) {
    // Your custom logic to choose the best locale
    for (final locale in locales!) {
      if (supportedLocales.contains(locale)) {
        return locale;
      }
    }
    // If no match is found, return the first supported locale
    return supportedLocales.first;
  }

  static String get localeIcon =>
      'assets/icons/svg/ic_${locale.value.languageCode}.svg';
}
