import 'package:flutter/foundation.dart';

import '../../core/utils/date_utils.dart';
import 'activity_type.dart';

/// A single logged workout / activity.
@immutable
class Activity {
  /// Creates an activity. [id] is `null` until it is saved.
  const Activity({
    this.id,
    required this.type,
    required this.durationMin,
    required this.calories,
    this.steps = 0,
    required this.date,
    this.note,
    required this.createdAt,
  });

  /// Builds an activity from a database row.
  factory Activity.fromMap(Map<String, Object?> map) => Activity(
    id: map[columnId] as int?,
    type: ActivityType.fromName(map[columnType] as String?),
    durationMin: map[columnDuration] as int? ?? 0,
    calories: map[columnCalories] as int? ?? 0,
    steps: map[columnSteps] as int? ?? 0,
    date: AppDateUtils.fromStorage(map[columnDate]! as String),
    note: map[columnNote] as String?,
    createdAt: DateTime.fromMillisecondsSinceEpoch(
      map[columnCreatedAt] as int? ?? 0,
    ),
  );

  static const String table = 'activities';
  static const String columnId = 'id';
  static const String columnType = 'type';
  static const String columnDuration = 'duration_min';
  static const String columnCalories = 'calories';
  static const String columnSteps = 'steps';
  static const String columnDate = 'date';
  static const String columnNote = 'note';
  static const String columnCreatedAt = 'created_at';

  final int? id;
  final ActivityType type;
  final int durationMin;
  final int calories;
  final int steps;

  /// Calendar day of the activity (time is ignored).
  final DateTime date;
  final String? note;
  final DateTime createdAt;

  /// Converts the activity to a database row.
  Map<String, Object?> toMap() => {
    if (id != null) columnId: id,
    columnType: type.name,
    columnDuration: durationMin,
    columnCalories: calories,
    columnSteps: steps,
    columnDate: AppDateUtils.toStorage(date),
    columnNote: (note?.trim().isEmpty ?? true) ? null : note!.trim(),
    columnCreatedAt: createdAt.millisecondsSinceEpoch,
  };

  /// Returns a copy with the given fields replaced.
  Activity copyWith({
    int? id,
    ActivityType? type,
    int? durationMin,
    int? calories,
    int? steps,
    DateTime? date,
    String? note,
    DateTime? createdAt,
  }) => Activity(
    id: id ?? this.id,
    type: type ?? this.type,
    durationMin: durationMin ?? this.durationMin,
    calories: calories ?? this.calories,
    steps: steps ?? this.steps,
    date: date ?? this.date,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  bool operator ==(Object other) =>
      other is Activity &&
      other.id == id &&
      other.type == type &&
      other.durationMin == durationMin &&
      other.calories == calories &&
      other.steps == steps &&
      AppDateUtils.isSameDay(other.date, date) &&
      other.note == note &&
      other.createdAt.millisecondsSinceEpoch ==
          createdAt.millisecondsSinceEpoch;

  @override
  int get hashCode => Object.hash(
    id,
    type,
    durationMin,
    calories,
    steps,
    AppDateUtils.toStorage(date),
    note,
    createdAt.millisecondsSinceEpoch,
  );

  @override
  String toString() =>
      'Activity($id, ${type.name}, ${durationMin}min, ${calories}kcal, '
      '$steps steps, ${AppDateUtils.toStorage(date)})';
}
