import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tripscout/core/theme/app_theme.dart';
import 'package:tripscout/data/routes/app_route.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRoute.apprute,
      theme: AppTheme.customtheme,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
    );
  }
}
