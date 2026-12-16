import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';

class DashboardHeader extends StatelessWidget {
  final String customerName;
  final String initials;
  final String greeting;
  final VoidCallback onThemeChanged;

  const DashboardHeader({
    super.key,
    required this.customerName,
    required this.initials,
    required this.greeting,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      children: [
        CircleAvatar(
          radius: AppDimensions.avatarRadius,
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          child: Text(
            initials,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onPrimary,
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.md),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: theme.textTheme.bodySmall,
              ),

              const SizedBox(height: AppSpacing.xs),

              Text(
                customerName,
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
        ),

        IconButton(
          onPressed: onThemeChanged,
          tooltip: isDark
              ? AppStrings.lightMode
              : AppStrings.darkMode,
          iconSize: AppDimensions.iconSize,
          constraints: const BoxConstraints(
            minWidth: AppDimensions.minTouchTarget,
            minHeight: AppDimensions.minTouchTarget,
          ),
          icon: Icon(
            isDark
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined,
            color: colors.primary,
          ),
        ),
      ],
    );
  }
}