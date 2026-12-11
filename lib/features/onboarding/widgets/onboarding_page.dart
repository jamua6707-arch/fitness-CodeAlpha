import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_illustration.dart';

/// Content of one onboarding page.
@immutable
class OnboardingPageData {
  /// Creates page data.
  const OnboardingPageData({
    required this.asset,
    required this.fallbackIcon,
    required this.title,
    required this.body,
  });

  final String asset;
  final FaIconData fallbackIcon;
  final String title;
  final String body;
}

/// Illustration, title and subtitle for one onboarding page.
class OnboardingPage extends StatelessWidget {
  /// Creates the page.
  const OnboardingPage({super.key, required this.data});

  final OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        // Shrink the illustration on short screens to avoid overflow.
        final size = (constraints.maxHeight * 0.5).clamp(
          AppSizes.illustration * 0.5,
          AppSizes.illustration * 1.4,
        );
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIllustration(
                      asset: data.asset,
                      fallbackIcon: data.fallbackIcon,
                      size: size,
                    )
                    .animate()
                    .fadeIn(duration: AppDurations.medium)
                    .scale(
                      begin: const Offset(0.9, 0.9),
                      end: const Offset(1, 1),
                    ),
                AppSpacing.gapXl,
                Text(
                  data.title,
                  style: text.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                AppSpacing.gapSm,
                Text(
                  data.body,
                  style: text.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
