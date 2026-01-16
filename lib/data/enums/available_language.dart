import 'package:flutter/material.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:view_email/generated/l10n.dart';

enum AvailableLanguage {
  @JsonValue('ENGLISH')
  english,

  @JsonValue('KINYARWANDA')
  kinyarwanda,

  @JsonValue('FRENCH')
  french,
}

extension LanguageFromLocale on Locale {
  AvailableLanguage get getLanguageFromLocale {
    String languageCode = toString();
    switch (languageCode) {
      case 'en':
        return AvailableLanguage.english;
      case 'fr':
        return AvailableLanguage.french;
      case 'rw':
        return AvailableLanguage.kinyarwanda;
      default:
        return AvailableLanguage.english;
    }
  }
}

extension StringFromLanguage on AvailableLanguage {
  String get getStringFromLanguage {
    switch (this) {
      case AvailableLanguage.english:
        return 'ENGLISH';
      case AvailableLanguage.french:
        return 'FRENCH';
      case AvailableLanguage.kinyarwanda:
        return 'KINYARWANDA';
    }
  }
}

extension LanguageFromString on String {
  AvailableLanguage get getLanguageFromString {
    switch (this) {
      case 'ENGLISH':
        return AvailableLanguage.english;
      case 'FRENCH':
        return AvailableLanguage.french;
      case 'KINYARWANDA':
        return AvailableLanguage.kinyarwanda;
      default:
        return AvailableLanguage.english;
    }
  }
}

extension LocaleFromLanguage on AvailableLanguage {
  Locale get localeFromLanguage {
    switch (this) {
      case AvailableLanguage.english:
        return const Locale('en');
      case AvailableLanguage.kinyarwanda:
        return const Locale('rw');
      case AvailableLanguage.french:
        return const Locale('fr');
    }
  }

  String get localeCodeFromLanguage {
    switch (this) {
      case AvailableLanguage.english:
        return 'en';
      case AvailableLanguage.kinyarwanda:
        return 'rw';
      case AvailableLanguage.french:
        return 'fr';
    }
  }

  String get label {
    switch (this) {
      case AvailableLanguage.english:
        return Strings.current.english;
      case AvailableLanguage.kinyarwanda:
        return Strings.current.kinyarwanda;
      case AvailableLanguage.french:
        return Strings.current.french;
    }
  }
}
