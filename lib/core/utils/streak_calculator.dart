import '../../data/models/daily_goal.dart';
import '../../data/models/daily_summary.dart';

/// Computes the goal-completion streak.
abstract final class StreakCalculator {
  /// Counts consecutive goal-meeting days, newest first.
  ///
  /// [days] must be consecutive and ordered oldest first, ending today.
  /// Today is still "in progress", so if today's goal is not yet met the
  /// streak is counted from yesterday instead of being reset to zero.
  static int calculate(List<DailySummary> days, DailyGoal goal) {
    if (days.isEmpty) return 0;
    var index = days.length - 1;
    if (!days[index].meetsGoal(goal)) index--;

    var streak = 0;
    while (index >= 0 && days[index].meetsGoal(goal)) {
      streak++;
      index--;
    }
    return streak;
  }
}
