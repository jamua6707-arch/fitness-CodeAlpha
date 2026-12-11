import 'package:material_ui/material_ui.dart';

/// Single source of truth for every colour used in the app.
///
/// Widgets never use raw hex values: they read colours from the active
/// [ColorScheme] or from the semantic constants below.
abstract final class AppColors {
  // Brand
  static const Color primary = Color(0xFF4F46E5); // Electric Indigo
  static const Color primaryDeep = Color(0xFF7C3AED); // Gradient end
  static const Color secondary = Color(0xFFFF6B4A); // Vibrant Coral
  static const Color success = Color(0xFF10B981); // Fresh Mint
  static const Color warning = Color(0xFFF59E0B); // Sunny Amber
  static const Color error = Color(0xFFDC2626);

  // Metrics — each metric keeps the same colour across the whole app.
  static const Color steps = Color(0xFF3B82F6);
  static const Color calories = Color(0xFFFF6B4A);
  static const Color minutes = Color(0xFF10B981);
  static const Color water = Color(0xFF06B6D4);

  // Activity types
  static const Color running = Color(0xFFFF6B4A);
  static const Color walking = Color(0xFF3B82F6);
  static const Color cycling = Color(0xFF8B5CF6);
  static const Color gym = Color(0xFF4F46E5);
  static const Color swimming = Color(0xFF06B6D4);
  static const Color yoga = Color(0xFF10B981);
  static const Color other = Color(0xFFF59E0B);

  // Light palette
  static const Color lightBackground = Color(0xFFF7F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFEEF0F8);
  static const Color lightTextPrimary = Color(0xFF111827);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightOutline = Color(0xFFE5E7EB);
  static const Color lightPrimaryContainer = Color(0xFFE0E7FF);

  // Dark palette
  static const Color darkBackground = Color(0xFF0F1222);
  static const Color darkSurface = Color(0xFF1A1D33);
  static const Color darkSurfaceVariant = Color(0xFF252946);
  static const Color darkTextPrimary = Color(0xFFF9FAFB);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
  static const Color darkOutline = Color(0xFF2E3355);
  static const Color darkPrimary = Color(0xFF818CF8); // AA on dark surface
  static const Color darkPrimaryContainer = Color(0xFF312E81);
  static const Color darkOnPrimaryContainer = Color(0xFFE0E7FF);
  static const Color darkError = Color(0xFFF87171);
  static const Color darkShadow = Color(0x40000000);

  // Fixed text colours used on top of coloured backgrounds (gradient card).
  static const Color onGradient = Color(0xFFFFFFFF);
  static const Color onGradientMuted = Color(0xFFE0E7FF);

  /// Dashboard header gradient.
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDeep],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Soft card shadow.
  static const Color shadow = Color(0x14111827);

  /// Translucent tint of [color], used for icon backgrounds and ring tracks.
  static Color tint(Color color, [double opacity = 0.14]) =>
      color.withValues(alpha: opacity);
}
