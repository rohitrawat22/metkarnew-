import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

/// Two-tone scaffold used in Forgot Password, Reset Password, and Success screens.
/// Features a dark green curved top with the MetKart logo and a warm cream bottom with a floating white card.
class TwoToneAuthScaffold extends StatelessWidget {
  final Widget cardContent;
  final Widget? bottomContent;

  const TwoToneAuthScaffold({
    super.key,
    required this.cardContent,
    this.bottomContent,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.authCreamBg,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final greenHeaderHeight = screenHeight * 0.40;

            return Stack(
              children: [
                // 1. Curved Green Top Header
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: greenHeaderHeight,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.brandGreen,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(36),
                        bottomRight: Radius.circular(36),
                      ),
                    ),
                    child: SafeArea(
                      child: Column(
                        children: [
                          AppSpacing.h12,
                          SizedBox(
                            width: 180,
                            height: 130,
                            child: Image.asset(
                              AppAssets.logo,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. Scrollable Body with Floating White Card
                Positioned.fill(
                  child: SafeArea(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: screenHeight - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom),
                        child: Column(
                          children: [
                            // Push down so card sits overlapping the green header
                            SizedBox(height: greenHeaderHeight - 110),

                            // White Floating Card
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 24.0),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(28.0),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x1A000000),
                                      blurRadius: 24,
                                      offset: Offset(0, 10),
                                    ),
                                    BoxShadow(
                                      color: Color(0x0A000000),
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: cardContent,
                              ),
                            ),

                            if (bottomContent != null) ...[
                              AppSpacing.h20,
                              bottomContent!,
                            ],

                            AppSpacing.h24,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
