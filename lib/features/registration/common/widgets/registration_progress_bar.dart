import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Reusable dynamic step progress bar for the MetKart registration journey.
///
/// Features smooth animated progress when [currentStep] changes:
/// - Step 0: 0% progress (empty grey track)
/// - Step 1: 20% progress (1 of 5)
/// - Step 2: 40% progress (2 of 5)
/// - Step 3: 60% progress (3 of 5)
/// - Step 4: 80% progress (4 of 5)
/// - Step 5: 100% progress (5 of 5)
class RegistrationProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final double height;
  final Color backgroundColor;
  final Color progressColor;
  final EdgeInsetsGeometry padding;
  final Duration duration;

  const RegistrationProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 5,
    this.height = 4.5,
    this.backgroundColor = const Color(0xFFE2E8F0),
    this.progressColor = AppColors.brandGreenDark,
    this.padding = EdgeInsets.zero,
    this.duration = const Duration(milliseconds: 950),
  });

  @override
  Widget build(BuildContext context) {
    final double targetProgress = totalSteps > 0
        ? (currentStep / totalSteps).clamp(0.0, 1.0)
        : 0.0;

    final double startProgress = totalSteps > 0 && currentStep > 1
        ? ((currentStep - 1) / totalSteps).clamp(0.0, 1.0)
        : 0.0;

    return Padding(
      padding: padding,
      child: TweenAnimationBuilder<double>(
        duration: duration,
        curve: Curves.easeInOutCubic,
        tween: Tween<double>(begin: startProgress, end: targetProgress),
        builder: (context, progressValue, _) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: Container(
              height: height,
              width: double.infinity,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(999),
              ),
              child: progressValue <= 0.0
                  ? const SizedBox.shrink()
                  : FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progressValue,
                      child: Container(
                        decoration: BoxDecoration(
                          color: progressColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
