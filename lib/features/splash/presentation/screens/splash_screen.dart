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
            final safeTop = MediaQuery.of(context).padding.top;

            // Illustration sizing
            final illustrationWidth = screenWidth.clamp(310.0, 400.0);
            final illustrationHeight = (illustrationWidth / 393.0) * 350.0;
            final illustrationTop = (safeTop + 195.0).clamp(195.0, screenHeight * 0.33);

            // Trees sizing: High-res Group 6 and Group 7
            final leftTreeWidth = (screenWidth * 0.27).clamp(95.0, 120.0);
            final rightTreeWidth = (screenWidth * 0.25).clamp(90.0, 112.0);
            final maxTreeHeight = leftTreeWidth / 0.753; // ~145-155dp

            // Button sizing & position positioned cleanly ABOVE trees
            final buttonWidth = (screenWidth * 0.76).clamp(275.0, 310.0);
            const buttonHeight = 52.0;
            final buttonBottom = (maxTreeHeight + 24.0).clamp(168.0, screenHeight * 0.24);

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
                        child: Image.asset(
                          AppAssets.logo,
                          fit: BoxFit.contain,
                        ),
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

                  // 5. Start Pill Button (Positioned safely above tree canopy)
                  Positioned(
                    bottom: buttonBottom,
                    left: (screenWidth - buttonWidth) / 2,
                    width: buttonWidth,
                    height: buttonHeight,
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
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
