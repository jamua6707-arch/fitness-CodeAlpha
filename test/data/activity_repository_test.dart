import 'package:codealpha_fitness_tracker/data/database/database_helper.dart';
import 'package:codealpha_fitness_tracker/data/models/activity.dart';
import 'package:codealpha_fitness_tracker/data/models/activity_type.dart';
import 'package:codealpha_fitness_tracker/data/models/daily_goal.dart';
import 'package:codealpha_fitness_tracker/data/models/user_profile.dart';
import 'package:codealpha_fitness_tracker/data/repositories/activity_repository.dart';
import 'package:codealpha_fitness_tracker/data/repositories/profile_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  late DatabaseHelper helper;
  late SqliteActivityRepository repository;

  final today = DateTime(2026, 12, 10);
  Activity make(
    ActivityType type, {
    required DateTime date,
    int minutes = 30,
    int calories = 200,
    int steps = 0,
  }) => Activity(
    type: type,
    durationMin: minutes,
    calories: calories,
    steps: steps,
    date: date,
    createdAt: DateTime.now(),
  );

  setUpAll(sqfliteFfiInit);

  setUp(() {
    helper = DatabaseHelper(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    repository = SqliteActivityRepository(helper);
  });

  tearDown(() => helper.close());

  test('add assigns an id and getByDate returns it', () async {
    final saved = await repository.add(
      make(ActivityType.running, date: today, steps: 4000),
    );
    expect(saved.id, isNotNull);

    final result = await repository.getByDate(today);
    expect(result, [saved]);
  });

  test('update changes stored values', () async {
    final saved = await repository.add(make(ActivityType.gym, date: today));
    await repository.update(saved.copyWith(durationMin: 75));

    final result = await repository.getByDate(today);
    expect(result.single.durationMin, 75);
  });

  test('delete removes the activity', () async {
    final saved = await repository.add(make(ActivityType.yoga, date: today));
    await repository.delete(saved.id!);
    expect(await repository.getByDate(today), isEmpty);
  });

  test('getRange is inclusive and newest first', () async {
    for (var d = 5; d <= 12; d++) {
      await repository.add(
        make(ActivityType.walking, date: DateTime(2026, 12, d)),
      );
    }
    final result = await repository.getRange(
      DateTime(2026, 12, 6),
      DateTime(2026, 12, 9),
    );
    expect(result.map((a) => a.date.day), [9, 8, 7, 6]);
  });

  test('getAll filters by type', () async {
    await repository.add(make(ActivityType.running, date: today));
    await repository.add(make(ActivityType.swimming, date: today));
    final result = await repository.getAll(type: ActivityType.swimming);
    expect(result.single.type, ActivityType.swimming);
  });

  test('getWeeklySummary fills empty days and sums totals', () async {
    await repository.add(
      make(ActivityType.running, date: today, minutes: 40, steps: 6000),
    );
    await repository.add(
      make(ActivityType.gym, date: today, minutes: 20, calories: 150),
    );
    await repository.add(
      make(
        ActivityType.walking,
        date: today.subtract(const Duration(days: 1)),
        minutes: 35,
      ),
    );

    final week = await repository.getWeeklySummary(
      goal: const DailyGoal(steps: 10000, calories: 500, minutes: 30),
      end: today,
    );

    expect(week.days, hasLength(7));
    expect(week.days.last.minutes, 60);
    expect(week.days.last.workouts, 2);
    expect(week.days.first.isEmpty, isTrue);
    expect(week.totalSteps, 6000);
    expect(week.totalCalories, 550);
    expect(week.streak, 2);
  });

  test('clearAll removes every activity', () async {
    await repository.addAll([
      make(ActivityType.running, date: today),
      make(ActivityType.cycling, date: today),
    ]);
    await repository.clearAll();
    expect(await repository.getAll(), isEmpty);
  });

  test('profile repository saves and replaces the single profile', () async {
    final profiles = SqliteProfileRepository(helper);
    expect(await profiles.getProfile(), isNull);

    const profile = UserProfile(name: 'Amina', goal: DailyGoal.defaults);
    await profiles.saveProfile(profile);
    await profiles.saveProfile(profile.copyWith(name: 'Amina N.'));

    expect((await profiles.getProfile())?.name, 'Amina N.');
  });
}
