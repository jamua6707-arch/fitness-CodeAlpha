import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';

/// Page indicator: the active dot stretches into a pill.
class DotsIndicator extends StatelessWidget {
  /// Creates the indicator.
  const DotsIndicator({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: AppDurations.fast,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            width: i == current ? AppSizes.dotActive : AppSizes.dot,
            height: AppSizes.dot,
            decoration: BoxDecoration(
              color: i == current ? scheme.primary : scheme.outline,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
      ],
    );
  }
}
