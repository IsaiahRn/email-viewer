import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../helpers/shared_preferences_helper.dart';
import '../enums/available_language.dart';

class _LanguageProviderState {
  final AvailableLanguage language;

  _LanguageProviderState({this.language = AvailableLanguage.english});

  Future<_LanguageProviderState> setLanguage({
    required AvailableLanguage newLanguage,
  }) async {
    SharedPreferencesHelper sharedPreferencesHelper = SharedPreferencesHelper();
    sharedPreferencesHelper.setLanguage(newLanguage.getStringFromLanguage);
    return _LanguageProviderState(language: newLanguage);
  }
}

class _LanguageProviderNotifier extends StateNotifier<_LanguageProviderState> {
  _LanguageProviderNotifier() : super(_LanguageProviderState());

  Future<void> init(AvailableLanguage? authLanguage) async {
    SharedPreferencesHelper sharedPreferencesHelper = SharedPreferencesHelper();
    AvailableLanguage language = authLanguage ??
        (await sharedPreferencesHelper.currentLanguage).getLanguageFromString;
    if (authLanguage != null) {
      sharedPreferencesHelper.setLanguage(authLanguage.getStringFromLanguage);
    }

    state = _LanguageProviderState(language: language);
  }

  Future<void> setLanguage({
    required AvailableLanguage language,
    String? customerId,
  }) async {
    state = await state.setLanguage(newLanguage: language);
  }
}

final languageProvider =
    StateNotifierProvider<_LanguageProviderNotifier, _LanguageProviderState>(
  (ref) {
    AvailableLanguage? authLanguage;

    return _LanguageProviderNotifier()..init(authLanguage);
  },
);
