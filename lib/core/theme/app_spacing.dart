import 'package:flutter/widgets.dart';

/// 8pt spacing system. Every padding / gap in the app comes from here.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  /// Horizontal page padding.
  static const EdgeInsets page = EdgeInsets.symmetric(horizontal: md);

  /// Padding inside cards.
  static const EdgeInsets card = EdgeInsets.all(md);

  /// Extra space at the bottom of scroll views so the FAB never hides content.
  static const double fabClearance = 96;

  /// Width from which grids switch from 2 to 4 columns.
  static const double tabletBreakpoint = 560;

  /// Maximum content width on tablets.
  static const double maxContentWidth = 720;

  static const SizedBox gapXs = SizedBox(height: xs, width: xs);
  static const SizedBox gapSm = SizedBox(height: sm, width: sm);
  static const SizedBox gapMd = SizedBox(height: md, width: md);
  static const SizedBox gapLg = SizedBox(height: lg, width: lg);
  static const SizedBox gapXl = SizedBox(height: xl, width: xl);
}

/// Corner radii.
abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 100;

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius large = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius input = BorderRadius.all(Radius.circular(md));
}

/// Sizes of recurring visual elements.
abstract final class AppSizes {
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 28;
  static const double iconXl = 64;
  static const double avatar = 44;
  static const double ringSize = 96;
  static const double ringStroke = 10;
  static const double chartHeight = 200;
  static const double illustration = 200;
  static const double buttonHeight = 52;
  static const double dot = 8;
  static const double dotActive = 24;
  static const double barWidth = 18;
}

/// Animation durations — kept short and subtle.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 900);
  static const Duration stagger = Duration(milliseconds: 60);
}
