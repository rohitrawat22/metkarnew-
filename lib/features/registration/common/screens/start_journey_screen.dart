import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../models/business_type.dart';
import '../../controllers/registration_controller.dart';
import '../widgets/business_type_card.dart';
import '../widgets/registration_header_bar.dart';
import '../widgets/registration_progress_bar.dart';

/// Step 1 of 5: Start Your Journey
/// Select business category: Shopkeeper, Restaurant, Mechanic, or Scrap Vendor.
class StartJourneyScreen extends StatefulWidget {
  const StartJourneyScreen({super.key});

  @override
  State<StartJourneyScreen> createState() => _StartJourneyScreenState();
}

class _StartJourneyScreenState extends State<StartJourneyScreen> {
  final ScrollController _scrollController = ScrollController();
  late final RegistrationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.isRegistered<RegistrationController>()
        ? Get.find<RegistrationController>()
        : Get.put(RegistrationController());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (Navigator.of(context).canPop()) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = RegistrationHeaderBar.getHeight(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT BODY
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Progress Bar on top of page (Step 1 of 5)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() {
                      final isSelected =
                          _controller.selectedType.value != null;
                      final total = _controller.totalSteps;
                      return RegistrationProgressBar(
                        currentStep: isSelected ? 1 : 0,
                        totalSteps: total,
                        height: 4.5,
                      );
                    }),
                  ),

                  AppSpacing.h16,

                  // Main Selection Body
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Title
                        const Text(
                          'Select Business Category',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.authTitleGold,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.2,
                          ),
                        ),

                        AppSpacing.h8,

                        // Subtitle
                        const Text(
                          'Select your business type to proceed with your vendor registration.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 13,
                            height: 1.45,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        AppSpacing.h20,

                        // 4 Business Entity Selection Cards
                        Obx(() {
                          final currentSelected =
                              _controller.selectedType.value;
                          return Column(
                            children: BusinessTypeModel.allTypes.map((model) {
                              return BusinessTypeCard(
                                model: model,
                                isSelected: currentSelected == model.type,
                                onTap: () => _controller.selectType(model.type),
                              );
                            }).toList(),
                          );
                        }),

                        AppSpacing.h16,

                        // Register Your Business Action Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _controller.continueToNextStep,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.authButtonGreen,
                              foregroundColor: AppColors.textLight,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Register Your Business',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                AppSpacing.w8,
                                Icon(Icons.arrow_forward_rounded, size: 18),
                              ],
                            ),
                          ),
                        ),

                        AppSpacing.h32,
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. GREEN APP BAR (Standard round and green, consistent with all steps)
            RegistrationHeaderBar(
              title: 'Start Your Journey',
              currentStep: 1,
              totalSteps: 5,
              onBack: _handleBack,
            ),
          ],
        ),
      ),
    );
  }
}
