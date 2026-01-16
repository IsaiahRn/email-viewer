import 'package:view_email/generated/l10n.dart';
import 'package:json_annotation/json_annotation.dart';

enum DisplayMode {
  @JsonValue('DARK')
  dark,

  @JsonValue('LIGHT')
  light,

  @JsonValue('SYSTEM')
  system,
}

extension DisplayModeFromString on String {
  DisplayMode get getDisplayModeFromString {
    switch (this) {
      case 'DARK':
        return DisplayMode.dark;
      case 'LIGHT':
        return DisplayMode.light;
      case 'SYSTEM':
        return DisplayMode.system;
      default:
        return DisplayMode.dark;
    }
  }
}

extension LabelFromDisplayMode on DisplayMode {
  String get label {
    switch (this) {
      case DisplayMode.dark:
        return Strings.current.display_mode_dark;
      case DisplayMode.system:
        return Strings.current.display_mode_system;
      case DisplayMode.light:
        return Strings.current.display_mode_light;
    }
  }
}

extension StringFromDisplayMode on DisplayMode {
  String get getStringFromDisplayMode {
    switch (this) {
      case DisplayMode.dark:
        return 'DARK';
      case DisplayMode.light:
        return 'LIGHT';
      case DisplayMode.system:
        return 'SYSTEM';
    }
  }
}
