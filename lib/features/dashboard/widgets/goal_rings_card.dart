import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../data/models/daily_goal.dart';
import '../../../data/models/daily_summary.dart';

/// Three animated rings: steps, calories and active minutes vs. goals.
class GoalRingsCard extends StatelessWidget {
  /// Creates the card.
  const GoalRingsCard({super.key, required this.summary, required this.goal});

  final DailySummary summary;
  final DailyGoal goal;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _GoalRing(
              metric: Metric.steps,
              value: summary.steps,
              goal: goal.steps,
            ),
          ),
          Expanded(
            child: _GoalRing(
              metric: Metric.calories,
              value: summary.calories,
              goal: goal.calories,
            ),
          ),
          Expanded(
            child: _GoalRing(
              metric: Metric.minutes,
              value: summary.minutes,
              goal: goal.minutes,
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalRing extends StatelessWidget {
  const _GoalRing({
    required this.metric,
    required this.value,
    required this.goal,
  });

  final Metric metric;
  final int value;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final ratio = goal <= 0 ? 0.0 : value / goal;

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = math.min(
          constraints.maxWidth - AppSpacing.sm,
          AppSizes.ringSize,
        );
        return Column(
          children: [
            Semantics(
              label: '${metric.label} ${Formatters.percent(ratio)}',
              child: ProgressRing(
                progress: ratio,
                color: metric.color,
                size: size,
                strokeWidth: size * 0.1,
                child: FittedBox(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    child: Text(
                      Formatters.percent(ratio),
                      style: text.titleMedium,
                    ),
                  ),
                ),
              ),
            ),
            AppSpacing.gapSm,
            Text(metric.label, style: text.labelLarge, maxLines: 1),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${Formatters.number(value)} ${AppStrings.goalReachedOf} '
                '${Formatters.number(goal)}',
                style: text.bodySmall,
              ),
            ),
          ],
        );
      },
    );
  }
}
