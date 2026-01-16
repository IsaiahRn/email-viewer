import 'package:one_context/one_context.dart';
import 'package:view_email/data/enums/available_language.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:view_email/generated/l10n.dart';
import 'package:view_email/localisation/cupertino_localisations_rw.dart';
import 'package:view_email/localisation/material_localisations_rw.dart';
import 'package:view_email/values/styles.dart';

import 'data/enums/display_mode.dart';
import 'data/providers/language_provider.dart';
import 'data/providers/theme_mode_provider.dart';
import 'helpers/focus_helper.dart';
import 'screens/email_screen.dart';
import 'screens/splash_screen.dart';
import 'widgets/generic/protected_gesture_detector.dart';

class ViewEmailApp extends ConsumerStatefulWidget {
  final List<NavigatorObserver> navigatorObservers;
  final String? entryPointRouteName;

  const ViewEmailApp({
    super.key,
    this.navigatorObservers = const <NavigatorObserver>[],
    this.entryPointRouteName,
  });

  @override
  ConsumerState<ViewEmailApp> createState() => _ViewEmailAppState();
}

class _ViewEmailAppState extends ConsumerState<ViewEmailApp> {
  @override
  void initState() {
    super.initState();
    // Load theme mode from secure storage.
    Future.microtask(() => ref.read(themeModeProvider.notifier).init());
  }

  ThemeMode _resolveThemeMode(DisplayMode mode) {
    switch (mode) {
      case DisplayMode.dark:
        return ThemeMode.dark;
      case DisplayMode.light:
        return ThemeMode.light;
      case DisplayMode.system:
        return ThemeMode.system;
    }
  }

  @override
  Widget build(BuildContext context) {
    final langState = ref.watch(languageProvider);
    final themeState = ref.watch(themeModeProvider);

    return ProtectedGestureDetector.create(
      onTap: () => FocusHelper.unfocus(),
      child: MaterialApp(
        locale: langState.language.localeFromLanguage,
        initialRoute: widget.entryPointRouteName ?? SplashScreen.routeName,
        theme: AppStyles.themeData,
        darkTheme: AppStyles.darkThemeData,
        themeMode: _resolveThemeMode(themeState.displayMode),
        navigatorKey: OneContext().key,
        builder: OneContext().builder,
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          EmailScreen.routeName: (_) => const EmailScreen(),
        },
        localizationsDelegates: const [
          Strings.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          MaterialLocalizationsRw.delegate,
          CupertinoLocalizationsRw.delegate,
        ],
        supportedLocales: Strings.delegate.supportedLocales,
        navigatorObservers: [
          ...widget.navigatorObservers,
        ],
      ),
    );
  }
}
