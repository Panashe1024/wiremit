import 'package:material_ui/material_ui.dart';

import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/balance_card.dart';
import 'widgets/verification_banner.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;

  const DashboardScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isBalanceVisible = true;

  void toggleBalanceVisibility() {
    setState(() {
      isBalanceVisible = !isBalanceVisible;
    });
  }

  void startVerification() {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        AppStrings.verificationUnavailable,
      ),
    ),
  );
}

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
              onThemeChanged: widget.onThemeChanged,
            ),

            const SizedBox(height: AppSpacing.xl),

            BalanceCard(
              currency: 'USD',
              amount: '1,240.50',
              isBalanceVisible: isBalanceVisible,
              onVisibilityChanged: toggleBalanceVisibility,
              
            ),
            const SizedBox(height: AppSpacing.lg),

            VerificationBanner(
              onStart: startVerification,
            ),

            

            
          ],
        ),
      ),
    );
  }
}