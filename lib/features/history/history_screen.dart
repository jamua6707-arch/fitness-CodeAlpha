import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/date_utils.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/responsive_center.dart';
import '../../data/models/activity.dart';
import '../../providers/activity_providers.dart';
import '../log_activity/log_activity_screen.dart';
import 'widgets/history_day_group.dart';
import 'widgets/history_filter_bar.dart';

/// All activities grouped by day, with filtering, swipe-to-delete and Undo.
class HistoryScreen extends ConsumerStatefulWidget {
  /// Creates the screen.
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  /// Ids removed by a swipe. Hidden immediately so the dismissed tile leaves
  /// the tree before the provider finishes reloading.
  final Set<int> _hidden = {};

  Future<void> _delete(Activity activity) async {
    final controller = ref.read(activityControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _hidden.add(activity.id!));
    await controller.remove(activity);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text(AppStrings.activityDeleted),
          action: SnackBarAction(
            label: AppStrings.undo,
            onPressed: () async {
              await controller.restore(activity);
              if (mounted) setState(() => _hidden.remove(activity.id));
            },
          ),
        ),
      );
  }

  /// Groups activities by calendar day, keeping newest-first order.
  Map<DateTime, List<Activity>> _groupByDay(List<Activity> activities) {
    final groups = <DateTime, List<Activity>>{};
    for (final activity in activities) {
      if (_hidden.contains(activity.id)) continue;
      groups
          .putIfAbsent(AppDateUtils.dateOnly(activity.date), () => [])
          .add(activity);
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(historyFilterProvider);
    final history = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.history)),
      body: Column(
        children: [
          HistoryFilterBar(
            selected: filter,
            onSelected: ref.read(historyFilterProvider.notifier).select,
          ),
          Expanded(
            child: AsyncValueView(
              value: history,
              onRetry: () => ref.invalidate(historyProvider),
              builder: (activities) {
                final groups = _groupByDay(activities);
                if (groups.isEmpty) {
                  return filter == null
                      ? EmptyState(
                          asset: AppAssets.emptyActivities,
                          fallbackIcon: FontAwesomeIcons.personRunning,
                          title: AppStrings.emptyHistoryTitle,
                          message: AppStrings.emptyHistoryBody,
                          actionLabel: AppStrings.logActivity,
                          onAction: () => LogActivityScreen.open(context),
                        )
                      : const EmptyState(
                          asset: AppAssets.emptyActivities,
                          fallbackIcon: FontAwesomeIcons.filter,
                          title: AppStrings.emptyFilterTitle,
                          message: AppStrings.emptyFilterBody,
                        );
                }
                return ListView(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.sm,
                    bottom: AppSpacing.fabClearance,
                  ),
                  children: [
                    for (final entry in groups.entries)
                      ResponsiveCenter(
                        child: HistoryDayGroup(
                          date: entry.key,
                          activities: entry.value,
                          onDelete: _delete,
                          onEdit: (activity) => LogActivityScreen.open(
                            context,
                            activity: activity,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
