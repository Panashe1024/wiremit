import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:wire/screens/identity/liveness_screen.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import '../../models/dashboard_data.dart';
import '../../repositories/dashboard_repository.dart';
import '../../repositories/mock_dashboard_repository.dart';

import 'widgets/dashboard_header.dart';
import 'widgets/balance_card.dart';
import 'widgets/verification_banner.dart';
import 'widgets/card_tile.dart';
import 'widgets/activity_tile.dart';
import 'widgets/dashboard_navigation.dart';
import '../activity/activity_screen.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final DashboardRepository? repository;

  const DashboardScreen({
    super.key,
    required this.onThemeChanged,
    this.repository,
  });

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final DashboardRepository repository =
      widget.repository ?? MockDashboardRepository();

  DashboardData? dashboardData;

  bool isBalanceVisible = true;
  bool isInWallet = false;

  bool isLoading = false;
  bool hasError = false;
  bool simulateFailure = false;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard({
    bool keepContent = false,
  }) async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
      hasError = false;

      if (!keepContent) {
        dashboardData = null;
      }
    });

    try {
      final data = await repository.getDashboard(
        simulateFailure: simulateFailure,
      );

      if (!mounted) return;

      setState(() {
        dashboardData = data;
        isInWallet = data.isInWallet;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  void toggleBalanceVisibility() {
    setState(() {
      isBalanceVisible = !isBalanceVisible;
    });
  }

 void startVerification() {
  Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (context) => const LivenessScreen(),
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
  final data = dashboardData;

  if (data == null || hasError) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          AppStrings.activityUnavailable,
        ),
      ),
    );

    return;
  }

  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => ActivityScreen(
        activities: data.activities,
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

  Widget buildLoading() {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(
        AppSpacing.screenPadding,
      ),
      children: [
        Text(
          AppStrings.loadingDashboard,
          style: theme.textTheme.bodySmall,
        ),

        const SizedBox(height: AppSpacing.lg),

        for (final height in [
          48.0,
          120.0,
          64.0,
          88.0,
          160.0,
        ]) ...[
          Container(
            height: height,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border.all(
                color: theme.colorScheme.outline,
              ),
              borderRadius: BorderRadius.circular(
                AppDimensions.cardRadius,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),
        ],
      ],
    );
  }

  Widget buildError() {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(
        AppSpacing.screenPadding,
      ),
      children: [
        const SizedBox(height: AppSpacing.xxl),

        Icon(
          Icons.error_outline,
          size: AppDimensions.minTouchTarget,
          color: theme.colorScheme.error,
        ),

        const SizedBox(height: AppSpacing.lg),

        Text(
          AppStrings.dashboardLoadError,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),

        const SizedBox(height: AppSpacing.lg),

        Center(
          child: FilledButton(
            onPressed: () => loadDashboard(),
            child: const Text(AppStrings.retry),
          ),
        ),
      ],
    );
  }

  Widget buildDashboard(DashboardData data) {
    final theme = Theme.of(context);

    final recentActivities =
        data.activities.take(3).toList();

    return RefreshIndicator(
      onRefresh: () => loadDashboard(
        keepContent: true,
      ),

      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),

        padding: const EdgeInsets.all(
          AppSpacing.screenPadding,
        ),

        children: [
          DashboardHeader(
            customerName: data.firstName,
            initials: data.initials,
            greeting: getGreeting(),
            onThemeChanged: widget.onThemeChanged,
          ),

          const SizedBox(height: AppSpacing.xl),

          BalanceCard(
            currency: data.currency,
            amount: data.balance,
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
                  style: theme.textTheme.titleMedium,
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
            cardName: data.cardName,
            lastFourDigits: data.lastFourDigits,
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
                child: const Text(AppStrings.seeAll),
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

            child: recentActivities.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(
                      AppSpacing.lg,
                    ),
                    child: Text(
                      AppStrings.noActivities,
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  )

                : Column(
                    children: [
                      for (
                        int i = 0;
                        i < recentActivities.length;
                        i++
                      ) ...[
                        ActivityTile(
                          activity: recentActivities[i],
                        ),

                        if (i < recentActivities.length - 1)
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
    );
  }

  Widget buildBody() {
    if (hasError) {
      return buildError();
    }

    final data = dashboardData;

    if (data == null) {
      return buildLoading();
    }

    return buildDashboard(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: DashboardNavigation(
        selectedIndex: 0,
        onDestinationSelected: navigateTo,
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: buildBody(),
            ),

            if (kDebugMode)
              SwitchListTile(
                title: const Text(
                  AppStrings.simulateDashboardFailure,
                ),
                value: simulateFailure,
                onChanged: isLoading
                    ? null
                    : (value) {
                        setState(() {
                          simulateFailure = value;
                        });

                        loadDashboard();
                      },
              ),
          ],
        ),
      ),
    );
  }
}