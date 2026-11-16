import 'package:flutter/material.dart';

/// Centralized color palette for MetKart Vendor App.
class AppColors {
  AppColors._();

  // --- Brand Colors (Eco Green & Gold) ---
  static const Color brandGreen = Color(0xFF247242); // Primary Brand Eco Green
  static const Color brandGreenDark = Color(0xFF1B5E39);
  static const Color brandGreenDeep = Color(0xFF144D2E);
  static const Color brandGreenLight = Color(0xFFE8F5E9);

  // Splash Screen Background
  static const Color splashBackground = brandGreen;

  // Gold Button Gradient Stops
  static const Color goldGradientStart = Color(0xFFC19E4D);
  static const Color goldGradientMiddle = Color(0xFFF2E385);
  static const Color goldGradientEnd = Color(0xFFCBA056);

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      goldGradientStart,
      goldGradientMiddle,
      goldGradientEnd,
    ],
    stops: [0.0, 0.4904, 1.0],
  );

  static const Color goldButtonBorder = Color(0xFFE8D375);
  static const Color goldButtonText = Color(0xFF165330);

  // --- Auth Screen Colors ---
  static const Color authTitleGold = Color(0xFFC79836);
  static const Color authLabelGold = Color(0xFFC79836);
  static const Color authButtonGreen = Color(0xFF155331);
  static const Color authOtpBoxBorder = Color(0xFFE2E8F0);
  static const Color authOtpBoxBg = Color(0xFFF8FAFC);
  static const Color authOtpActiveBorder = Color(0xFF155331);
  static const Color authCreamBg = Color(0xFFF9F8F4);
  static const Color checkmarkGreenBg = Color(0xFF165330);
  static const Color checkmarkGold = Color(0xFFE5A93C);

  // App Bar & Header Title Gold
  static const Color appBarTitleGold = Color(0xFFE0BA6D);



  // --- Generic UI Colors ---
  static const Color primary = brandGreen;
  static const Color primaryDark = brandGreenDark;
  static const Color primaryLight = brandGreenLight;
  static const Color secondary = goldGradientMiddle;

  // --- Neutral & Background Colors ---
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1F5F9);

  // --- Text Colors ---
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);
  static const Color textLight = Color(0xFFFFFFFF);

  // --- Border & Divider Colors ---
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderFocused = brandGreen;
  static const Color borderLight = Color(0xFFF1F5F9);
  static const Color divider = Color(0xFFE2E8F0);

  // --- Status & Feedback Colors ---
  static const Color success = Color(0xFF16A34A);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF0284C7);
  static const Color infoLight = Color(0xFFE0F2FE);

  // --- Soft Mint & Eco Accent Palette ---
  static const Color softMint = Color(0xFFF1F8F4);
  static const Color softMintBorder = Color(0xFFD1E7DD);
  static const Color softMintTrack = Color(0xFFA3D9B5);
  static const Color forestGreenText = Color(0xFF165330);

  // --- Badges, Ratings & Status Highlights ---
  static const Color ratingBadgeBg = Color(0xFFFEF3C7);
  static const Color ratingText = Color(0xFFB45309);
  static const Color ratingStarGold = Color(0xFFB45309);
  static const Color activeDotGreen = Color(0xFF10B981);
  static const Color activeBadgeBg = Color(0xFFD1FAE5);
  static const Color inProgressBadgeText = Color(0xFF2563EB);
  static const Color inProgressBadgeBg = Color(0xFFDBEAFE);
  static const Color cardBorderGold = Color(0xFFF1E4C3);
  static const Color cardBgPastelMint = Color(0xFFE8F5E9);

  // --- Shadow & Overlay ---
  static const Color shadow = Color(0x0F0F172A);
  static const Color overlay = Color(0x66000000);
}
