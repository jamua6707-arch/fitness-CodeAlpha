import 'package:flutter/foundation.dart';

/// The user's daily targets.
@immutable
class DailyGoal {
  /// Creates a goal set.
  const DailyGoal({
    required this.steps,
    required this.calories,
    required this.minutes,
  });

  /// Builds goals from a profile row.
  factory DailyGoal.fromMap(Map<String, Object?> map) => DailyGoal(
    steps: map[columnSteps] as int? ?? defaults.steps,
    calories: map[columnCalories] as int? ?? defaults.calories,
    minutes: map[columnMinutes] as int? ?? defaults.minutes,
  );

  /// Sensible defaults suggested during onboarding.
  static const DailyGoal defaults = DailyGoal(
    steps: 8000,
    calories: 500,
    minutes: 30,
  );

  static const String columnSteps = 'step_goal';
  static const String columnCalories = 'calorie_goal';
  static const String columnMinutes = 'minutes_goal';

  final int steps;
  final int calories;
  final int minutes;

  /// Converts the goals to profile columns.
  Map<String, Object?> toMap() => {
    columnSteps: steps,
    columnCalories: calories,
    columnMinutes: minutes,
  };

  /// Returns a copy with the given fields replaced.
  DailyGoal copyWith({int? steps, int? calories, int? minutes}) => DailyGoal(
    steps: steps ?? this.steps,
    calories: calories ?? this.calories,
    minutes: minutes ?? this.minutes,
  );

  @override
  bool operator ==(Object other) =>
      other is DailyGoal &&
      other.steps == steps &&
      other.calories == calories &&
      other.minutes == minutes;

  @override
  int get hashCode => Object.hash(steps, calories, minutes);
}
