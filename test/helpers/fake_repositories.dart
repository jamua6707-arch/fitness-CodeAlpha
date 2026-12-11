import 'package:codealpha_fitness_tracker/core/utils/date_utils.dart';
import 'package:codealpha_fitness_tracker/core/utils/streak_calculator.dart';
import 'package:codealpha_fitness_tracker/data/models/activity.dart';
import 'package:codealpha_fitness_tracker/data/models/activity_type.dart';
import 'package:codealpha_fitness_tracker/data/models/daily_goal.dart';
import 'package:codealpha_fitness_tracker/data/models/daily_summary.dart';
import 'package:codealpha_fitness_tracker/data/models/user_profile.dart';
import 'package:codealpha_fitness_tracker/data/models/weekly_summary.dart';
import 'package:codealpha_fitness_tracker/data/repositories/activity_repository.dart';
import 'package:codealpha_fitness_tracker/data/repositories/profile_repository.dart';

/// In-memory [ActivityRepository] for widget tests.
class FakeActivityRepository implements ActivityRepository {
  FakeActivityRepository([List<Activity>? seed]) : _items = [...?seed];

  final List<Activity> _items;
  int _nextId = 1000;

  List<Activity> get _sorted =>
      [..._items]..sort((a, b) => b.date.compareTo(a.date));

  @override
  Future<Activity> add(Activity activity) async {
    final saved = activity.copyWith(id: activity.id ?? _nextId++);
    _items.add(saved);
    return saved;
  }

  @override
  Future<void> addAll(List<Activity> activities) async =>
      activities.forEach(add);

  @override
  Future<void> update(Activity activity) async {
    _items[_items.indexWhere((a) => a.id == activity.id)] = activity;
  }

  @override
  Future<void> delete(int id) async => _items.removeWhere((a) => a.id == id);

  @override
  Future<void> clearAll() async => _items.clear();

  @override
  Future<List<Activity>> getByDate(DateTime date) => getRange(date, date);

  @override
  Future<List<Activity>> getRange(DateTime start, DateTime end) async => _sorted
      .where(
        (a) =>
            !a.date.isBefore(AppDateUtils.dateOnly(start)) &&
            !a.date.isAfter(AppDateUtils.dateOnly(end)),
      )
      .toList();

  @override
  Future<List<Activity>> getRecent({int limit = 5}) async =>
      _sorted.take(limit).toList();

  @override
  Future<List<Activity>> getAll({ActivityType? type}) async =>
      _sorted.where((a) => type == null || a.type == type).toList();

  @override
  Future<List<DailySummary>> getDailyTotals(
    DateTime start,
    DateTime end,
  ) async {
    final count = AppDateUtils.dateOnly(
      end,
    ).difference(AppDateUtils.dateOnly(start)).inDays;
    return [
      for (final day in AppDateUtils.lastDays(count + 1, end: end))
        _summaryFor(day),
    ];
  }

  DailySummary _summaryFor(DateTime day) {
    final items = _items.where((a) => AppDateUtils.isSameDay(a.date, day));
    return DailySummary(
      date: day,
      steps: items.fold(0, (s, a) => s + a.steps),
      calories: items.fold(0, (s, a) => s + a.calories),
      minutes: items.fold(0, (s, a) => s + a.durationMin),
      workouts: items.length,
    );
  }

  @override
  Future<WeeklySummary> getWeeklySummary({
    required DailyGoal goal,
    DateTime? end,
  }) async {
    final last = AppDateUtils.dateOnly(end ?? DateTime.now());
    final days = await getDailyTotals(
      last.subtract(const Duration(days: 6)),
      last,
    );
    return WeeklySummary(
      days: days,
      streak: StreakCalculator.calculate(days, goal),
    );
  }
}

/// In-memory [ProfileRepository] for widget tests.
class FakeProfileRepository implements ProfileRepository {
  FakeProfileRepository([this._profile]);

  UserProfile? _profile;

  @override
  Future<UserProfile?> getProfile() async => _profile;

  @override
  Future<void> saveProfile(UserProfile profile) async => _profile = profile;
}
