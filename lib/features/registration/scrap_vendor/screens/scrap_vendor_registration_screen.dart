import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

enum ScrapFacilityType {
  industrialScrapDealer,
  commercialHouseholdHub,
}

class ScrapFacilityOption {
  final ScrapFacilityType type;
  final String title;
  final IconData icon;

  const ScrapFacilityOption({
    required this.type,
    required this.title,
    required this.icon,
  });
}

class ScrapVendorRegistrationScreen extends StatefulWidget {
  const ScrapVendorRegistrationScreen({super.key});

  @override
  State<ScrapVendorRegistrationScreen> createState() =>
      _ScrapVendorRegistrationScreenState();
}

class _ScrapVendorRegistrationScreenState
    extends State<ScrapVendorRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  ScrapFacilityType _selectedFacilityType =
      ScrapFacilityType.industrialScrapDealer;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  static const List<ScrapFacilityOption> _facilityOptions = [
    ScrapFacilityOption(
      type: ScrapFacilityType.industrialScrapDealer,
      title: 'INDUSTRIAL SCRAP\nDEALER ONLY',
      icon: Icons.precision_manufacturing_outlined,
    ),
    ScrapFacilityOption(
      type: ScrapFacilityType.commercialHouseholdHub,
      title: 'COMMERCIAL &\nHOUSEHOLD SCRAP HUB',
      icon: Icons.warehouse_outlined,
    ),
  ];

  static const List<String> _requiredDocuments = [
    'Owner PAN Card & Aadhaar Card*',
    'Scrap Merchant Permit / PCB NOC*',
    'GST Registration (If Applicable)',
    'Yard / Storage Facility Photos',
    'Bank Account Details',
  ];

  void _onRegisterNow(ScrapFacilityOption option) {
    setState(() {
      _selectedFacilityType = option.type;
    });

    Get.toNamed(AppRoutes.scrapVendorInquiry);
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

                  // ================= REQUIRED DOCUMENTS CARD =================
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

                          // Title Row with Gold Document Icon
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.description_outlined,
                                color: AppColors.authTitleGold,
                                size: 22,
                              ),
                              AppSpacing.w10,
                              Expanded(
                                child: Text(
                                  'Required Documents for\nScrap Vendor',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w700,
                                    height: 1.25,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                            ],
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

                  // ================= SECTION TITLE =================
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'SELECT THE FACILITY TYPE YOU WANT TO REGISTER FOR',
                      style: TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // ================= FACILITY TYPE VERTICAL CARDS =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: _facilityOptions.map((option) {
                        final isSelected =
                            _selectedFacilityType == option.type;
                        return _buildFacilityCard(option, isSelected);
                      }).toList(),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 2 of 5)
            const RegistrationHeaderBar(
              title: 'Scrap Vendor Registration',
              currentStep: 2,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFacilityCard(ScrapFacilityOption option, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFacilityType = option.type;
        });
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 22.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE2E8F0),
            width: isSelected ? 1.6 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? const Color(0x121B5E39)
                  : const Color(0x06000000),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Center icon in rounded light mint-green background
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Center(
                child: Icon(
                  option.icon,
                  color: AppColors.brandGreenDark,
                  size: 28,
                ),
              ),
            ),

            AppSpacing.h16,

            // Centered Title in Gold
            Text(
              option.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.authTitleGold,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                height: 1.3,
                letterSpacing: 0.3,
              ),
            ),

            AppSpacing.h16,

            // "Register Now" Button (Solid if selected, outlined if unselected)
            GestureDetector(
              onTap: () => _onRegisterNow(option),
              child: Container(
                width: 200,
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(24.0),
                  border: Border.all(
                    color: AppColors.brandGreenDark,
                    width: 1.4,
                  ),
                ),
                child: Center(
                  child: Text(
                    'REGISTER NOW',
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppColors.brandGreenDark,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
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
