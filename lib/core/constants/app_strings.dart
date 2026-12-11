/// Every user-facing string in the app.
abstract final class AppStrings {
  static const String appName = 'FitTrack';

  // Onboarding
  static const String onboardingTitle1 = 'Track every move';
  static const String onboardingBody1 =
      'Log runs, walks, rides, gym sessions and more in just a few taps.';
  static const String onboardingTitle2 = 'Set your daily goals';
  static const String onboardingBody2 =
      'Choose targets for steps, calories and active minutes that fit you.';
  static const String onboardingTitle3 = 'See your progress';
  static const String onboardingBody3 =
      'Rings, charts and streaks show how far you have come each day and week.';
  static const String next = 'Next';
  static const String skip = 'Skip';
  static const String getStarted = 'Get Started';
  static const String setupTitle = "Let's set you up";
  static const String setupSubtitle =
      'Tell us your name and pick your daily goals. You can change them later.';
  static const String yourName = 'Your name';
  static const String startTracking = 'Start tracking';

  // Goals
  static const String dailyGoals = 'Daily goals';
  static const String stepGoal = 'Steps goal';
  static const String calorieGoal = 'Calories goal (kcal)';
  static const String minutesGoal = 'Active minutes goal';

  // Navigation
  static const String navHome = 'Home';
  static const String navHistory = 'History';
  static const String navProgress = 'Progress';
  static const String navSettings = 'Settings';
  static const String logActivity = 'Log activity';

  // Dashboard
  static const String goodMorning = 'Good morning';
  static const String goodAfternoon = 'Good afternoon';
  static const String goodEvening = 'Good evening';
  static const String todayGoals = "Today's goals";
  static const String todayStats = 'Today at a glance';
  static const String thisWeek = 'This week';
  static const String recentActivities = 'Recent activities';
  static const String seeAll = 'See all';
  static const String goalReachedOf = 'of';
  static const String headerMotivation = 'Keep moving — every step counts!';
  static const String workouts = 'Workouts';

  // Metrics
  static const String steps = 'Steps';
  static const String calories = 'Calories';
  static const String activeMinutes = 'Active min';
  static const String minutesShort = 'min';
  static const String kcal = 'kcal';

  // Log activity
  static const String addActivity = 'Add activity';
  static const String editActivity = 'Edit activity';
  static const String activityType = 'Activity type';
  static const String duration = 'Duration (minutes)';
  static const String caloriesBurned = 'Calories burned (kcal)';
  static const String stepsOptional = 'Steps (optional)';
  static const String date = 'Date';
  static const String note = 'Note (optional)';
  static const String noteHint = 'How did it feel?';
  static const String save = 'Save activity';
  static const String update = 'Update activity';
  static const String activitySaved = 'Activity saved';
  static const String activityUpdated = 'Activity updated';

  // Activity types
  static const String running = 'Running';
  static const String walking = 'Walking';
  static const String cycling = 'Cycling';
  static const String gym = 'Gym';
  static const String swimming = 'Swimming';
  static const String yoga = 'Yoga';
  static const String other = 'Other';
  static const String all = 'All';

  // Validation
  static const String errRequired = 'This field is required';
  static const String errNumber = 'Please enter a whole number';
  static const String errPositive = 'Must be greater than 0';
  static const String errNotNegative = 'Cannot be negative';
  static String errMax(int max) => 'Must be $max or less';
  static const String errNameShort = 'Name must be at least 2 characters';
  static const String errNameLong = 'Name must be 30 characters or less';
  static const String errNoteLong = 'Note must be 200 characters or less';

  // History
  static const String history = 'History';
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String deleteTitle = 'Delete activity?';
  static const String deleteBody =
      'This activity will be removed from your history.';
  static const String delete = 'Delete';
  static const String cancel = 'Cancel';
  static const String undo = 'Undo';
  static const String activityDeleted = 'Activity deleted';
  static const String emptyHistoryTitle = 'No activities yet';
  static const String emptyHistoryBody =
      'Log your first workout and it will show up here.';
  static const String emptyFilterTitle = 'Nothing here';
  static const String emptyFilterBody = 'No activities match this filter.';

  // Progress
  static const String progress = 'Weekly progress';
  static const String weeklyTotals = 'Weekly totals';
  static const String dailyAverage = 'Daily average';
  static const String bestDay = 'Best day';
  static const String streak = 'Goal streak';
  static const String days = 'days';
  static const String day = 'day';
  static const String trend = 'Activity trend';
  static const String streakHint =
      'A day counts when you hit your steps or active-minutes goal.';
  static const String noBestDay = '—';
  static const String emptyProgressTitle = 'No progress yet';
  static const String emptyProgressBody =
      'Log a few activities this week to see your trends.';

  // Settings
  static const String settings = 'Settings';
  static const String profile = 'Profile';
  static const String editProfile = 'Edit name & goals';
  static const String appearance = 'Appearance';
  static const String themeSystem = 'System';
  static const String themeLight = 'Light';
  static const String themeDark = 'Dark';
  static const String data = 'Data';
  static const String clearData = 'Clear all activities';
  static const String clearDataTitle = 'Clear all data?';
  static const String clearDataBody =
      'All logged activities will be permanently deleted. '
      'Your profile and goals are kept.';
  static const String clear = 'Clear';
  static const String dataCleared = 'All activities deleted';
  static const String loadSample = 'Load sample data';
  static const String loadSampleSubtitle =
      'Debug only — fills 14 days of demo data';
  static const String sampleLoaded = 'Sample data loaded';
  static const String saveChanges = 'Save changes';
  static const String profileSaved = 'Profile updated';
  static const String about = 'About';
  static const String aboutBody =
      'FitTrack v1.0.0 — CodeAlpha Internship, Task 3';

  // Generic states
  static const String loading = 'Loading…';
  static const String errorTitle = 'Something went wrong';
  static const String retry = 'Try again';
}
