import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Centres content and caps its width so layouts look good on tablets.
class ResponsiveCenter extends StatelessWidget {
  /// Creates the wrapper.
  const ResponsiveCenter({
    super.key,
    required this.child,
    this.maxWidth = AppSpacing.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
