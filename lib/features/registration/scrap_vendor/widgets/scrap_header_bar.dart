// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';

/// The signature Curved Green MetKart Header from Figma:
/// - Curved bottom radius
/// - MetKart Circular Leaf Icon
/// - Brand text "MetKart"
/// - Tagline 1: "Turn waste into wallet."
/// - Tagline 2: "Shop local, live green."
/// - Optional back button & custom title/badge
class ScrapHeaderBar extends StatelessWidget {
  final bool showBack;
  final VoidCallback? onBack;
  final String? customTitle;
  final String? stepBadge;

  const ScrapHeaderBar({
    super.key,
    this.showBack = true,
    this.onBack,
    this.customTitle,
    this.stepBadge,
  });

  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top + 130.0;
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.0, topPadding + 8.0, 16.0, 16.0),
      decoration: const BoxDecoration(
        color: AppColors.brandGreenDark,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32.0),
          bottomRight: Radius.circular(32.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x1E000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Row: Back button & Step Badge (if any)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (showBack)
                GestureDetector(
                  onTap: onBack ?? () => Get.back(),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                )
              else
                const SizedBox(width: 36),
              if (stepBadge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.authTitleGold,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    stepBadge!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                    ),
                  ),
                )
              else
                const SizedBox(width: 36),
            ],
          ),

          const SizedBox(height: 2),

          // MetKart Circular Leaf Logo
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.eco_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),

          const SizedBox(height: 4),

          // MetKart Title
          Text(
            customTitle ?? 'MetKart',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22.0,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
            ),
          ),

          const SizedBox(height: 2),

          // Tagline 1
          const Text(
            'Turn waste into wallet.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),

          // Tagline 2
          const Text(
            'Shop local, live green.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10.5,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
