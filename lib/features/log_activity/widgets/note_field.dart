import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';

/// Optional multi-line note with a character counter.
class NoteField extends StatelessWidget {
  /// Creates the field.
  const NoteField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: 3,
      maxLength: Validators.maxNoteLength,
      textCapitalization: TextCapitalization.sentences,
      validator: Validators.note,
      decoration: const InputDecoration(
        labelText: AppStrings.note,
        hintText: AppStrings.noteHint,
        alignLabelWithHint: true,
      ),
    );
  }
}
