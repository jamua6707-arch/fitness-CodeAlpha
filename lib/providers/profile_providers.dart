import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/models/daily_goal.dart';
import '../data/models/user_profile.dart';
import 'repository_providers.dart';

/// Loads and updates the user profile. `null` means onboarding is pending.
class ProfileNotifier extends AsyncNotifier<UserProfile?> {
  @override
  Future<UserProfile?> build() =>
      ref.watch(profileRepositoryProvider).getProfile();

  /// Saves [profile] (used by onboarding and settings).
  Future<void> save(UserProfile profile) async {
    await ref.read(profileRepositoryProvider).saveProfile(profile);
    state = AsyncData(profile);
  }

  /// Persists a new theme preference.
  Future<void> setThemeMode(ThemeMode mode) async {
    final current = state.value;
    if (current == null) return;
    await save(current.copyWith(themeMode: mode));
  }
}

/// The current user profile.
final profileProvider = AsyncNotifierProvider<ProfileNotifier, UserProfile?>(
  ProfileNotifier.new,
);

/// The persisted theme mode (system until a profile exists).
final themeModeProvider = Provider<ThemeMode>(
  (ref) => ref.watch(profileProvider).value?.themeMode ?? ThemeMode.system,
);

/// The user's daily goals (defaults until a profile exists).
final dailyGoalProvider = Provider<DailyGoal>(
  (ref) => ref.watch(profileProvider).value?.goal ?? DailyGoal.defaults,
);
