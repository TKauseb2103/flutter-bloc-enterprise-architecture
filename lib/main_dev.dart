import 'package:flutter/material.dart';

import 'core/config/app_config.dart';
import 'main_common.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfigManager.initialize(AppConfig.development);
  await runAppWithConfig(AppConfig.development);
}
