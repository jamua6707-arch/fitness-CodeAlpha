import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/async_value_view.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/shell/home_shell.dart';
import 'providers/profile_providers.dart';

/// Root widget: configures themes and decides the first screen.
class FitnessTrackerApp extends ConsumerWidget {
  /// Creates the app. Tests pass `useGoogleFonts: false` to avoid network.
  const FitnessTrackerApp({super.key, this.useGoogleFonts = true});

  final bool useGoogleFonts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(useGoogleFonts: useGoogleFonts),
      darkTheme: AppTheme.dark(useGoogleFonts: useGoogleFonts),
      themeMode: ref.watch(themeModeProvider),
      home: const AppGate(),
    );
  }
}

/// Shows onboarding until a profile exists, then the main shell.
class AppGate extends ConsumerWidget {
  /// Creates the gate.
  const AppGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return profile.when(
      data: (value) =>
          value == null ? const OnboardingScreen() : const HomeShell(),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        body: ErrorView(
          message: '$error',
          onRetry: () => ref.invalidate(profileProvider),
        ),
      ),
    );
  }
}
