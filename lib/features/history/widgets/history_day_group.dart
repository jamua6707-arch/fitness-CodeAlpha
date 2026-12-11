import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/activity.dart';
import 'dismissible_activity_tile.dart';

/// A date header followed by that day's activities.
class HistoryDayGroup extends StatelessWidget {
  /// Creates a group.
  const HistoryDayGroup({
    super.key,
    required this.date,
    required this.activities,
    required this.onDelete,
    required this.onEdit,
  });

  final DateTime date;
  final List<Activity> activities;
  final ValueChanged<Activity> onDelete;
  final ValueChanged<Activity> onEdit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final totalCalories = activities.fold(0, (sum, a) => sum + a.calories);
    final totalMinutes = activities.fold(0, (sum, a) => sum + a.durationMin);

    return Padding(
      padding: AppSpacing.page.copyWith(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    AppDateUtils.relativeLabel(date),
                    style: text.titleMedium,
                  ),
                ),
                Text(
                  '$totalMinutes ${AppStrings.minutesShort} • '
                  '${Formatters.number(totalCalories)} ${AppStrings.kcal}',
                  style: text.bodySmall,
                ),
              ],
            ),
          ),
          for (final activity in activities)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: DismissibleActivityTile(
                activity: activity,
                onDelete: () => onDelete(activity),
                onTap: () => onEdit(activity),
              ),
            ),
        ],
      ),
    );
  }
}
