import 'package:material_ui/material_ui.dart';

import '../../../constants/app_dimensions.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_strings.dart';

class CameraFrame extends StatelessWidget {
  final Widget? preview;

  const CameraFrame({super.key, this.preview});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
          child: AspectRatio(
            aspectRatio: 4 / 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(color: colors.surface),

                if (preview != null)
                  Center(child: preview!)
                else
                  Icon(
                    Icons.person_outline,
                    size: 100,
                    color: colors.onSurfaceVariant,
                  ),

                Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.68,
                    heightFactor: 0.8,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.pillRadius,
                        ),
                        border: Border.all(
                          color: colors.primary,
                          width: AppDimensions.iconStroke,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        if (preview == null) ...[
          const SizedBox(height: AppSpacing.md),

          Text(
            AppStrings.mockCameraPreview,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}
