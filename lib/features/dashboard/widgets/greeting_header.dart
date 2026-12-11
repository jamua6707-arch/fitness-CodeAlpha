import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/app_card.dart';

/// Gradient card with the greeting, the user's name and today's date.
class GreetingHeader extends StatelessWidget {
  /// Creates the header.
  const GreetingHeader({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = text.bodyMedium?.copyWith(color: AppColors.onGradientMuted);

    return AppCard(
      gradient: AppColors.primaryGradient,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppDateUtils.formatLong(DateTime.now()), style: muted),
                AppSpacing.gapXs,
                Text(
                  '${AppDateUtils.greeting()},',
                  style: text.titleMedium?.copyWith(
                    color: AppColors.onGradient,
                  ),
                ),
                Text(
                  name,
                  style: text.headlineSmall?.copyWith(
                    color: AppColors.onGradient,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.gapSm,
                Text(AppStrings.headerMotivation, style: muted),
              ],
            ),
          ),
          AppSpacing.gapMd,
          Container(
            width: AppSizes.iconXl,
            height: AppSizes.iconXl,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.onGradient.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const FaIcon(
              FontAwesomeIcons.personRunning,
              color: AppColors.onGradient,
              size: AppSizes.iconLg,
            ),
          ),
        ],
      ),
    );
  }
}
