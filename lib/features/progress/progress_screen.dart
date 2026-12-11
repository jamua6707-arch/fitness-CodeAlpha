import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/responsive_center.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/daily_goal.dart';
import '../../data/models/weekly_summary.dart';
import '../../providers/activity_providers.dart';
import '../../providers/profile_providers.dart';
import '../log_activity/log_activity_screen.dart';
import 'widgets/insight_cards.dart';
import 'widgets/streak_card.dart';
import 'widgets/trend_line_chart_card.dart';
import 'widgets/weekly_totals_card.dart';

/// Weekly summary: streak, totals vs. goals, averages, best day and trends.
class ProgressScreen extends ConsumerWidget {
  /// Creates the screen.
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weekly = ref.watch(weeklySummaryProvider);
    final goal = ref.watch(dailyGoalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.progress)),
      body: AsyncValueView(
        value: weekly,
        onRetry: () => ref.invalidate(weeklySummaryProvider),
        builder: (week) => week.isEmpty
            ? EmptyState(
                asset: AppAssets.emptyProgress,
                fallbackIcon: FontAwesomeIcons.chartLine,
                title: AppStrings.emptyProgressTitle,
                message: AppStrings.emptyProgressBody,
                actionLabel: AppStrings.logActivity,
                onAction: () => LogActivityScreen.open(context),
              )
            : _ProgressContent(week: week, goal: goal),
      ),
    );
  }
}

class _ProgressContent extends StatelessWidget {
  const _ProgressContent({required this.week, required this.goal});

  final WeeklySummary week;
  final DailyGoal goal;

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      StreakCard(streak: week.streak),
      const SectionHeader(title: AppStrings.weeklyTotals),
      WeeklyTotalsCard(week: week, goal: goal),
      const SectionHeader(title: AppStrings.dailyAverage),
      InsightCards(week: week),
      const SectionHeader(title: AppStrings.trend),
      TrendLineChartCard(week: week, goal: goal),
    ];

    return ListView(
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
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
    );
  }
}
