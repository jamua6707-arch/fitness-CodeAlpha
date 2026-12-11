import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/profile_form.dart';
import '../../core/widgets/responsive_center.dart';
import '../../providers/profile_providers.dart';

/// Lets the user change their name and daily goals.
class EditProfileScreen extends ConsumerWidget {
  /// Creates the screen.
  const EditProfileScreen({super.key});

  /// Pushes the screen.
  static Future<void> open(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const EditProfileScreen()));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.editProfile)),
      body: profile == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: ResponsiveCenter(
                child: ProfileForm(
                  initialName: profile.name,
                  initialGoal: profile.goal,
                  submitLabel: AppStrings.saveChanges,
                  onSubmit: (name, goal) async {
                    final messenger = ScaffoldMessenger.of(context);
                    final navigator = Navigator.of(context);
                    await ref
                        .read(profileProvider.notifier)
                        .save(profile.copyWith(name: name, goal: goal));
                    messenger.showSnackBar(
                      const SnackBar(content: Text(AppStrings.profileSaved)),
                    );
                    navigator.pop();
                  },
                ),
              ),
            ),
    );
  }
}
