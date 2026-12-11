import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Text field that accepts digits only.
class NumberField extends StatelessWidget {
  /// Creates a numeric field.
  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.iconColor,
    this.validator,
    this.textInputAction = TextInputAction.next,
  });

  final TextEditingController controller;
  final String label;
  final FaIconData icon;
  final Color? iconColor;
  final FormFieldValidator<String>? validator;
  final TextInputAction textInputAction;

  /// Longest number we accept (100000 steps).
  static const int _maxDigits = 6;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: textInputAction,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(_maxDigits),
      ],
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Center(
          widthFactor: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: FaIcon(icon, size: AppSizes.iconMd, color: iconColor),
          ),
        ),
      ),
    );
  }
}
