// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';

/// Crisp, multi-layered splash illustration composed of the high-res
/// MetKart transparent assets with perfectly balanced globe plant and yellow arrows.
class SplashIllustration extends StatelessWidget {
  final double width;
  final double height;

  const SplashIllustration({
    super.key,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final w = width;
    final h = height;

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 1. House (Left, behind scooter)
          Positioned(
            left: -2,
            top: h * 0.28,
            width: w * 0.35,
            child: Image.asset(
              AppAssets.splashHouse,
              fit: BoxFit.contain,
            ),
          ),

          // 2. MetKart Warehouse (Right, behind cart worker)
          Positioned(
            right: 0,
            top: h * 0.24,
            width: w * 0.38,
            child: Image.asset(
              AppAssets.splashWarehouse,
              fit: BoxFit.contain,
            ),
          ),

          // 3. Globe Plant (Nestled in center, perfectly balanced size)
          Positioned(
            left: (w - (w * 0.33)) / 2 + 2,
            top: h * 0.08,
            width: w * 0.33,
            child: Image.asset(
              AppAssets.splashGlobePlant,
              fit: BoxFit.contain,
            ),
          ),

          // 4. Scooter Delivery Rider (Foreground left)
          Positioned(
            left: w * 0.03,
            top: h * 0.40,
            width: w * 0.37,
            child: Image.asset(
              AppAssets.splashScooter,
              fit: BoxFit.contain,
            ),
          ),

          // 5. Cart Worker (Foreground right)
          Positioned(
            right: 0,
            top: h * 0.35,
            width: w * 0.47,
            child: Image.asset(
              AppAssets.splashCartWorker,
              fit: BoxFit.contain,
            ),
          ),

          // 6. Yellow Curved Arrow Left (Curving up from scooter/house to globe)
          Positioned(
            left: w * 0.17,
            top: h * 0.12,
            width: w * 0.12,
            child: Image.asset(
              AppAssets.splashArrowLeft,
              color: const Color(0xFFF0B83A),
              colorBlendMode: BlendMode.srcIn,
              fit: BoxFit.contain,
            ),
          ),

          // 7. Yellow Curved Arrow Right (Curving down from globe to warehouse)
          Positioned(
            right: w * 0.19,
            top: h * 0.10,
            width: w * 0.13,
            child: Image.asset(
              AppAssets.splashArrowRight,
              color: const Color(0xFFF0B83A),
              colorBlendMode: BlendMode.srcIn,
              fit: BoxFit.contain,
            ),
          ),

          // 8. Yellow Curved Arrow Bottom (Curving left from cart to scooter)
          Positioned(
            left: w * 0.38,
            top: h * 0.86,
            width: w * 0.16,
            child: Image.asset(
              AppAssets.splashArrowBottom,
              color: const Color(0xFFF0B83A),
              colorBlendMode: BlendMode.srcIn,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
