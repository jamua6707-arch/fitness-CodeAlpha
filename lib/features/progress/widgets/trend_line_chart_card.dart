import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/daily_goal.dart';
import '../../../data/models/daily_summary.dart';
import '../../../data/models/weekly_summary.dart';

/// Curved line chart of a chosen metric over the last 7 days.
class TrendLineChartCard extends StatefulWidget {
  /// Creates the card.
  const TrendLineChartCard({super.key, required this.week, required this.goal});

  final WeeklySummary week;
  final DailyGoal goal;

  @override
  State<TrendLineChartCard> createState() => _TrendLineChartCardState();
}

class _TrendLineChartCardState extends State<TrendLineChartCard> {
  Metric _metric = Metric.minutes;

  int _valueOf(DailySummary day) => switch (_metric) {
    Metric.steps => day.steps,
    Metric.calories => day.calories,
    Metric.minutes => day.minutes,
  };

  int get _goalValue => switch (_metric) {
    Metric.steps => widget.goal.steps,
    Metric.calories => widget.goal.calories,
    Metric.minutes => widget.goal.minutes,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = widget.week.days;
    final peak = days.map(_valueOf).fold(_goalValue, math.max);
    final color = _metric.color;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final metric in Metric.values)
                ChoiceChip(
                  label: Text(metric.label),
                  selected: metric == _metric,
                  onSelected: (_) => setState(() => _metric = metric),
                ),
            ],
          ),
          AppSpacing.gapLg,
          SizedBox(
            height: AppSizes.chartHeight,
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: math.max(peak * 1.2, 1),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: theme.colorScheme.outline, strokeWidth: 1),
                ),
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
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) => theme.colorScheme.inverseSurface,
                    getTooltipItems: (spots) => [
                      for (final spot in spots)
                        LineTooltipItem(
                          Formatters.number(spot.y.round()),
                          theme.textTheme.labelLarge!.copyWith(
                            color: theme.colorScheme.onInverseSurface,
                          ),
                        ),
                    ],
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      for (final (index, day) in days.indexed)
                        FlSpot(index.toDouble(), _valueOf(day).toDouble()),
                    ],
                    isCurved: true,
                    preventCurveOverShooting: true,
                    color: color,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          color.withValues(alpha: 0.3),
                          color.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              duration: AppDurations.medium,
            ),
          ),
        ],
      ),
    );
  }

  FlTitlesData _titles(ThemeData theme, List<DailySummary> days) {
    final style = theme.textTheme.labelSmall;
    return FlTitlesData(
      topTitles: const AxisTitles(),
      rightTitles: const AxisTitles(),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: AppSpacing.xl + AppSpacing.sm,
          getTitlesWidget: (value, meta) => value == meta.max
              ? const SizedBox.shrink()
              : SideTitleWidget(
                  meta: meta,
                  child: Text(Formatters.compact(value), style: style),
                ),
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          interval: 1,
          reservedSize: AppSpacing.lg + AppSpacing.xs,
          getTitlesWidget: (value, meta) {
            final index = value.toInt();
            if (index < 0 || index >= days.length || value != index) {
              return const SizedBox.shrink();
            }
            return SideTitleWidget(
              meta: meta,
              child: Text(
                AppDateUtils.formatWeekday(days[index].date),
                style: style,
              ),
            );
          },
        ),
      ),
    );
  }
}
