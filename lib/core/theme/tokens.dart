import 'package:flutter/material.dart';

/// Measured design tokens. All raw values live here — nothing else uses hex
/// literals, BorderRadius, Duration, or font sizes directly.
class AppRadius {
  static const BorderRadius card = BorderRadius.all(Radius.circular(12));
  static const BorderRadius button = BorderRadius.all(Radius.circular(8));
  static const BorderRadius input = BorderRadius.all(Radius.circular(8));
  static const BorderRadius pill = BorderRadius.all(Radius.circular(24));
  static const BorderRadius avatar = BorderRadius.all(Radius.circular(16));
  static const BorderRadius none = BorderRadius.zero;
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  static const EdgeInsets buttonPadding =
      EdgeInsets.symmetric(vertical: 12, horizontal: 16);
  static const EdgeInsets inputContentPadding =
      EdgeInsets.symmetric(vertical: 14, horizontal: 16);
  static const EdgeInsetsDirectional pagePadding =
      EdgeInsetsDirectional.all(16);
  static const EdgeInsetsDirectional cardPadding =
      EdgeInsetsDirectional.all(16);
}

class AppDuration {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
}

/// Semantic color names used across modules.
class AppColor {
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color danger = Color(0xFFD32F2F);
  static const Color info = Color(0xFF1F6FEB);
}

/// Text styles (measured values). Bold/honor boldText via Material default.
class AppText {
  static const double body = 14;
  static const double caption = 12;
  static const double subtitle = 16;
  static const double h1 = 20;
}
