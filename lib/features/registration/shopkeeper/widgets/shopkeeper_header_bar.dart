import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../controllers/shopkeeper_controller.dart';

/// Standard Green Rounded Header Bar for MetKart Shopkeeper Onboarding.
///
/// Features:
/// - Brand green background with rounded bottom corners (Radius: 24).
/// - Translucent white circular back button.
/// - Two-line title:
///   1. "Shopkeeper Onboarding" in crisp white.
///   2. Dynamic role subtitle (e.g. "WHOLESALER Registration") in gold.
/// - Optional gold "Step X of 5" badge on the right.
class ShopkeeperHeaderBar extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final int? currentStep;
  final int totalSteps;
  final VoidCallback? onBack;
  final bool showBack;
  final bool centerTitle;
  final double? titleFontSize;

  const ShopkeeperHeaderBar({
    super.key,
    this.title,
    this.subtitle,
    this.currentStep,
    this.totalSteps = 5,
    this.onBack,
    this.showBack = true,
    this.centerTitle = false,
    this.titleFontSize,
  });

  /// Standard height including status bar safe area
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top + 62.0;
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = getHeight(context);
    final controller = Get.isRegistered<ShopkeeperController>()
        ? Get.find<ShopkeeperController>()
        : null;

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: headerHeight,
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.brandGreen,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x18000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                if (showBack) ...[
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
                  ),
                  const SizedBox(width: 12),
                ],

                // Two-line Title & Dynamic Role Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: centerTitle
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title ?? 'Shopkeeper Onboarding',
                        textAlign:
                            centerTitle ? TextAlign.center : TextAlign.start,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize:
                              titleFontSize ?? (centerTitle ? 19.0 : 15.5),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 1),
                        Text(
                          subtitle!,
                          textAlign: centerTitle
                              ? TextAlign.center
                              : TextAlign.start,
                          style: const TextStyle(
                            color: AppColors.appBarTitleGold,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ] else if (title == null) ...[
                        const SizedBox(height: 1),
                        if (controller != null)
                          Obx(
                            () => Text(
                              controller.roleRegistrationSubtitle,
                              textAlign: centerTitle
                                  ? TextAlign.center
                                  : TextAlign.start,
                              style: const TextStyle(
                                color: AppColors.appBarTitleGold,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        else
                          Text(
                            'WHOLESALER Registration',
                            textAlign: centerTitle
                                ? TextAlign.center
                                : TextAlign.start,
                            style: const TextStyle(
                              color: AppColors.appBarTitleGold,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ],
                  ),
                ),

                if (centerTitle && showBack && currentStep == null)
                  const SizedBox(width: 48),

                if (currentStep != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.appBarTitleGold,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Text(
                      'Step $currentStep of $totalSteps',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
