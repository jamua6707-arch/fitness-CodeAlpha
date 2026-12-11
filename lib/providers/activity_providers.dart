import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/date_utils.dart';
import '../data/models/activity.dart';
import '../data/models/activity_type.dart';
import '../data/models/daily_summary.dart';
import '../data/models/weekly_summary.dart';
import '../data/seed/sample_data.dart';
import 'profile_providers.dart';
import 'repository_providers.dart';

/// A counter bumped after every write. All read providers watch it, so they
/// refresh automatically whenever activities change.
class DataRevision extends Notifier<int> {
  @override
  int build() => 0;

  /// Signals that stored activities changed.
  void bump() => state++;
}

/// See [DataRevision].
final dataRevisionProvider = NotifierProvider<DataRevision, int>(
  DataRevision.new,
);

/// Totals for today.
final todaySummaryProvider = FutureProvider<DailySummary>((ref) async {
  ref.watch(dataRevisionProvider);
  final today = AppDateUtils.today();
  final days = await ref
      .watch(activityRepositoryProvider)
      .getDailyTotals(today, today);
  return days.single;
});

/// The last seven days plus the goal streak.
final weeklySummaryProvider = FutureProvider<WeeklySummary>((ref) {
  ref.watch(dataRevisionProvider);
  final goal = ref.watch(dailyGoalProvider);
  return ref.watch(activityRepositoryProvider).getWeeklySummary(goal: goal);
});

/// The five most recent activities for the dashboard.
final recentActivitiesProvider = FutureProvider<List<Activity>>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(activityRepositoryProvider).getRecent();
});

/// The activity-type filter on the History screen (`null` = all).
class HistoryFilter extends Notifier<ActivityType?> {
  @override
  ActivityType? build() => null;

  /// Selects a filter.
  void select(ActivityType? type) => state = type;
}

/// See [HistoryFilter].
final historyFilterProvider = NotifierProvider<HistoryFilter, ActivityType?>(
  HistoryFilter.new,
);

/// All activities matching the current history filter.
final historyProvider = FutureProvider<List<Activity>>((ref) {
  ref.watch(dataRevisionProvider);
  final filter = ref.watch(historyFilterProvider);
  return ref.watch(activityRepositoryProvider).getAll(type: filter);
});

/// Write operations. Widgets call these; they never touch the database.
class ActivityController extends Notifier<void> {
  @override
  void build() {}

  Future<T> _write<T>(Future<T> Function() action) async {
    final result = await action();
    ref.read(dataRevisionProvider.notifier).bump();
    return result;
  }

  /// Adds a new activity.
  Future<Activity> add(Activity activity) =>
      _write(() => ref.read(activityRepositoryProvider).add(activity));

  /// Updates an existing activity.
  Future<void> edit(Activity activity) =>
      _write(() => ref.read(activityRepositoryProvider).update(activity));

  /// Deletes an activity.
  Future<void> remove(Activity activity) async {
    final id = activity.id;
    if (id == null) return;
    await _write(() => ref.read(activityRepositoryProvider).delete(id));
  }

  /// Re-inserts a deleted activity (Undo), keeping its original id.
  Future<void> restore(Activity activity) =>
      _write(() => ref.read(activityRepositoryProvider).add(activity));

  /// Deletes every activity.
  Future<void> clearAll() =>
      _write(() => ref.read(activityRepositoryProvider).clearAll());

  /// Inserts two weeks of demo data.
  Future<void> loadSampleData() => _write(
    () => ref.read(activityRepositoryProvider).addAll(SampleData.generate()),
  );
}

/// See [ActivityController].
final activityControllerProvider = NotifierProvider<ActivityController, void>(
  ActivityController.new,
);
