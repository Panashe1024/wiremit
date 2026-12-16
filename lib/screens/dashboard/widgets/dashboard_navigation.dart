import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_durations.dart';
import '../../../constants/app_strings.dart';

class DashboardNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const DashboardNavigation({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return NavigationBarTheme(
      data: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (states) {
            final isSelected =
                states.contains(WidgetState.selected);

            return IconThemeData(
              size: AppDimensions.iconSize,
              color: isSelected
                  ? colors.onPrimary
                  : colors.onSurfaceVariant,
            );
          },
        ),

        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>(
          (states) {
            final isSelected =
                states.contains(WidgetState.selected);

            return theme.textTheme.bodySmall?.copyWith(
              color: isSelected
                  ? colors.primary
                  : colors.onSurfaceVariant,
            );
          },
        ),
      ),

      child: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        backgroundColor: colors.surface,
        indicatorColor: colors.primary,
        elevation: 0,

        animationDuration:
            MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : AppDurations.animation,

        labelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: AppStrings.home,
          ),

          NavigationDestination(
            icon: Icon(Icons.credit_card_outlined),
            label: AppStrings.cards,
          ),

          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: AppStrings.activity,
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: AppStrings.profile,
          ),
        ],
      ),
    );
  }
}