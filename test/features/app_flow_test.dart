import 'package:codealpha_fitness_tracker/app.dart';
import 'package:codealpha_fitness_tracker/core/theme/app_theme.dart';
import 'package:codealpha_fitness_tracker/data/models/activity_type.dart';
import 'package:codealpha_fitness_tracker/providers/repository_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fake_repositories.dart';

/// End-to-end flow through the real screens with in-memory repositories.
void main() {
  testWidgets('onboarding -> add -> edit -> delete -> undo', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final repo = FakeActivityRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activityRepositoryProvider.overrideWithValue(repo),
          profileRepositoryProvider.overrideWithValue(FakeProfileRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: const AppGate(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // Onboarding
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Sam');
    await tester.tap(find.text('Start tracking'));
    await tester.pumpAndSettle();
    expect(find.text('Sam'), findsOneWidget);
    // Add
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cycling'));
    await tester.pump();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '40');
    await tester.enterText(fields.at(1), '350');
    await tester.ensureVisible(find.text('Save activity'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save activity'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect((await repo.getAll()).single.type, ActivityType.cycling);
    // History + edit
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(ListView).last,
        matching: find.text('Cycling'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Edit activity'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(0), '55');
    await tester.ensureVisible(find.text('Update activity'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Update activity'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect((await repo.getAll()).single.durationMin, 55);
    // Delete with confirm + undo
    await tester.drag(find.byType(Dismissible), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Delete activity?'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(await repo.getAll(), isEmpty);
    expect(find.text('Undo'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect((await repo.getAll()).single.durationMin, 55);
    expect(find.byType(Dismissible), findsOneWidget);
    // Filter
    await tester.tap(find.text('Running').first);
    await tester.pumpAndSettle();
    expect(find.text('Nothing here'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
