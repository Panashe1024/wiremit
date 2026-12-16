import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';
import '../../../models/activity.dart';
import '../dashboard/widgets/activity_tile.dart';

class ActivityScreen extends StatelessWidget {
  final List<Activity> activities;

  const ActivityScreen({
    super.key,
    required this.activities,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.activity,
          style: theme.textTheme.titleLarge,
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(
            AppSpacing.screenPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${activities.length} ${AppStrings.transactions}',
                style: theme.textTheme.bodySmall,
              ),

              const SizedBox(height: AppSpacing.lg),

              Expanded(
                child: activities.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: AppDimensions.minTouchTarget,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),

                            const SizedBox(
                              height: AppSpacing.md,
                            ),

                            Text(
                              AppStrings.noTransactions,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      )
                    : Container(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.cardRadius,
                          ),
                        ),

                        child: ListView.builder(
                          itemCount: activities.length,

                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                ActivityTile(
                                  activity: activities[index],
                                ),

                                if (index < activities.length - 1)
                                  Divider(
                                    height: 1,
                                    indent: AppSpacing.lg,
                                    endIndent: AppSpacing.lg,
                                    color: theme.colorScheme.outline,
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}