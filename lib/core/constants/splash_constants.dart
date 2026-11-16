import 'package:flutter/material.dart';

/// Exact Figma design specifications and coordinates for MetKart Splash Screen.
class SplashConstants {
  SplashConstants._();

  // Design Canvas Dimensions
  static const double designWidth = 393.0;
  static const double designHeight = 852.0;

  // MetKart Logo
  static const double logoWidth = 220.0;
  static const double logoHeight = 165.0;
  static const double logoTop = 67.0;
  static const double logoLeft = 86.0;
  static const double logoGap = 5.0;

  // Center Main Illustration
  static const double illustrationWidth = 399.0;
  static const double illustrationHeight = 369.8534851074219;
  static const double illustrationTop = 291.0;
  static const double illustrationLeft = -6.0;
  static const Color illustrationBorderColor = Color(0xFF247242);

  // Right Trees (Group 6)
  static const double treeRightWidth = 104.97172546386719;
  static const double treeRightHeight = 132.74472045898438;
  static const double treeRightTop = 721.0;
  static const double treeRightLeft = 295.0;

  // Left Trees (Group 7)
  static const double treeLeftWidth = 123.97301483154297;
  static const double treeLeftHeight = 131.61972045898438;
  static const double treeLeftTop = 723.0;
  static const double treeLeftLeft = -27.0;

  // Start Button
  static const double buttonWidth = 300.0;
  static const double buttonHeight = 52.0;
  static const double buttonTop = 671.0;
  static const double buttonLeft = 46.0;
  static const double buttonBorderRadius = 9999.0;
  static const double buttonBorderWidth = 2.2;
  static const EdgeInsets buttonPadding = EdgeInsets.only(
    top: 9.9,
    right: 48.4,
    bottom: 11.0,
    left: 47.3,
  );
  static const String buttonText = 'Start';
}
