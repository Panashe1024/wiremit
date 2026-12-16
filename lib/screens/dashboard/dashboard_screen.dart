import 'package:material_ui/material_ui.dart';

import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import 'widgets/dashboard_header.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onThemeChanged;

  const DashboardScreen({
    super.key,
    required this.onThemeChanged,
  });

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return AppStrings.goodMorning;
    }

    if (hour < 18) {
      return AppStrings.goodAfternoon;
    }

    return AppStrings.goodEvening;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(
            AppSpacing.screenPadding,
          ),
          children: [
            DashboardHeader(
              customerName: 'Panashe',
              initials: 'PE',
              greeting: getGreeting(),
              onThemeChanged: onThemeChanged,
            ),
          ],
        ),
      ),
    );
  }
}