import 'package:flutter/foundation.dart';

import 'daily_goal.dart';

/// Totals of all activities logged on one day.
@immutable
class DailySummary {
  /// Creates a summary.
  const DailySummary({
    required this.date,
    this.steps = 0,
    this.calories = 0,
    this.minutes = 0,
    this.workouts = 0,
  });

  /// An empty day.
  factory DailySummary.empty(DateTime date) => DailySummary(date: date);

  final DateTime date;
  final int steps;
  final int calories;
  final int minutes;
  final int workouts;

  /// Whether nothing was logged on this day.
  bool get isEmpty => workouts == 0;

  /// A day counts toward the streak when the steps OR active-minutes goal
  /// was reached.
  bool meetsGoal(DailyGoal goal) =>
      steps >= goal.steps || minutes >= goal.minutes;

  /// Progress toward a goal, clamped to `0..1` for drawing rings.
  static double ratio(int value, int goal) =>
      goal <= 0 ? 0 : (value / goal).clamp(0, 1).toDouble();
}
