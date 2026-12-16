import 'package:material_ui/material_ui.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';

class CardTile extends StatelessWidget {
  final String cardName;
  final String lastFourDigits;
  final bool isInWallet;

  const CardTile({
    super.key,
    required this.cardName,
    required this.lastFourDigits,
    required this.isInWallet,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final isDark = theme.brightness == Brightness.dark;

    final statusColor = isInWallet
        ? (isDark
            ? AppColors.darkSuccess
            : AppColors.lightSuccess)
        : colors.onSurfaceVariant;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(
          AppDimensions.cardRadius,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.cardPreviewWidth,
            height: AppDimensions.cardPreviewHeight,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(
                AppDimensions.inputRadius,
              ),
            ),
            child: Icon(
              Icons.credit_card_outlined,
              color: colors.onPrimary,
              size: AppDimensions.iconSize,
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cardName,
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  '${AppStrings.maskedCardPrefix} $lastFourDigits',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),

          const SizedBox(width: AppSpacing.sm),

          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  AppDimensions.pillRadius,
                ),
                border: Border.all(
                  color: statusColor,
                ),
              ),
              child: Text(
                isInWallet
                    ? AppStrings.inWallet
                    : AppStrings.notInWallet,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: statusColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}