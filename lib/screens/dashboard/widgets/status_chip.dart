import 'package:material_ui/material_ui.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';
import '../../../enums/activity_status.dart';

class StatusChip extends StatelessWidget {
  final ActivityStatus status;

  const StatusChip({
    super.key,
    required this.status,
  });

  String getLabel() {
    switch (status) {
      case ActivityStatus.pending:
        return AppStrings.pending;

      case ActivityStatus.paid:
        return AppStrings.paid;

      case ActivityStatus.failed:
        return AppStrings.failed;

      case ActivityStatus.cancelled:
        return AppStrings.cancelled;
    }
  }

  Color getColor(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    switch (status) {
      case ActivityStatus.pending:
        return isDark
            ? AppColors.darkWarning
            : AppColors.lightWarning;

      case ActivityStatus.paid:
        return isDark
            ? AppColors.darkSuccess
            : AppColors.lightSuccess;

      case ActivityStatus.failed:
        return isDark
            ? AppColors.darkError
            : AppColors.lightError;

      case ActivityStatus.cancelled:
        return theme.colorScheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = getColor(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          AppDimensions.pillRadius,
        ),
        border: Border.all(
          color: color,
        ),
      ),
      child: Text(
        getLabel(),
        style: theme.textTheme.bodySmall?.copyWith(
          color: color,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}