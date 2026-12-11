import 'package:sqflite/sqflite.dart';

import '../../core/utils/date_utils.dart';
import '../../core/utils/streak_calculator.dart';
import '../database/database_helper.dart';
import '../models/activity.dart';
import '../models/activity_type.dart';
import '../models/daily_goal.dart';
import '../models/daily_summary.dart';
import '../models/weekly_summary.dart';

/// Storage-agnostic contract for activities.
///
/// The UI depends only on this interface, so SQLite can later be swapped for
/// Firebase (or anything else) without touching any widget.
abstract interface class ActivityRepository {
  /// Saves a new activity and returns it with its generated id.
  Future<Activity> add(Activity activity);

  /// Saves several activities at once (used by the sample-data seeder).
  Future<void> addAll(List<Activity> activities);

  /// Updates an existing activity.
  Future<void> update(Activity activity);

  /// Deletes the activity with [id].
  Future<void> delete(int id);

  /// Deletes every activity.
  Future<void> clearAll();

  /// Activities logged on [date].
  Future<List<Activity>> getByDate(DateTime date);

  /// Activities between [start] and [end] (inclusive), newest first.
  Future<List<Activity>> getRange(DateTime start, DateTime end);

  /// The [limit] most recent activities.
  Future<List<Activity>> getRecent({int limit = 5});

  /// All activities, newest first, optionally filtered by [type].
  Future<List<Activity>> getAll({ActivityType? type});

  /// One [DailySummary] per day from [start] to [end], including empty days.
  Future<List<DailySummary>> getDailyTotals(DateTime start, DateTime end);

  /// The last seven days ending at [end] plus the goal streak.
  Future<WeeklySummary> getWeeklySummary({
    required DailyGoal goal,
    DateTime? end,
  });
}

/// SQLite implementation of [ActivityRepository].
class SqliteActivityRepository implements ActivityRepository {
  /// Creates the repository on top of [DatabaseHelper].
  SqliteActivityRepository(this._helper);

  final DatabaseHelper _helper;

  /// How many days back the streak calculation looks.
  static const int streakLookbackDays = 90;

  static const String _newestFirst =
      '${Activity.columnDate} DESC, ${Activity.columnCreatedAt} DESC';

  Future<Database> get _db => _helper.database;

  @override
  Future<Activity> add(Activity activity) async {
    final db = await _db;
    final id = await db.insert(Activity.table, activity.toMap());
    return activity.copyWith(id: id);
  }

  @override
  Future<void> addAll(List<Activity> activities) async {
    final db = await _db;
    final batch = db.batch();
    for (final activity in activities) {
      batch.insert(Activity.table, activity.toMap());
    }
    await batch.commit(noResult: true);
  }

  @override
  Future<void> update(Activity activity) async {
    if (activity.id == null) {
      throw ArgumentError('Cannot update an activity without an id');
    }
    final db = await _db;
    await db.update(
      Activity.table,
      activity.toMap(),
      where: '${Activity.columnId} = ?',
      whereArgs: [activity.id],
    );
  }

  @override
  Future<void> delete(int id) async {
    final db = await _db;
    await db.delete(
      Activity.table,
      where: '${Activity.columnId} = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> clearAll() async {
    final db = await _db;
    await db.delete(Activity.table);
  }

  @override
  Future<List<Activity>> getByDate(DateTime date) => getRange(date, date);

  @override
  Future<List<Activity>> getRange(DateTime start, DateTime end) async {
    final db = await _db;
    final rows = await db.query(
      Activity.table,
      where: '${Activity.columnDate} BETWEEN ? AND ?',
      whereArgs: [AppDateUtils.toStorage(start), AppDateUtils.toStorage(end)],
      orderBy: _newestFirst,
    );
    return rows.map(Activity.fromMap).toList();
  }

  @override
  Future<List<Activity>> getRecent({int limit = 5}) async {
    final db = await _db;
    final rows = await db.query(
      Activity.table,
      orderBy: _newestFirst,
      limit: limit,
    );
    return rows.map(Activity.fromMap).toList();
  }

  @override
  Future<List<Activity>> getAll({ActivityType? type}) async {
    final db = await _db;
    final rows = await db.query(
      Activity.table,
      where: type == null ? null : '${Activity.columnType} = ?',
      whereArgs: type == null ? null : [type.name],
      orderBy: _newestFirst,
    );
    return rows.map(Activity.fromMap).toList();
  }

  @override
  Future<List<DailySummary>> getDailyTotals(
    DateTime start,
    DateTime end,
  ) async {
    final db = await _db;
    final rows = await db.rawQuery(
      '''
      SELECT ${Activity.columnDate} AS day,
             SUM(${Activity.columnSteps}) AS steps,
             SUM(${Activity.columnCalories}) AS calories,
             SUM(${Activity.columnDuration}) AS minutes,
             COUNT(*) AS workouts
      FROM ${Activity.table}
      WHERE ${Activity.columnDate} BETWEEN ? AND ?
      GROUP BY ${Activity.columnDate}
      ''',
      [AppDateUtils.toStorage(start), AppDateUtils.toStorage(end)],
    );

    final byDay = {
      for (final row in rows)
        row['day']! as String: DailySummary(
          date: AppDateUtils.fromStorage(row['day']! as String),
          steps: row['steps'] as int? ?? 0,
          calories: row['calories'] as int? ?? 0,
          minutes: row['minutes'] as int? ?? 0,
          workouts: row['workouts'] as int? ?? 0,
        ),
    };

    final dayCount =
        AppDateUtils.dateOnly(
          end,
        ).difference(AppDateUtils.dateOnly(start)).inDays +
        1;
    return AppDateUtils.lastDays(dayCount, end: end)
        .map(
          (day) =>
              byDay[AppDateUtils.toStorage(day)] ?? DailySummary.empty(day),
        )
        .toList();
  }

  @override
  Future<WeeklySummary> getWeeklySummary({
    required DailyGoal goal,
    DateTime? end,
  }) async {
    final last = AppDateUtils.dateOnly(end ?? DateTime.now());
    final first = DateTime(
      last.year,
      last.month,
      last.day - streakLookbackDays,
    );
    final history = await getDailyTotals(first, last);
    return WeeklySummary(
      days: history.sublist(history.length - DateTime.daysPerWeek),
      streak: StreakCalculator.calculate(history, goal),
    );
  }
}
