import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../data/models/activity_type.dart';
import '../constants/app_strings.dart';
import 'app_colors.dart';

/// Label, icon and colour for each [ActivityType].
///
/// Keeping this mapping in one place guarantees an activity looks the same
/// on every screen.
extension ActivityTypeVisuals on ActivityType {
  /// Human-readable label.
  String get label => switch (this) {
    ActivityType.running => AppStrings.running,
    ActivityType.walking => AppStrings.walking,
    ActivityType.cycling => AppStrings.cycling,
    ActivityType.gym => AppStrings.gym,
    ActivityType.swimming => AppStrings.swimming,
    ActivityType.yoga => AppStrings.yoga,
    ActivityType.other => AppStrings.other,
  };

  /// Font Awesome icon.
  FaIconData get icon => switch (this) {
    ActivityType.running => FontAwesomeIcons.personRunning,
    ActivityType.walking => FontAwesomeIcons.personWalking,
    ActivityType.cycling => FontAwesomeIcons.bicycle,
    ActivityType.gym => FontAwesomeIcons.dumbbell,
    ActivityType.swimming => FontAwesomeIcons.personSwimming,
    ActivityType.yoga => FontAwesomeIcons.spa,
    ActivityType.other => FontAwesomeIcons.heartPulse,
  };

  /// Brand colour.
  Color get color => switch (this) {
    ActivityType.running => AppColors.running,
    ActivityType.walking => AppColors.walking,
    ActivityType.cycling => AppColors.cycling,
    ActivityType.gym => AppColors.gym,
    ActivityType.swimming => AppColors.swimming,
    ActivityType.yoga => AppColors.yoga,
    ActivityType.other => AppColors.other,
  };
}

/// The three tracked metrics, with their consistent icon and colour.
enum Metric {
  steps(AppStrings.steps, FontAwesomeIcons.shoePrints, AppColors.steps),
  calories(AppStrings.calories, FontAwesomeIcons.fire, AppColors.calories),
  minutes(
    AppStrings.activeMinutes,
    FontAwesomeIcons.stopwatch,
    AppColors.minutes,
  );

  const Metric(this.label, this.icon, this.color);

  final String label;
  final FaIconData icon;
  final Color color;
}
