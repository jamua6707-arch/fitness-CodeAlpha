import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/responsive_center.dart';
import 'widgets/dots_indicator.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/profile_setup_view.dart';

/// First-launch flow: three intro pages, then name & goals setup.
///
/// Saving the profile makes `AppGate` switch to the home shell automatically.
class OnboardingScreen extends StatefulWidget {
  /// Creates the screen.
  const OnboardingScreen({super.key});

  static const List<OnboardingPageData> pages = [
    OnboardingPageData(
      asset: AppAssets.onboardingTrack,
      fallbackIcon: FontAwesomeIcons.personRunning,
      title: AppStrings.onboardingTitle1,
      body: AppStrings.onboardingBody1,
    ),
    OnboardingPageData(
      asset: AppAssets.onboardingGoals,
      fallbackIcon: FontAwesomeIcons.bullseye,
      title: AppStrings.onboardingTitle2,
      body: AppStrings.onboardingBody2,
    ),
    OnboardingPageData(
      asset: AppAssets.onboardingProgress,
      fallbackIcon: FontAwesomeIcons.chartLine,
      title: AppStrings.onboardingTitle3,
      body: AppStrings.onboardingBody3,
    ),
  ];

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  bool _showSetup = false;

  bool get _isLastPage => _page == OnboardingScreen.pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_isLastPage) {
      setState(() => _showSetup = true);
      return;
    }
    _controller.nextPage(duration: AppDurations.medium, curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: AppDurations.medium,
          child: _showSetup
              ? const ProfileSetupView()
              : ResponsiveCenter(child: _buildIntro()),
        ),
      ),
    );
  }

  Widget _buildIntro() {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => setState(() => _showSetup = true),
            child: const Text(AppStrings.skip),
          ),
        ),
        Expanded(
          child: PageView(
            controller: _controller,
            onPageChanged: (page) => setState(() => _page = page),
            children: [
              for (final page in OnboardingScreen.pages)
                OnboardingPage(data: page),
            ],
          ),
        ),
        DotsIndicator(count: OnboardingScreen.pages.length, current: _page),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: PrimaryButton(
            label: _isLastPage ? AppStrings.getStarted : AppStrings.next,
            icon: _isLastPage ? Icons.rocket_launch_rounded : null,
            onPressed: _next,
          ),
        ),
      ],
    );
  }
}
