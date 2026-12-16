import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';

class VerificationBanner extends StatelessWidget {
  final VoidCallback onStart;

  const VerificationBanner({
    super.key,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(
          AppDimensions.cardRadius,
        ),
        border: Border.all(
          color: colors.outline,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.verified_user_outlined,
            size: AppDimensions.iconSize,
            color: colors.primary,
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Text(
              AppStrings.verifyIdentity,
              style: theme.textTheme.bodyMedium,
            ),
          ),

          TextButton(
            onPressed: onStart,
            style: TextButton.styleFrom(
              foregroundColor: colors.primary,
              minimumSize: const Size(
                AppDimensions.minTouchTarget,
                AppDimensions.minTouchTarget,
              ),
            ),
            child: const Text(
              AppStrings.start,
            ),
          ),
        ],
      ),
    );
  }
}