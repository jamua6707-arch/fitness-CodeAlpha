import 'package:codealpha_fitness_tracker/core/constants/app_strings.dart';
import 'package:codealpha_fitness_tracker/core/theme/app_theme.dart';
import 'package:codealpha_fitness_tracker/core/utils/date_utils.dart';
import 'package:codealpha_fitness_tracker/core/widgets/progress_ring.dart';
import 'package:codealpha_fitness_tracker/data/models/activity.dart';
import 'package:codealpha_fitness_tracker/data/models/activity_type.dart';
import 'package:codealpha_fitness_tracker/data/models/daily_goal.dart';
import 'package:codealpha_fitness_tracker/data/models/user_profile.dart';
import 'package:codealpha_fitness_tracker/features/dashboard/dashboard_screen.dart';
import 'package:codealpha_fitness_tracker/providers/repository_providers.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fake_repositories.dart';

/// Lets staggered entrance animations of lazily built items finish.
Future<void> settleAnimations(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

void main() {
  const profile = UserProfile(
    name: 'Amina',
    goal: DailyGoal(steps: 10000, calories: 500, minutes: 30),
  );

  Future<void> pumpDashboard(
    WidgetTester tester, {
    List<Activity> activities = const [],
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activityRepositoryProvider.overrideWithValue(
            FakeActivityRepository(activities),
          ),
          profileRepositoryProvider.overrideWithValue(
            FakeProfileRepository(profile),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: const DashboardScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows greeting, goal rings, chart and recent activities', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      activities: [
        Activity(
          id: 1,
          type: ActivityType.running,
          durationMin: 30,
          calories: 320,
          steps: 5000,
          date: AppDateUtils.today(),
          createdAt: DateTime.now(),
        ),
      ],
    );

    expect(find.text('Amina'), findsOneWidget);
    expect(find.text(AppStrings.todayGoals), findsOneWidget);
    expect(find.byType(ProgressRing), findsNWidgets(3));
    // 5000 of 10000 steps and 30 of 30 minutes.
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(find.byType(BarChart), findsOneWidget);

    await tester.scrollUntilVisible(find.text(AppStrings.running), 200);
    expect(find.text(AppStrings.running), findsOneWidget);
    await settleAnimations(tester);
  });

  testWidgets('shows an empty state when nothing is logged', (tester) async {
    await pumpDashboard(tester);

    expect(find.text('0%'), findsNWidgets(3));
    await tester.scrollUntilVisible(
      find.text(AppStrings.emptyHistoryTitle),
      200,
    );
    expect(find.text(AppStrings.emptyHistoryTitle), findsOneWidget);
    await settleAnimations(tester);
  });
}
