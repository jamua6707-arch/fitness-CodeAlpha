/// Paths of bundled assets. Widgets reference assets only through this class.
abstract final class AppAssets {
  static const String _illustrations = 'assets/illustrations';

  static const String onboardingTrack = '$_illustrations/onboarding_track.svg';
  static const String onboardingGoals = '$_illustrations/onboarding_goals.svg';
  static const String onboardingProgress =
      '$_illustrations/onboarding_progress.svg';
  static const String emptyActivities = '$_illustrations/empty_activities.svg';
  static const String emptyProgress = '$_illustrations/empty_progress.svg';
}
