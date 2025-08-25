import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/config/app_config.dart';
import 'core/di/injection_container.dart';
import 'core/logging/logger.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'l10n/app_localizations.dart';

class AppConfigManager {
  static AppConfig? _currentConfig;

  static void initialize(AppConfig config) {
    _currentConfig = config;
  }

  static AppConfig get current {
    assert(_currentConfig != null, 'AppConfig not initialized');
    return _currentConfig!;
  }
}

Future<void> runAppWithConfig(AppConfig config) async {
  AppConfigManager.initialize(config);

  if (config.enableLogging) {
    final logger = ConsoleLogger();
    logger.info('Starting app in ${config.environment.name} mode');
    logger.info(
        'Config: baseUrl=${config.baseUrl}, environment=${config.environment}');
  }

  await InjectionContainer.init();

  runApp(MyApp(config: config));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.config,
  });

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    final appTitle = config.environment.isDevelopment
        ? 'Flutter Clean Coding DEV'
        : config.environment.isStaging
            ? 'Flutter Clean Coding STAGING'
            : 'Flutter Clean Coding';

    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: config.environment.isDevelopment,
      themeMode: ThemeMode.system,
      theme: ThemeData.light().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
        Locale('vi'),
      ],
      home: const LoginPage(),
    );
  }
}
