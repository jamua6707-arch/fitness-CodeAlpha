import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../data/models/weekly_summary.dart';

/// Daily averages plus the best day of the week.
class InsightCards extends StatelessWidget {
  /// Creates the cards.
  const InsightCards({super.key, required this.week});

  final WeeklySummary week;

  @override
  Widget build(BuildContext context) {
    final best = week.bestDay;
    final cards = [
      StatCard(
        icon: Metric.steps.icon,
        color: Metric.steps.color,
        value: Formatters.number(week.averageSteps),
        label: '${AppStrings.steps} / ${AppStrings.day}',
      ),
      StatCard(
        icon: Metric.calories.icon,
        color: Metric.calories.color,
        value: '${Formatters.number(week.averageCalories)} ${AppStrings.kcal}',
        label: '${AppStrings.calories} / ${AppStrings.day}',
      ),
      StatCard(
        icon: Metric.minutes.icon,
        color: Metric.minutes.color,
        value: '${week.averageMinutes} ${AppStrings.minutesShort}',
        label: '${AppStrings.activeMinutes} / ${AppStrings.day}',
      ),
      StatCard(
        icon: FontAwesomeIcons.trophy,
        color: AppColors.warning,
        value: best == null
            ? AppStrings.noBestDay
            : AppDateUtils.formatWeekday(best.date),
        label: best == null
            ? AppStrings.bestDay
            : '${AppStrings.bestDay} • ${best.minutes} ${AppStrings.minutesShort}',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= AppSpacing.tabletBreakpoint
            ? 4
            : 2;
        final width =
            (constraints.maxWidth - AppSpacing.sm * (columns - 1)) / columns;
        return Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final card in cards) SizedBox(width: width, child: card),
          ],
        );
      },
    );
  }
}
