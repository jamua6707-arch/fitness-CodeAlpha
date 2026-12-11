import 'dart:math';

import '../../core/utils/date_utils.dart';
import '../models/activity.dart';
import '../models/activity_type.dart';

/// Generates realistic demo activities so charts look good in a demo video.
abstract final class SampleData {
  static const int _days = 14;

  /// A walk plus (usually) one workout for each of the last [_days] days.
  ///
  /// A fixed [seed] keeps the output deterministic.
  static List<Activity> generate({DateTime? today, int seed = 42}) {
    final random = Random(seed);
    final now = DateTime.now();
    final days = AppDateUtils.lastDays(_days, end: today);
    final activities = <Activity>[];

    for (final day in days) {
      // A daily walk keeps step charts realistic…
      final walk = 20 + random.nextInt(35);
      activities.add(
        _build(ActivityType.walking, walk, day, now, activities.length, random),
      );
      // …plus a workout on most days.
      if (random.nextDouble() < 0.75) {
        final type = _types[random.nextInt(_types.length)];
        final minutes = 20 + random.nextInt(45);
        activities.add(
          _build(
            type,
            minutes,
            day,
            now,
            activities.length,
            random,
          ).copyWith(note: _notes[random.nextInt(_notes.length)]),
        );
      }
    }
    return activities;
  }

  static Activity _build(
    ActivityType type,
    int minutes,
    DateTime day,
    DateTime now,
    int index,
    Random random,
  ) => Activity(
    type: type,
    durationMin: minutes,
    calories: (minutes * _caloriesPerMinute(type)).round(),
    steps: _stepsFor(type, minutes, random),
    date: day,
    createdAt: now.subtract(Duration(minutes: index)),
  );

  static const List<ActivityType> _types = [
    ActivityType.running,
    ActivityType.running,
    ActivityType.cycling,
    ActivityType.gym,
    ActivityType.swimming,
    ActivityType.yoga,
  ];

  static const List<String> _notes = [
    'Felt great today!',
    'Morning session',
    'Tough but worth it',
    'Easy recovery pace',
    'New personal best',
  ];

  static double _caloriesPerMinute(ActivityType type) => switch (type) {
    ActivityType.running => 11,
    ActivityType.cycling => 8.5,
    ActivityType.swimming => 9.5,
    ActivityType.gym => 7,
    ActivityType.walking => 4.5,
    ActivityType.yoga => 3.5,
    ActivityType.other => 5,
  };

  static int _stepsFor(ActivityType type, int minutes, Random random) =>
      switch (type) {
        ActivityType.running => minutes * (150 + random.nextInt(30)),
        ActivityType.walking => minutes * (100 + random.nextInt(20)),
        _ => 0,
      };
}
