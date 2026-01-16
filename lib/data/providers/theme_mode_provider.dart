import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:view_email/data/enums/display_mode.dart';
import 'package:view_email/helpers/user_storage_helper.dart';

final themeModeProvider =
    StateNotifierProvider<_ThemeModeNotifier, _ThemeModeState>(
  (ref) => _ThemeModeNotifier(
    ref: ref,
  ),
);

class _ThemeModeNotifier extends StateNotifier<_ThemeModeState> {
  Ref ref;

  _ThemeModeNotifier({
    required this.ref,
  }) : super(const _ThemeModeState());

  Future<void> init() async {
    state = await state.init();
  }

  Future<void> setThemeMode({required DisplayMode mode}) async {
    await UserStorageHelper.setThemeMode(mode.getStringFromDisplayMode);

    state = state.copyWith(
      displayMode: mode,
    );
  }
}

@immutable
class _ThemeModeState {
  final ThemeMode themeMode;
  final DisplayMode displayMode;

  const _ThemeModeState({
    this.themeMode = ThemeMode.system,
    this.displayMode = DisplayMode.system,
  });

  bool get isDarkMode {
    var brightness =
        SchedulerBinding.instance.platformDispatcher.platformBrightness;
    bool isSystemDarkMode = brightness == Brightness.dark;

    if (displayMode == DisplayMode.system) {
      return isSystemDarkMode;
    }
    return displayMode.getStringFromDisplayMode.toLowerCase() ==
        ThemeMode.dark.name;
  }

  ThemeMode convertStringToThemeMode(String themeModeName) {
    ThemeMode themeMode;
    if (themeModeName == ThemeMode.system.name) {
      themeMode = ThemeMode.system;
    } else if (themeModeName == ThemeMode.dark.name) {
      themeMode = ThemeMode.dark;
    } else {
      themeMode = ThemeMode.light;
    }
    return themeMode;
  }

  _ThemeModeState copyWith({
    ThemeMode? themeMode,
    DisplayMode? displayMode,
  }) =>
      _ThemeModeState(
        themeMode: themeMode ?? this.themeMode,
        displayMode: displayMode ?? this.displayMode,
      );

  Future<_ThemeModeState> init() async {
    // Determine system dark mode setting
    bool isSystemDarkMode =
        SchedulerBinding.instance.platformDispatcher.platformBrightness ==
            Brightness.dark;

    // Retrieve stored theme mode
    final themeModeName = await UserStorageHelper.themeMode;

    if (themeModeName == null) {
      return _createThemeModeState(
        isSystemDarkMode ? ThemeMode.dark : ThemeMode.light,
      );
    }
    // Parse stored theme mode
    DisplayMode displayMode = themeModeName.getDisplayModeFromString;

    if (displayMode == DisplayMode.system) {
      return _handleSystemDisplayMode(isSystemDarkMode, displayMode);
    }

    return _handleSpecificDisplayMode(displayMode);
  }

  Future<_ThemeModeState> _handleSystemDisplayMode(
    bool isSystemDarkMode,
    DisplayMode displayMode,
  ) async {
    ThemeMode themeMode = isSystemDarkMode ? ThemeMode.dark : ThemeMode.light;

    await UserStorageHelper.setThemeMode(
      displayMode.getStringFromDisplayMode,
    );

    return _createThemeModeState(themeMode, displayMode);
  }

  Future<_ThemeModeState> _handleSpecificDisplayMode(
    DisplayMode displayMode,
  ) async {
    ThemeMode themeMode =
        displayMode == DisplayMode.dark ? ThemeMode.dark : ThemeMode.light;

    await UserStorageHelper.setThemeMode(
      displayMode.getStringFromDisplayMode,
    );

    return _createThemeModeState(themeMode, displayMode);
  }

  _ThemeModeState _createThemeModeState(
    ThemeMode themeMode, [
    DisplayMode? displayMode,
  ]) {
    return _ThemeModeState(
      themeMode: themeMode,
      displayMode: displayMode ?? DisplayMode.system,
    );
  }
}
