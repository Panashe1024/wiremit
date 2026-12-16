import 'package:material_ui/material_ui.dart';
import 'package:wire/constants/app_dimensions.dart';

import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/balance_card.dart';
import 'widgets/verification_banner.dart';
import 'widgets/card_tile.dart';
import '../../enums/activity_status.dart';
import '../../models/activity.dart';
import 'widgets/activity_tile.dart';
import 'widgets/dashboard_navigation.dart';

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
  bool isInWallet = false;
  final List<Activity> activities = const [
  Activity(
    recipient: 'Tariro M',
    initials: 'TM',
    date: 'Today, 09:12',
    currency: 'USD',
    amount: '100.00',
    status: ActivityStatus.pending,
  ),
  Activity(
    recipient: 'Simba M',
    initials: 'SM',
    date: 'Yesterday',
    currency: 'USD',
    amount: '250.00',
    status: ActivityStatus.paid,
  ),

];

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

void manageCard() {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        AppStrings.cardManagementUnavailable,
      ),
    ),
  );
}

void seeAllActivities() {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        AppStrings.activityUnavailable,
      ),
    ),
  );
}

void navigateTo(int index) {
  switch (index) {
    case 0:
      break;

    case 1:
      manageCard();
      break;

    case 2:
      seeAllActivities();
      break;

    case 3:
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            AppStrings.profileUnavailable,
          ),
        ),
      );
      break;
  }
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
  final theme = Theme.of(context);
  return Scaffold(
    bottomNavigationBar: DashboardNavigation(
      selectedIndex: 0,
      onDestinationSelected: navigateTo,
    ),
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

            const SizedBox(height: AppSpacing.xl), 

             Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.yourCard,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),

                TextButton(
                  onPressed: manageCard,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(
                      AppDimensions.minTouchTarget,
                      AppDimensions.minTouchTarget,
                    ),
                  ),
                  child: const Text(AppStrings.manage),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xs),

            CardTile(
              cardName: 'Wiremit Visa',
              lastFourDigits: '4417',
              isInWallet: isInWallet,
            ),

            const SizedBox(height: AppSpacing.xl),

Row(
  children: [
    Expanded(
      child: Text(
        AppStrings.recentActivity,
        style: theme.textTheme.titleMedium,
      ),
    ),

    TextButton(
      onPressed: seeAllActivities,
      style: TextButton.styleFrom(
        minimumSize: const Size(
          AppDimensions.minTouchTarget,
          AppDimensions.minTouchTarget,
        ),
      ),
      child: const Text(
        AppStrings.seeAll,
      ),
    ),
  ],
),

const SizedBox(height: AppSpacing.xs),

Container(
  decoration: BoxDecoration(
    color: theme.colorScheme.surface,
    borderRadius: BorderRadius.circular(
      AppDimensions.cardRadius,
    ),
  ),
  child: Column(
    children: [
      for (int i = 0; i < activities.length; i++) ...[
        ActivityTile(
          activity: activities[i],
        ),

        if (i < activities.length - 1)
          Divider(
            height: 1,
            indent: AppSpacing.lg,
            endIndent: AppSpacing.lg,
            color: theme.colorScheme.outline,
          ),
      ],
    ],
  ),
),
     
          ],
        ),
      ),
    );
  }
}