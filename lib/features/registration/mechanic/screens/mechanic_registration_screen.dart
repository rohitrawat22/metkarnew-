import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

enum MechanicServiceType {
  authorizedBrandCenter,
  multiBrandServiceHub,
  independentWorkshop,
}

class MechanicServiceOption {
  final MechanicServiceType type;
  final String title;
  final IconData icon;

  const MechanicServiceOption({
    required this.type,
    required this.title,
    required this.icon,
  });
}

class MechanicRegistrationScreen extends StatefulWidget {
  const MechanicRegistrationScreen({super.key});

  @override
  State<MechanicRegistrationScreen> createState() =>
      _MechanicRegistrationScreenState();
}

class _MechanicRegistrationScreenState
    extends State<MechanicRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  MechanicServiceType _selectedServiceType =
      MechanicServiceType.independentWorkshop;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  static const List<MechanicServiceOption> _serviceOptions = [
    MechanicServiceOption(
      type: MechanicServiceType.authorizedBrandCenter,
      title: 'AUTHORIZED BRAND CENTER\nONLY',
      icon: Icons.verified_outlined,
    ),
    MechanicServiceOption(
      type: MechanicServiceType.multiBrandServiceHub,
      title: 'MULTI BRAND SERVICE HUB\nONLY',
      icon: Icons.hub_outlined,
    ),
    MechanicServiceOption(
      type: MechanicServiceType.independentWorkshop,
      title: 'INDEPENDENT / LOCAL\nWORKSHOP ONLY',
      icon: Icons.handyman_outlined,
    ),
  ];

  static const List<String> _requiredDocuments = [
    'PAN Card*',
    'Aadhaar Card*',
    'GST Number (If Applicable)',
    'Shop & Establishment License (Optional)',
    'Service Menu & Workshop Photos',
    'Bank Account Details',
  ];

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
            // 1. SCROLLABLE CONTENT (Layer 1: Scrolls under the green header)
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 2 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 2,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h16,

                  // Required Documents Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F8F9),
                        borderRadius: BorderRadius.circular(20.0),
                        border: Border.all(
                          color: const Color(0xFFEEEEEE),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Grey handle pill at top center
                          Center(
                            child: Container(
                              width: 36,
                              height: 4,
                              decoration: BoxDecoration(
                                color: const Color(0xFFCBD5E1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          AppSpacing.h12,

                          const Text(
                            'Required Documents for\nMechanic',
                            style: TextStyle(
                              color: AppColors.authTitleGold,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              height: 1.25,
                              letterSpacing: 0.2,
                            ),
                          ),

                          AppSpacing.h14,

                          // Document items list with circular checkmarks
                          ..._requiredDocuments.map((doc) => Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5.0),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFFE8F5E9),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.check,
                                          size: 13,
                                          color: AppColors.brandGreenDark,
                                        ),
                                      ),
                                    ),
                                    AppSpacing.w10,
                                    Expanded(
                                      child: Text(
                                        doc,
                                        style: TextStyle(
                                          color: doc.contains('*')
                                              ? const Color(0xFF334155)
                                              : const Color(0xFF64748B),
                                          fontSize: 13,
                                          fontWeight: doc.contains('*')
                                              ? FontWeight.w600
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // Section Title
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'SELECT THE SERVICE YOU WANT TO REGISTER FOR',
                      style: TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),

                  AppSpacing.h12,

                  // Service Type Options List
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: _serviceOptions.map((option) {
                        final isSelected =
                            _selectedServiceType == option.type;
                        return _buildServiceOptionCard(option, isSelected);
                      }).toList(),
                    ),
                  ),

                  AppSpacing.h24,
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 2 of 5)
            const RegistrationHeaderBar(
              title: 'Mechanic Registration',
              currentStep: 2,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceOptionCard(
      MechanicServiceOption option, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedServiceType = option.type;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14.0),
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? const Color(0x121B5E39)
                  : const Color(0x06000000),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon in circular light mint-green background
            Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  option.icon,
                  color: AppColors.brandGreenDark,
                  size: 22,
                ),
              ),
            ),

            AppSpacing.w12,

            // Title
            Expanded(
              child: Text(
                option.title,
                style: const TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                  letterSpacing: 0.2,
                ),
              ),
            ),

            AppSpacing.w8,

            // "Register Now" Button (Solid if selected, outlined if unselected)
            GestureDetector(
              onTap: () {
                setState(() {
                  _selectedServiceType = option.type;
                });
                Get.toNamed(AppRoutes.mechanicInformation);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(22.0),
                  border: Border.all(
                    color: AppColors.brandGreenDark,
                    width: 1.4,
                  ),
                ),
                child: Text(
                  'REGISTER NOW',
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.brandGreenDark,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
