import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'icon_badge.dart';

/// Shows an SVG illustration, falling back to a large icon in a soft circle
/// if the asset is missing or cannot be decoded — it never crashes.
class AppIllustration extends StatelessWidget {
  /// Creates an illustration.
  const AppIllustration({
    super.key,
    required this.asset,
    required this.fallbackIcon,
    this.size = AppSizes.illustration,
    this.color,
  });

  final String asset;
  final FaIconData fallbackIcon;
  final double size;

  /// Fallback colour; defaults to the theme's primary colour.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Theme.of(context).colorScheme.primary;
    final fallback = Center(
      child: IconBadge(icon: fallbackIcon, color: tint, size: size * 0.7),
    );

    return SizedBox.square(
      dimension: size,
      child: SvgPicture.asset(
        asset,
        semanticsLabel: '',
        placeholderBuilder: (_) => const SizedBox.shrink(),
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}
