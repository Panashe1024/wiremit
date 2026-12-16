import 'dart:ui' show FontFeature;

import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/activity.dart';
import 'status_chip.dart';

class ActivityTile extends StatelessWidget {
  final Activity activity;

  const ActivityTile({
    super.key,
    required this.activity,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final recipientDetails = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          activity.recipient,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          activity.date,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );

    final amountDetails = Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${activity.currency} ${activity.amount}',
          textAlign: TextAlign.end,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontFeatures: const [
              FontFeature.tabularFigures(),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        StatusChip(
          status: activity.status,
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: AppDimensions.avatarRadius,
            backgroundColor: colors.primary,
            foregroundColor: colors.onPrimary,
            child: Text(
              activity.initials,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onPrimary,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final largeText =
                    MediaQuery.textScalerOf(context).scale(15) > 22.5;

                if (largeText || constraints.maxWidth < 180) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      recipientDetails,
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: Alignment.centerRight,
                        child: amountDetails,
                      ),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: recipientDetails,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: amountDetails,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}