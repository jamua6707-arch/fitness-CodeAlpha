import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Typography scale: Poppins for headings, Inter for body text.
abstract final class AppTextStyles {
  static const double displaySize = 32;
  static const double headlineSize = 24;
  static const double titleLargeSize = 20;
  static const double titleSize = 16;
  static const double bodySize = 14;
  static const double labelSize = 12;
  static const double captionSize = 11;

  /// Builds the [TextTheme] for the given text colours.
  ///
  /// [useGoogleFonts] is disabled in tests so no network fetch is attempted.
  static TextTheme textTheme({
    required Color primary,
    required Color secondary,
    bool useGoogleFonts = true,
  }) {
    TextStyle heading(double size, FontWeight weight) {
      final base = TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: primary,
        height: 1.25,
      );
      return useGoogleFonts ? GoogleFonts.poppins(textStyle: base) : base;
    }

    TextStyle body(double size, FontWeight weight, Color color) {
      final base = TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.4,
      );
      return useGoogleFonts ? GoogleFonts.inter(textStyle: base) : base;
    }

    return TextTheme(
      displaySmall: heading(displaySize, FontWeight.w700),
      headlineSmall: heading(headlineSize, FontWeight.w700),
      titleLarge: heading(titleLargeSize, FontWeight.w600),
      titleMedium: heading(titleSize, FontWeight.w600),
      titleSmall: body(bodySize, FontWeight.w600, primary),
      bodyLarge: body(titleSize, FontWeight.w400, primary),
      bodyMedium: body(bodySize, FontWeight.w400, primary),
      bodySmall: body(labelSize, FontWeight.w400, secondary),
      labelLarge: body(bodySize, FontWeight.w600, primary),
      labelMedium: body(labelSize, FontWeight.w500, secondary),
      labelSmall: body(captionSize, FontWeight.w500, secondary),
    );
  }
}
