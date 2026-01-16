// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Strings {
  Strings();

  static Strings? _current;

  static Strings get current {
    assert(
      _current != null,
      'No instance of Strings was loaded. Try to initialize the Strings delegate before accessing Strings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Strings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Strings();
      Strings._current = instance;

      return instance;
    });
  }

  static Strings of(BuildContext context) {
    final instance = Strings.maybeOf(context);
    assert(
      instance != null,
      'No instance of Strings present in the widget tree. Did you add Strings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static Strings? maybeOf(BuildContext context) {
    return Localizations.of<Strings>(context, Strings);
  }

  /// `View Email`
  String get appTitle {
    return Intl.message('View Email', name: 'appTitle', desc: '', args: []);
  }

  /// `Sender`
  String get sender {
    return Intl.message('Sender', name: 'sender', desc: '', args: []);
  }

  /// `Subject`
  String get subject {
    return Intl.message('Subject', name: 'subject', desc: '', args: []);
  }

  /// `Body`
  String get body {
    return Intl.message('Body', name: 'body', desc: '', args: []);
  }

  /// `Attachment`
  String get attachment {
    return Intl.message('Attachment', name: 'attachment', desc: '', args: []);
  }

  /// `Verified`
  String get verified {
    return Intl.message('Verified', name: 'verified', desc: '', args: []);
  }

  /// `Verification Failed`
  String get verificationFailed {
    return Intl.message(
      'Verification Failed',
      name: 'verificationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Loading email…`
  String get loading {
    return Intl.message('Loading email…', name: 'loading', desc: '', args: []);
  }

  /// `Something went wrong`
  String get errorTitle {
    return Intl.message(
      'Something went wrong',
      name: 'errorTitle',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Kinyarwanda`
  String get kinyarwanda {
    return Intl.message('Kinyarwanda', name: 'kinyarwanda', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Français`
  String get french {
    return Intl.message('Français', name: 'french', desc: '', args: []);
  }

  /// `Dark mode`
  String get display_mode_dark {
    return Intl.message(
      'Dark mode',
      name: 'display_mode_dark',
      desc: '',
      args: [],
    );
  }

  /// `Light mode`
  String get display_mode_light {
    return Intl.message(
      'Light mode',
      name: 'display_mode_light',
      desc: '',
      args: [],
    );
  }

  /// `System settings mode`
  String get display_mode_system {
    return Intl.message(
      'System settings mode',
      name: 'display_mode_system',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load or decode the email. Please try again.`
  String get errorBody {
    return Intl.message(
      'Unable to load or decode the email. Please try again.',
      name: 'errorBody',
      desc: '',
      args: [],
    );
  }

  /// `Image decode error`
  String get imageDecodeError {
    return Intl.message(
      'Image decode error',
      name: 'imageDecodeError',
      desc: '',
      args: [],
    );
  }

  /// `Attachment failed verification and was not displayed.`
  String get attachmentHidden {
    return Intl.message(
      'Attachment failed verification and was not displayed.',
      name: 'attachmentHidden',
      desc: '',
      args: [],
    );
  }

  /// `Inbox`
  String get inbox {
    return Intl.message('Inbox', name: 'inbox', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Strings> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'rw'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Strings> load(Locale locale) => Strings.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
