import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

void main() async {
  Future<void> initializeAndRunApp() async {
    WidgetsFlutterBinding.ensureInitialized();

    await _init();

    runApp(const ProviderScope(child: ViewEmailApp()));
  }

  await initializeAndRunApp();
}

Future<void> _init() async {
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}
