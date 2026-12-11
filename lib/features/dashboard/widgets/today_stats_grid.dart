import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../data/models/daily_summary.dart';

/// Today's totals as stat cards: 2 per row on phones, 4 on tablets.
class TodayStatsGrid extends StatelessWidget {
  /// Creates the grid.
  const TodayStatsGrid({super.key, required this.summary});

  final DailySummary summary;

  @override
  Widget build(BuildContext context) {
    final cards = [
      StatCard(
        icon: Metric.steps.icon,
        color: Metric.steps.color,
        value: Formatters.number(summary.steps),
        label: AppStrings.steps,
      ),
      StatCard(
        icon: Metric.calories.icon,
        color: Metric.calories.color,
        value: '${Formatters.number(summary.calories)} ${AppStrings.kcal}',
        label: AppStrings.calories,
      ),
      StatCard(
        icon: Metric.minutes.icon,
        color: Metric.minutes.color,
        value: '${summary.minutes} ${AppStrings.minutesShort}',
        label: AppStrings.activeMinutes,
      ),
      StatCard(
        icon: FontAwesomeIcons.dumbbell,
        color: AppColors.water,
        value: '${summary.workouts}',
        label: AppStrings.workouts,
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
