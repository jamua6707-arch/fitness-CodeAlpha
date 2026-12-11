import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/profile_form.dart';
import '../../../core/widgets/responsive_center.dart';
import '../../../data/models/user_profile.dart';
import '../../../providers/profile_providers.dart';

/// Final onboarding step: asks for the name and daily goals.
class ProfileSetupView extends ConsumerWidget {
  /// Creates the view.
  const ProfileSetupView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: ResponsiveCenter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppStrings.setupTitle, style: text.headlineSmall),
            AppSpacing.gapSm,
            Text(
              AppStrings.setupSubtitle,
              style: text.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            AppSpacing.gapLg,
            ProfileForm(
              submitLabel: AppStrings.startTracking,
              onSubmit: (name, goal) => ref
                  .read(profileProvider.notifier)
                  .save(UserProfile(name: name, goal: goal)),
            ),
          ],
        ),
      ),
    );
  }
}
