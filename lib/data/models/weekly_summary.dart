import 'package:flutter/foundation.dart';

import 'daily_summary.dart';

/// Seven consecutive [DailySummary] values plus derived statistics.
@immutable
class WeeklySummary {
  /// Creates a summary from seven days, oldest first.
  const WeeklySummary({required this.days, this.streak = 0});

  /// Day-by-day totals, oldest first.
  final List<DailySummary> days;

  /// Consecutive days (ending today) where the daily goal was met.
  final int streak;

  int get totalSteps => days.fold(0, (sum, d) => sum + d.steps);
  int get totalCalories => days.fold(0, (sum, d) => sum + d.calories);
  int get totalMinutes => days.fold(0, (sum, d) => sum + d.minutes);
  int get totalWorkouts => days.fold(0, (sum, d) => sum + d.workouts);

  /// Whether nothing at all was logged this week.
  bool get isEmpty => totalWorkouts == 0;

  int get averageSteps => days.isEmpty ? 0 : totalSteps ~/ days.length;
  int get averageCalories => days.isEmpty ? 0 : totalCalories ~/ days.length;
  int get averageMinutes => days.isEmpty ? 0 : totalMinutes ~/ days.length;

  /// The day with the most active minutes, or `null` for an empty week.
  DailySummary? get bestDay {
    if (isEmpty) return null;
    return days.reduce((a, b) => b.minutes > a.minutes ? b : a);
  }
}
