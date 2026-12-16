import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';

class BalanceCard extends StatelessWidget {
  final String currency;
  final String amount;
  final bool isBalanceVisible;
  final VoidCallback onVisibilityChanged;

  const BalanceCard({
    super.key,
    required this.currency,
    required this.amount,
    required this.isBalanceVisible,
    required this.onVisibilityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(
          AppDimensions.cardRadius,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.availableBalance,
                  style: theme.textTheme.bodySmall,
                ),
              ),
              IconButton(
                onPressed: onVisibilityChanged,
                tooltip: isBalanceVisible
                    ? AppStrings.hideBalance
                    : AppStrings.showBalance,
                iconSize: AppDimensions.iconSize,
                constraints: const BoxConstraints(
                  minWidth: AppDimensions.minTouchTarget,
                  minHeight: AppDimensions.minTouchTarget,
                ),
                icon: Icon(
                  isBalanceVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: colors.primary,
                ),
              ),
            ],
          ),

          Text(
            isBalanceVisible
                ? '$currency $amount'
                : '$currency ${AppStrings.hiddenBalance}',
            semanticsLabel: isBalanceVisible
                ? '$currency $amount'
                : AppStrings.balanceHidden,
            style: theme.textTheme.displayLarge,
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            AppStrings.updatedJustNow,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}