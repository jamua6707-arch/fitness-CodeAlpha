import 'package:codealpha_fitness_tracker/core/utils/streak_calculator.dart';
import 'package:codealpha_fitness_tracker/core/utils/validators.dart';
import 'package:codealpha_fitness_tracker/data/models/activity.dart';
import 'package:codealpha_fitness_tracker/data/models/activity_type.dart';
import 'package:codealpha_fitness_tracker/data/models/daily_goal.dart';
import 'package:codealpha_fitness_tracker/data/models/daily_summary.dart';
import 'package:codealpha_fitness_tracker/data/models/user_profile.dart';
import 'package:codealpha_fitness_tracker/data/models/weekly_summary.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final activity = Activity(
    id: 7,
    type: ActivityType.cycling,
    durationMin: 45,
    calories: 380,
    date: DateTime(2026, 12, 7),
    note: 'Hill repeats',
    createdAt: DateTime.fromMillisecondsSinceEpoch(1700000000000),
  );

  group('Activity', () {
    test('toMap / fromMap round trip keeps every field', () {
      final restored = Activity.fromMap(activity.toMap());
      expect(restored, activity);
    });

    test('toMap stores the date as yyyy-MM-dd and the type by name', () {
      final map = activity.toMap();
      expect(map[Activity.columnDate], '2026-12-07');
      expect(map[Activity.columnType], 'cycling');
    });

    test('blank notes are stored as null', () {
      final map = activity.copyWith(note: '   ').toMap();
      expect(map[Activity.columnNote], isNull);
    });

    test('copyWith replaces only the given fields', () {
      final copy = activity.copyWith(durationMin: 60, calories: 500);
      expect(copy.durationMin, 60);
      expect(copy.calories, 500);
      expect(copy.type, activity.type);
      expect(copy.id, activity.id);
    });

    test('unknown stored type falls back to other', () {
      expect(ActivityType.fromName('parkour'), ActivityType.other);
    });
  });

  group('DailyGoal & UserProfile', () {
    test('DailyGoal round trip', () {
      const goal = DailyGoal(steps: 10000, calories: 600, minutes: 45);
      expect(DailyGoal.fromMap(goal.toMap()), goal);
    });

    test('UserProfile round trip including theme mode', () {
      const profile = UserProfile(
        name: 'Amina',
        goal: DailyGoal.defaults,
        themeMode: ThemeMode.dark,
      );
      expect(UserProfile.fromMap(profile.toMap()), profile);
    });
  });

  group('WeeklySummary', () {
    final days = [
      for (var i = 1; i <= 7; i++)
        DailySummary(
          date: DateTime(2026, 12, i),
          steps: i * 1000,
          calories: i * 100,
          minutes: i == 3 ? 90 : 10,
          workouts: 1,
        ),
    ];
    final week = WeeklySummary(days: days);

    test('totals and averages', () {
      expect(week.totalSteps, 28000);
      expect(week.totalCalories, 2800);
      expect(week.averageSteps, 4000);
    });

    test('best day is the one with most active minutes', () {
      expect(week.bestDay?.date, DateTime(2026, 12, 3));
    });

    test('empty week has no best day', () {
      final empty = WeeklySummary(
        days: [DailySummary.empty(DateTime(2026, 12))],
      );
      expect(empty.isEmpty, isTrue);
      expect(empty.bestDay, isNull);
    });
  });

  group('StreakCalculator', () {
    const goal = DailyGoal(steps: 5000, calories: 300, minutes: 30);
    DailySummary day(int d, {int minutes = 0}) =>
        DailySummary(date: DateTime(2026, 12, d), minutes: minutes);

    test('counts consecutive goal days ending today', () {
      final days = [day(1), day(2, minutes: 40), day(3, minutes: 35)];
      expect(StreakCalculator.calculate(days, goal), 2);
    });

    test('an unfinished today does not break the streak', () {
      final days = [day(1, minutes: 40), day(2, minutes: 40), day(3)];
      expect(StreakCalculator.calculate(days, goal), 2);
    });

    test('a missed yesterday resets the streak', () {
      final days = [day(1, minutes: 40), day(2), day(3)];
      expect(StreakCalculator.calculate(days, goal), 0);
    });
  });

  group('Validators', () {
    test('positiveInt', () {
      expect(Validators.positiveInt('', max: 10), isNotNull);
      expect(Validators.positiveInt('abc', max: 10), isNotNull);
      expect(Validators.positiveInt('0', max: 10), isNotNull);
      expect(Validators.positiveInt('11', max: 10), isNotNull);
      expect(Validators.positiveInt('5', max: 10), isNull);
    });

    test('optionalInt allows empty', () {
      expect(Validators.optionalInt('', max: 10), isNull);
      expect(Validators.optionalInt('0', max: 10), isNull);
      expect(Validators.optionalInt('x', max: 10), isNotNull);
    });

    test('name', () {
      expect(Validators.name(' '), isNotNull);
      expect(Validators.name('A'), isNotNull);
      expect(Validators.name('Amina'), isNull);
    });
  });
}
