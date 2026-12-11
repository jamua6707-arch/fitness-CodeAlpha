import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/activity.dart';
import '../constants/app_strings.dart';
import '../theme/activity_visuals.dart';
import '../theme/app_spacing.dart';
import '../utils/date_utils.dart';
import '../utils/formatters.dart';
import 'app_card.dart';
import 'icon_badge.dart';

/// One activity row: type icon, name, details and calories.
class ActivityTile extends StatelessWidget {
  /// Creates a tile. Set [showDate] to include the date in the subtitle.
  const ActivityTile({
    super.key,
    required this.activity,
    this.onTap,
    this.showDate = true,
  });

  final Activity activity;
  final VoidCallback? onTap;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final details = [
      '${activity.durationMin} ${AppStrings.minutesShort}',
      if (activity.steps > 0)
        '${Formatters.number(activity.steps)} ${AppStrings.steps.toLowerCase()}',
      if (showDate) AppDateUtils.relativeLabel(activity.date),
    ].join(' • ');

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + AppSpacing.xs,
      ),
      child: Row(
        children: [
          IconBadge(icon: activity.type.icon, color: activity.type.color),
          AppSpacing.gapMd,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(activity.type.label, style: text.titleSmall),
                AppSpacing.gapXs,
                Text(
                  details,
                  style: text.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (activity.note != null)
                  Text(
                    activity.note!,
                    style: text.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          AppSpacing.gapSm,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                Metric.calories.icon,
                size: AppSizes.iconSm * 0.8,
                color: Metric.calories.color,
              ),
              AppSpacing.gapXs,
              Text(
                '${Formatters.number(activity.calories)} ${AppStrings.kcal}',
                style: text.labelLarge,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
