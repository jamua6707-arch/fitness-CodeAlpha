import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/responsive_center.dart';
import '../../core/widgets/section_header.dart';
import '../../providers/activity_providers.dart';
import '../../providers/profile_providers.dart';
import 'widgets/goal_rings_card.dart';
import 'widgets/greeting_header.dart';
import 'widgets/recent_activities_list.dart';
import 'widgets/today_stats_grid.dart';
import 'widgets/weekly_bar_chart_card.dart';

/// Home screen: today's goals, stats, the weekly chart and recent activities.
class DashboardScreen extends ConsumerWidget {
  /// Creates the dashboard. [onSeeAll] switches to the History tab.
  const DashboardScreen({super.key, this.onSeeAll});

  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(profileProvider).value?.name ?? '';
    final goal = ref.watch(dailyGoalProvider);
    final today = ref.watch(todaySummaryProvider);
    final weekly = ref.watch(weeklySummaryProvider);
    final recent = ref.watch(recentActivitiesProvider);

    final sections = <Widget>[
      GreetingHeader(name: name),
      const SectionHeader(title: AppStrings.todayGoals),
      AsyncValueView(
        value: today,
        loadingHeight: AppSizes.ringSize * 2,
        onRetry: () => ref.invalidate(todaySummaryProvider),
        builder: (summary) => GoalRingsCard(summary: summary, goal: goal),
      ),
      const SectionHeader(title: AppStrings.todayStats),
      AsyncValueView(
        value: today,
        onRetry: () => ref.invalidate(todaySummaryProvider),
        builder: (summary) => TodayStatsGrid(summary: summary),
      ),
      const SectionHeader(title: AppStrings.thisWeek),
      AsyncValueView(
        value: weekly,
        loadingHeight: AppSizes.chartHeight,
        onRetry: () => ref.invalidate(weeklySummaryProvider),
        builder: (week) => WeeklyBarChartCard(week: week, goal: goal),
      ),
      SectionHeader(
        title: AppStrings.recentActivities,
        actionLabel: AppStrings.seeAll,
        onAction: onSeeAll,
      ),
      AsyncValueView(
        value: recent,
        onRetry: () => ref.invalidate(recentActivitiesProvider),
        builder: (activities) => RecentActivitiesList(activities: activities),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async => ref.read(dataRevisionProvider.notifier).bump(),
          child: ListView(
            padding: const EdgeInsets.only(
              top: AppSpacing.md,
              bottom: AppSpacing.fabClearance,
            ),
            children: [
              for (final (index, section) in sections.indexed)
                ResponsiveCenter(
                      child: Padding(
                        padding: AppSpacing.page.copyWith(
                          top: section is SectionHeader ? AppSpacing.lg : 0,
                        ),
                        child: section,
                      ),
                    )
                    .animate(delay: AppDurations.stagger * index)
                    .fadeIn(duration: AppDurations.medium)
                    .slideY(begin: 0.05, end: 0, curve: Curves.easeOut),
            ],
          ),
        ),
      ),
    );
  }
}
