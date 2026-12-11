import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/icon_badge.dart';

/// Shows the current goal-completion streak.
class StreakCard extends StatelessWidget {
  /// Creates the card.
  const StreakCard({super.key, required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: Row(
        children: [
          const IconBadge(
            icon: FontAwesomeIcons.fireFlameCurved,
            color: AppColors.warning,
            size: AppSizes.iconXl,
          ),
          AppSpacing.gapMd,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.streak, style: text.labelMedium),
                Text(
                  '$streak ${streak == 1 ? AppStrings.day : AppStrings.days}',
                  style: text.headlineSmall,
                ),
                AppSpacing.gapXs,
                Text(AppStrings.streakHint, style: text.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
