import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/daily_goal.dart';
import '../../../data/models/daily_summary.dart';
import '../../../data/models/weekly_summary.dart';

/// Bar chart of the last 7 days with a Steps / Calories toggle and a dashed
/// goal line.
class WeeklyBarChartCard extends StatefulWidget {
  /// Creates the card.
  const WeeklyBarChartCard({super.key, required this.week, required this.goal});

  final WeeklySummary week;
  final DailyGoal goal;

  @override
  State<WeeklyBarChartCard> createState() => _WeeklyBarChartCardState();
}

class _WeeklyBarChartCardState extends State<WeeklyBarChartCard> {
  Metric _metric = Metric.steps;

  int _valueOf(DailySummary day) =>
      _metric == Metric.steps ? day.steps : day.calories;

  int get _goalValue =>
      _metric == Metric.steps ? widget.goal.steps : widget.goal.calories;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = widget.week.days;
    final peak = days.map(_valueOf).fold(_goalValue, math.max);
    final maxY = peak * 1.15;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<Metric>(
            showSelectedIcon: false,
            segments: [
              for (final metric in const [Metric.steps, Metric.calories])
                ButtonSegment(
                  value: metric,
                  label: Text(metric.label),
                  icon: FaIcon(metric.icon, size: AppSizes.iconSm),
                ),
            ],
            selected: {_metric},
            onSelectionChanged: (selection) =>
                setState(() => _metric = selection.first),
          ),
          AppSpacing.gapLg,
          SizedBox(
            height: AppSizes.chartHeight,
            child: BarChart(
              BarChartData(
                maxY: maxY <= 0 ? 1 : maxY,
                alignment: BarChartAlignment.spaceAround,
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                extraLinesData: ExtraLinesData(
                  horizontalLines: [
                    HorizontalLine(
                      y: _goalValue.toDouble(),
                      color: theme.colorScheme.onSurfaceVariant,
                      strokeWidth: 1,
                      dashArray: const [6, 4],
                    ),
                  ],
                ),
                titlesData: _titles(theme, days),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => theme.colorScheme.inverseSurface,
                    getTooltipItem: (group, _, rod, _) => BarTooltipItem(
                      Formatters.number(rod.toY.round()),
                      theme.textTheme.labelLarge!.copyWith(
                        color: theme.colorScheme.onInverseSurface,
                      ),
                    ),
                  ),
                ),
                barGroups: [
                  for (final (index, day) in days.indexed)
                    BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: _valueOf(day).toDouble(),
                          width: AppSizes.barWidth,
                          color: _metric.color.withValues(
                            alpha: index == days.length - 1 ? 1 : 0.55,
                          ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppRadius.sm),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              duration: AppDurations.medium,
            ),
          ),
          AppSpacing.gapSm,
          Text(
            '${AppStrings.weeklyTotals}: '
            '${Formatters.number(_metric == Metric.steps ? widget.week.totalSteps : widget.week.totalCalories)}',
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  FlTitlesData _titles(ThemeData theme, List<DailySummary> days) {
    return FlTitlesData(
      topTitles: const AxisTitles(),
      rightTitles: const AxisTitles(),
      leftTitles: const AxisTitles(),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: AppSpacing.lg + AppSpacing.xs,
          getTitlesWidget: (value, meta) {
            final index = value.toInt();
            if (index < 0 || index >= days.length) {
              return const SizedBox.shrink();
            }
            return SideTitleWidget(
              meta: meta,
              child: Text(
                AppDateUtils.formatWeekday(days[index].date),
                style: theme.textTheme.labelSmall,
              ),
            );
          },
        ),
      ),
    );
  }
}
