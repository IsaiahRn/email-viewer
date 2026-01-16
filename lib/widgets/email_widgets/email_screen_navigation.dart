import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:view_email/values/constants.dart';

import '../../data/enums/available_language.dart';
import '../../data/enums/display_mode.dart';
import '../../data/providers/language_provider.dart';
import '../../data/providers/theme_mode_provider.dart';

class EmailScreenNavigation extends ConsumerWidget {
  const EmailScreenNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider).language;
    final displayMode = ref.watch(themeModeProvider).displayMode;

    final isDark = displayMode == DisplayMode.dark;

    return Row(
      children: [
        PopupMenuButton<AvailableLanguage>(
          tooltip: 'Language',
          initialValue: lang,
          onSelected: (v) =>
              ref.read(languageProvider.notifier).setLanguage(language: v),
          itemBuilder: (_) => AvailableLanguage.values
              .map(
                (l) => PopupMenuItem(
                  value: l,
                  child: Text(l.label),
                ),
              )
              .toList(),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.tenDimens,
              vertical: AppConstants.eightDimens,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Colors.black12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.language_rounded,
                  size: AppConstants.eighteenDimens,
                ),
                const SizedBox(width: AppConstants.eightDimens),
                Text(lang.localeCodeFromLanguage.toUpperCase()),
                const SizedBox(width: AppConstants.sixDimens),
                const Icon(
                  Icons.expand_more_rounded,
                  size: AppConstants.eighteenDimens,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppConstants.tenDimens),
        IconButton(
          tooltip: isDark ? 'Light mode' : 'Dark mode',
          onPressed: () {
            ref.read(themeModeProvider.notifier).setThemeMode(
                  mode: isDark ? DisplayMode.light : DisplayMode.dark,
                );
          },
          icon: Icon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          ),
        ),
      ],
    );
  }
}
