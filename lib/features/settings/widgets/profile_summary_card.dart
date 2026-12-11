import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/user_profile.dart';

/// Avatar, name and the three daily goals, tappable to edit.
class ProfileSummaryCard extends StatelessWidget {
  /// Creates the card.
  const ProfileSummaryCard({
    super.key,
    required this.profile,
    required this.onEdit,
  });

  final UserProfile profile;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initial = profile.name.isEmpty
        ? '?'
        : profile.name.characters.first.toUpperCase();
    final goals = [
      (Metric.steps, Formatters.number(profile.goal.steps)),
      (Metric.calories, '${profile.goal.calories} ${AppStrings.kcal}'),
      (Metric.minutes, '${profile.goal.minutes} ${AppStrings.minutesShort}'),
    ];

    return AppCard(
      onTap: onEdit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: AppSizes.avatar / 2,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Text(
                  initial,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              AppSpacing.gapMd,
              Expanded(
                child: Text(
                  profile.name,
                  style: theme.textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.edit_outlined, color: theme.colorScheme.primary),
            ],
          ),
          AppSpacing.gapMd,
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              for (final (metric, value) in goals)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FaIcon(
                      metric.icon,
                      size: AppSizes.iconSm,
                      color: metric.color,
                    ),
                    AppSpacing.gapXs,
                    Text(value, style: theme.textTheme.labelLarge),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
