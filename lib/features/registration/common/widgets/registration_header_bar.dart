import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';

/// Reusable green top header bar for MetKart registration screens (Steps 2 to 5).
///
/// Contains:
/// - Circular back button
/// - Screen title in gold
/// - 'Step X of 5' gold badge
class RegistrationHeaderBar extends StatelessWidget {
  final String title;
  final int? currentStep;
  final int totalSteps;
  final VoidCallback? onBack;
  final bool showBack;
  final Widget? rightWidget;
  final bool centerTitle;
  final double? titleFontSize;
  final Color? titleColor;

  const RegistrationHeaderBar({
    super.key,
    required this.title,
    this.currentStep,
    this.totalSteps = 5,
    this.onBack,
    this.showBack = true,
    this.rightWidget,
    this.centerTitle = false,
    this.titleFontSize,
    this.titleColor,
  });

  /// Standard height including status bar safe area
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top + 58.0;
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = getHeight(context);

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
                        color: Colors.white.withValues(alpha: 0.15),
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
                Expanded(
                  child: Text(
                    title,
                    textAlign: centerTitle ? TextAlign.center : TextAlign.start,
                    style: TextStyle(
                      color: titleColor ??
                          (centerTitle ? Colors.white : AppColors.appBarTitleGold),
                      fontSize: titleFontSize ?? (centerTitle ? 20.0 : 17.0),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (centerTitle && showBack && currentStep == null && rightWidget == null)
                  const SizedBox(width: 48),
                if (rightWidget != null)
                  rightWidget!
                else if (currentStep != null)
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
