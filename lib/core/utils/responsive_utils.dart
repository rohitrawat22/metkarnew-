import 'package:flutter/material.dart';

/// Responsive design and layout utilities for multi-screen adaptation across MetKart Vendor.
class ResponsiveUtils {
  ResponsiveUtils._();

  // Screen Breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 1024.0;
  static const double maxContentWidth = 600.0;

  /// Returns total screen width.
  static double width(BuildContext context) => MediaQuery.of(context).size.width;

  /// Returns total screen height.
  static double height(BuildContext context) => MediaQuery.of(context).size.height;

  /// Returns status bar (top notch/padding) height.
  static double statusBarHeight(BuildContext context) =>
      MediaQuery.of(context).padding.top;

  /// Returns bottom safe-area inset (gesture bar height).
  static double bottomPadding(BuildContext context) =>
      MediaQuery.of(context).padding.bottom;

  /// Checks if device is in mobile width range (< 600dp).
  static bool isMobile(BuildContext context) => width(context) < mobileBreakpoint;

  /// Checks if device is in tablet width range (600dp - 1024dp).
  static bool isTablet(BuildContext context) =>
      width(context) >= mobileBreakpoint && width(context) < tabletBreakpoint;

  /// Checks if device is on desktop/large display (>= 1024dp).
  static bool isDesktop(BuildContext context) => width(context) >= tabletBreakpoint;

  /// Checks if the on-screen software keyboard is visible.
  static bool isKeyboardVisible(BuildContext context) =>
      MediaQuery.of(context).viewInsets.bottom > 0;

  /// Calculates percentage of screen width (e.g. 50% = 0.50).
  static double widthPercent(BuildContext context, double percent) =>
      width(context) * (percent / 100.0);

  /// Calculates percentage of screen height (e.g. 50% = 0.50).
  static double heightPercent(BuildContext context, double percent) =>
      height(context) * (percent / 100.0);

  /// Returns a responsive value based on current breakpoint.
  static T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context) && desktop != null) return desktop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }
}
