import 'package:flutter/material.dart';

/// Centralized spacing and dimension tokens for MetKart Vendor.
class AppSpacing {
  AppSpacing._();

  // Basic spacing units
  static const double xxs = 2.0;
  static const double xs = 4.0;
  static const double s = 8.0;
  static const double sm = 12.0;
  static const double m = 16.0;
  static const double ml = 20.0;
  static const double l = 24.0;
  static const double xl = 32.0;
  static const double xxl = 40.0;
  static const double xxxl = 48.0;
  static const double massive = 64.0;

  // Screen padding
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0);
  static const EdgeInsets horizontalScreen = EdgeInsets.symmetric(horizontal: 16.0);
  static const EdgeInsets verticalScreen = EdgeInsets.symmetric(vertical: 16.0);

  // Card padding
  static const EdgeInsets cardPadding = EdgeInsets.all(16.0);
  static const EdgeInsets cardPaddingCompact = EdgeInsets.all(12.0);

  // Border Radii
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusRound = 999.0;

  static const BorderRadius roundedXs = BorderRadius.all(Radius.circular(radiusXs));
  static const BorderRadius roundedSm = BorderRadius.all(Radius.circular(radiusSm));
  static const BorderRadius roundedMd = BorderRadius.all(Radius.circular(radiusMd));
  static const BorderRadius roundedLg = BorderRadius.all(Radius.circular(radiusLg));
  static const BorderRadius roundedXl = BorderRadius.all(Radius.circular(radiusXl));
  static const BorderRadius roundedFull = BorderRadius.all(Radius.circular(radiusRound));

  // Common Gap Widgets for quick SizedBox use
  static const SizedBox h2 = SizedBox(height: xxs);
  static const SizedBox h4 = SizedBox(height: xs);
  static const SizedBox h6 = SizedBox(height: 6.0);
  static const SizedBox h8 = SizedBox(height: s);
  static const SizedBox h10 = SizedBox(height: 10.0);
  static const SizedBox h12 = SizedBox(height: sm);
  static const SizedBox h14 = SizedBox(height: 14.0);
  static const SizedBox h16 = SizedBox(height: m);
  static const SizedBox h20 = SizedBox(height: ml);
  static const SizedBox h24 = SizedBox(height: l);
  static const SizedBox h32 = SizedBox(height: xl);
  static const SizedBox h40 = SizedBox(height: xxl);
  static const SizedBox h48 = SizedBox(height: xxxl);

  static const SizedBox w4 = SizedBox(width: xs);
  static const SizedBox w6 = SizedBox(width: 6.0);
  static const SizedBox w8 = SizedBox(width: s);
  static const SizedBox w10 = SizedBox(width: 10.0);
  static const SizedBox w12 = SizedBox(width: sm);
  static const SizedBox w14 = SizedBox(width: 14.0);
  static const SizedBox w16 = SizedBox(width: m);
  static const SizedBox w20 = SizedBox(width: ml);
  static const SizedBox w24 = SizedBox(width: l);
  static const SizedBox w32 = SizedBox(width: xl);
}
