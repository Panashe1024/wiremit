import 'package:material_ui/material_ui.dart';

import 'constants/app_durations.dart';
import 'constants/app_strings.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const WireApp());
}

class WireApp extends StatefulWidget {
  const WireApp({super.key});

  @override
  State<WireApp> createState() => _WireAppState();
}

class _WireAppState extends State<WireApp> {
  ThemeMode themeMode = ThemeMode.system;

  void changeTheme() {
    final systemBrightness =
        WidgetsBinding.instance.platformDispatcher
            .platformBrightness;

    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            systemBrightness == Brightness.dark);

    setState(() {
      themeMode = isDark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      themeAnimationDuration:
          MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : AppDurations.animation,
      themeAnimationCurve: Curves.easeOut,
      home: DashboardScreen(
        onThemeChanged: changeTheme,
      ),
    );
  }
}