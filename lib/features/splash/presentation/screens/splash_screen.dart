// ignore_for_file: deprecated_member_use
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/splash_constants.dart';
import '../../controllers/splash_controller.dart';
import '../widgets/splash_illustration.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.splashBackground,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;
            final mediaQuery = MediaQuery.of(context);
            final safeTop = mediaQuery.padding.top;
            final safeBottom = mediaQuery.padding.bottom;

            // 1. Illustration sizing & responsive vertical positioning
            final illustrationWidth = math.min(screenWidth * 0.92, 390.0);
            final illustrationHeight = (illustrationWidth / 393.0) * 350.0;
            final minIllustrationTop = safeTop + 130.0;
            final maxIllustrationTop = math.max(minIllustrationTop, screenHeight * 0.33);
            final illustrationTop = (safeTop + 175.0).clamp(
              minIllustrationTop,
              maxIllustrationTop,
            );

            // 2. Corner Trees: High-res Group 6 and Group 7
            final leftTreeWidth = (screenWidth * 0.27).clamp(95.0, 120.0);
            final rightTreeWidth = (screenWidth * 0.25).clamp(90.0, 112.0);

            // 3. Production-Ready Bottom-Anchored Start Button
            // Respects device safe areas (iPhone home indicator, Android gesture/nav bars)
            final buttonWidth = math.min(screenWidth * 0.78, 320.0).clamp(260.0, 320.0);
            const buttonHeight = SplashConstants.buttonHeight; // 52.0
            final buttonBottom = safeBottom > 0 ? safeBottom + 16.0 : 28.0;

            return SizedBox(
              width: screenWidth,
              height: screenHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // 1. Bottom Left Trees (Group 7.png)
                  Positioned(
                    left: 0,
                    bottom: 0,
                    width: leftTreeWidth,
                    child: Image.asset(
                      AppAssets.treeLeft,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.bottomLeft,
                    ),
                  ),

                  // 2. Bottom Right Trees (Group 6.png)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    width: rightTreeWidth,
                    child: Image.asset(
                      AppAssets.treeRight,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.bottomRight,
                    ),
                  ),

                  // 3. MetKart Logo with Tagline (Top center)
                  Positioned(
                    top: safeTop + 16,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: SizedBox(
                        width: 215,
                        height: 135,
                        child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
                      ),
                    ),
                  ),

                  // 4. Center Multi-Component Illustration (360 Cycle with Yellow Arrows)
                  Positioned(
                    top: illustrationTop,
                    left: (screenWidth - illustrationWidth) / 2,
                    width: illustrationWidth,
                    height: illustrationHeight,
                    child: SplashIllustration(
                      width: illustrationWidth,
                      height: illustrationHeight,
                    ),
                  ),

                  // 5. Production-Ready Start Button (Base in bottom with safeArea & responsive centering)
                  Positioned(
                    bottom: buttonBottom,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: SizedBox(
                        width: buttonWidth,
                        height: buttonHeight,
                        child: Semantics(
                          button: true,
                          label: SplashConstants.buttonText,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: AppColors.goldGradient,
                              borderRadius: BorderRadius.circular(999.0),
                              border: Border.all(
                                color: AppColors.goldButtonBorder,
                                width: 1.6,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x35000000),
                                  blurRadius: 14,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(999.0),
                                splashColor: Colors.white.withOpacity(0.25),
                                highlightColor: Colors.white.withOpacity(0.12),
                                onTap: controller.onStartPressed,
                                child: const Center(
                                  child: Text(
                                    SplashConstants.buttonText,
                                    style: TextStyle(
                                      color: AppColors.goldButtonText,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
