import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/activity_tile.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../data/models/activity.dart';
import '../../log_activity/log_activity_screen.dart';

/// The latest activities, or an empty state inviting the first log.
class RecentActivitiesList extends StatelessWidget {
  /// Creates the list.
  const RecentActivitiesList({super.key, required this.activities});

  final List<Activity> activities;

  @override
  Widget build(BuildContext context) {
    if (activities.isEmpty) {
      return EmptyState(
        asset: AppAssets.emptyActivities,
        fallbackIcon: FontAwesomeIcons.personRunning,
        title: AppStrings.emptyHistoryTitle,
        message: AppStrings.emptyHistoryBody,
        actionLabel: AppStrings.logActivity,
        illustrationSize: AppSizes.illustration * 0.6,
        onAction: () => LogActivityScreen.open(context),
      );
    }

    return Column(
      children: [
        for (final activity in activities)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: ActivityTile(
              activity: activity,
              onTap: () => LogActivityScreen.open(context, activity: activity),
            ),
          ),
      ],
    );
  }
}
