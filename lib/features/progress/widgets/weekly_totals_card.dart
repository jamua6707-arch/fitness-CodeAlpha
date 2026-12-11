import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/daily_goal.dart';
import '../../../data/models/daily_summary.dart';
import '../../../data/models/weekly_summary.dart';

/// Weekly totals for each metric with a progress bar toward 7× the daily goal.
class WeeklyTotalsCard extends StatelessWidget {
  /// Creates the card.
  const WeeklyTotalsCard({super.key, required this.week, required this.goal});

  final WeeklySummary week;
  final DailyGoal goal;

  @override
  Widget build(BuildContext context) {
    const days = DateTime.daysPerWeek;
    return AppCard(
      child: Column(
        children: [
          _TotalRow(
            metric: Metric.steps,
            value: week.totalSteps,
            target: goal.steps * days,
          ),
          AppSpacing.gapMd,
          _TotalRow(
            metric: Metric.calories,
            value: week.totalCalories,
            target: goal.calories * days,
          ),
          AppSpacing.gapMd,
          _TotalRow(
            metric: Metric.minutes,
            value: week.totalMinutes,
            target: goal.minutes * days,
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.metric,
    required this.value,
    required this.target,
  });

  final Metric metric;
  final int value;
  final int target;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final ratio = DailySummary.ratio(value, target);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            FaIcon(metric.icon, size: AppSizes.iconSm, color: metric.color),
            AppSpacing.gapSm,
            Expanded(child: Text(metric.label, style: text.titleSmall)),
            Text(
              '${Formatters.number(value)} / ${Formatters.number(target)}',
              style: text.bodySmall,
            ),
          ],
        ),
        AppSpacing.gapSm,
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: ratio),
          duration: AppDurations.slow,
          curve: Curves.easeOutCubic,
          builder: (context, animated, _) => ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
            child: LinearProgressIndicator(
              value: animated,
              minHeight: AppSpacing.sm,
              color: metric.color,
              backgroundColor: AppColors.tint(metric.color, 0.18),
            ),
          ),
        ),
      ],
    );
  }
}
