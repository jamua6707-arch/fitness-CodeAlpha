import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// A Font Awesome icon inside a soft, tinted circle.
class IconBadge extends StatelessWidget {
  /// Creates a badge.
  const IconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = AppSizes.avatar,
  });

  final FaIconData icon;
  final Color color;

  /// Diameter of the circle; the icon is scaled to fit.
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.tint(color),
        shape: BoxShape.circle,
      ),
      child: FaIcon(icon, color: color, size: size * 0.42),
    );
  }
}
