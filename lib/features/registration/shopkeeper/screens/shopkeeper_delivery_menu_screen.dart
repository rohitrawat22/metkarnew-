import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen for adding delivery menu, storefront photos, delivery timings,
/// and online ordering device type in Shopkeeper Onboarding.
class ShopkeeperDeliveryMenuScreen extends StatefulWidget {
  const ShopkeeperDeliveryMenuScreen({super.key});

  @override
  State<ShopkeeperDeliveryMenuScreen> createState() =>
      _ShopkeeperDeliveryMenuScreenState();
}

class _ShopkeeperDeliveryMenuScreenState
    extends State<ShopkeeperDeliveryMenuScreen> {
  final ScrollController _scrollController = ScrollController();

  // Timings
  String _openTime = '09:00 AM';
  String _closeTime = '10:00 PM';

  final List<String> _timeOptions = [
    '06:00 AM',
    '07:00 AM',
    '08:00 AM',
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM',
    '06:00 PM',
    '07:00 PM',
    '08:00 PM',
    '09:00 PM',
    '10:00 PM',
    '11:00 PM',
  ];

  // Open Days (Monday = 0, Sunday = 6)
  final Set<int> _selectedDays = {0, 1, 2, 3, 4, 5, 6}; // All days by default

  // Selected Device (0 = App, 1 = Dashboard, 2 = POS)
  int _selectedDevice = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleDay(int index) {
    setState(() {
      if (_selectedDays.contains(index)) {
        _selectedDays.remove(index);
      } else {
        _selectedDays.add(index);
      }
    });
  }

  void _toggleAllDays() {
    setState(() {
      if (_selectedDays.length == 7) {
        _selectedDays.clear();
      } else {
        _selectedDays.addAll([0, 1, 2, 3, 4, 5, 6]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = ShopkeeperHeaderBar.getHeight(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Progress Bar (Step 3 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 3,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 1: ADD DELIVERY MENU
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.image_outlined,
                      titleText: 'ADD DELIVERY MENU',
                      children: [
                        _buildSectionLabel(
                          title: 'CLICK TO UPLOAD MENU IMAGES:',
                          subtitle: 'JPEG, PNG, JPG with size less than 5 MB',
                        ),
                        AppSpacing.h10,
                        _buildDashedUploadBox(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF7ED),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(0xFFE8DCBE),
                                  width: 1.2,
                                ),
                              ),
                              child: Image.asset(
                                'assets/product_page/Organic Quinoa.png',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => const Center(
                                  child: Icon(
                                    Icons.restaurant_menu_rounded,
                                    color: AppColors.authTitleGold,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          buttonText: 'Change Image',
                          onButtonTap: () {
                            Get.snackbar(
                              'Upload Menu',
                              'Select image to upload menu items.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                        AppSpacing.h12,
                        _buildGuidelineBox(
                          prefix: 'Basic guidelines to upload: ',
                          text:
                              'Ensure photo is clear and well-lit with all item names and prices clearly readable.',
                        ),
                        AppSpacing.h16,
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'UPLOAD SPREADSHEET (CSV OR EXCEL)',
                                    style: TextStyle(
                                      color: Color(0xFF005B64),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  AppSpacing.h2,
                                  const Text(
                                    'Bulk menu item upload via spreadsheet',
                                    style: TextStyle(
                                      color: AppColors.authTitleGold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            AppSpacing.w10,
                            OutlinedButton.icon(
                              onPressed: () {
                                Get.snackbar(
                                  'Upload Spreadsheet',
                                  'Choose CSV or Excel spreadsheet file.',
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              },
                              icon: const Icon(
                                Icons.description_outlined,
                                size: 16,
                                color: AppColors.brandGreenDark,
                              ),
                              label: const Text(
                                'Upload File',
                                style: TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                  color: AppColors.brandGreenDark,
                                  width: 1.3,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                backgroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 2: ADD SHOPKEEPER PROFILE & STOREFRONT IMAGE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.image_outlined,
                      titleText: 'ADD SHOPKEEPER PROFILE & STOREFRONT IMAGE',
                      children: [
                        // Sub-section 1: Profile Image
                        _buildSectionLabel(
                          title: 'UPLOAD SHOPKEEPER PROFILE IMAGE',
                          subtitle: 'JPEG, PNG, JPG with size up-to 5 MB',
                        ),
                        AppSpacing.h10,
                        _buildDashedUploadBox(
                          leading: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFE0F2FE),
                              border: Border.all(
                                color: const Color(0xFFE8DCBE),
                                width: 1.4,
                              ),
                            ),
                            child: ClipOval(
                              child: Container(
                                color: const Color(0xFFF1F5F9),
                                child: const Center(
                                  child: Icon(
                                    Icons.person_rounded,
                                    size: 38,
                                    color: AppColors.brandGreenDark,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          buttonText: 'Change Photo',
                          onButtonTap: () {
                            Get.snackbar(
                              'Profile Image',
                              'Select a clear face photo of the shopkeeper.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                        AppSpacing.h12,
                        _buildGuidelineBox(
                          prefix: 'Example - ',
                          text:
                              'Upload shopkeeper profile image: Clear face view for delivery boy and customer identification.',
                        ),

                        AppSpacing.h16,

                        // Sub-section 2: Storefront & Inventory
                        _buildSectionLabel(
                          title: 'STOREFRONT & INVENTORY PHOTO',
                          subtitle: 'JPEG, PNG, JPG with size up-to 5 MB',
                        ),
                        AppSpacing.h10,
                        _buildDashedUploadBox(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 65,
                              height: 52,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(0xFFE8DCBE),
                                  width: 1.2,
                                ),
                              ),
                              child: Image.asset(
                                'assets/product_page/Avocados.png',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => const Center(
                                  child: Icon(
                                    Icons.storefront_rounded,
                                    color: AppColors.brandGreenDark,
                                    size: 26,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          buttonText: 'Change Photo',
                          onButtonTap: () {
                            Get.snackbar(
                              'Storefront Photo',
                              'Select storefront entrance and inventory photos.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                        AppSpacing.h12,
                        _buildGuidelineBox(
                          prefix: 'Basic guidelines: ',
                          text:
                              'Upload clear photos showing the outside entrance/board of the shop and inside inventory/shelves to help customers and delivery partners locate your store.',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 3: SHOPKEEPER DELIVERY TIMING
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.access_time_rounded,
                      titleText: 'SHOPKEEPER DELIVERY TIMING',
                      children: [
                        // Open & Close Dropdowns
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'OPEN TIME',
                                    style: TextStyle(
                                      color: Color(0xFF005B64),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  AppSpacing.h6,
                                  _buildTimeDropdown(
                                    value: _openTime,
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _openTime = val);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            AppSpacing.w14,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'CLOSE TIME',
                                    style: TextStyle(
                                      color: Color(0xFF005B64),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  AppSpacing.h6,
                                  _buildTimeDropdown(
                                    value: _closeTime,
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _closeTime = val);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        AppSpacing.h16,

                        // Mark Open Days Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'MARK OPEN DAYS (CLICK CHECK WISE)',
                              style: TextStyle(
                                color: Color(0xFF005B64),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                            GestureDetector(
                              onTap: _toggleAllDays,
                              child: Text(
                                _selectedDays.length == 7
                                    ? 'Deselect All'
                                    : 'Select All',
                                style: const TextStyle(
                                  color: AppColors.authTitleGold,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        AppSpacing.h10,

                        // 7 Days Grid (2 columns matching screenshot)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  _buildDayCheckbox(0, 'Monday'),
                                  AppSpacing.h8,
                                  _buildDayCheckbox(2, 'Wednesday'),
                                  AppSpacing.h8,
                                  _buildDayCheckbox(4, 'Friday'),
                                  AppSpacing.h8,
                                  _buildDayCheckbox(6, 'Sunday'),
                                ],
                              ),
                            ),
                            AppSpacing.w12,
                            Expanded(
                              child: Column(
                                children: [
                                  _buildDayCheckbox(1, 'Tuesday'),
                                  AppSpacing.h8,
                                  _buildDayCheckbox(3, 'Thursday'),
                                  AppSpacing.h8,
                                  _buildDayCheckbox(5, 'Saturday'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 4: SELECT DEVICE TYPE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.phone_android_rounded,
                      titleText:
                          'SELECT THE DEVICE TYPE YOU WILL USE FOR ONLINE ORDERING',
                      children: [
                        _buildDeviceOption(
                          index: 0,
                          icon: Icons.smartphone_rounded,
                          title: 'METKART SHOPKEEPER PARTNER APP',
                          isComingSoon: false,
                        ),
                        AppSpacing.h10,
                        _buildDeviceOption(
                          index: 1,
                          icon: Icons.desktop_windows_outlined,
                          title: 'METKART SHOPKEEPER PARTNER DASHBOARD',
                          isComingSoon: true,
                        ),
                        AppSpacing.h10,
                        _buildDeviceOption(
                          index: 2,
                          icon: Icons.credit_card_rounded,
                          title: 'POINT OF SALE SYSTEM (POS)',
                          isComingSoon: true,
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h24,

                  // PROCEED BUTTON
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.shopkeeperDocuments);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'PROCEED TO NEXT STEP',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            AppSpacing.w8,
                            Icon(Icons.arrow_forward_rounded, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. HEADER APP BAR (Dynamic role registration & step badge)
            const ShopkeeperHeaderBar(
              currentStep: 3,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildCardContainer({
    required IconData titleIcon,
    required String titleText,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(
          color: const Color(0xFFE8DCBE),
          width: 1.0,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(titleIcon, size: 18, color: AppColors.authTitleGold),
              AppSpacing.w8,
              Expanded(
                child: Text(
                  titleText,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.h10,
          const Divider(color: Color(0xFFF1E6D0), height: 1),
          AppSpacing.h14,
          ...children,
        ],
      ),
    );
  }

  Widget _buildSectionLabel({
    required String title,
    required String subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF005B64),
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
        AppSpacing.h2,
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDashedUploadBox({
    required Widget leading,
    required String buttonText,
    required VoidCallback onButtonTap,
  }) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        color: const Color(0xFFA7F3D0),
        strokeWidth: 1.3,
        radius: 14.0,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.0),
          color: const Color(0xFFFBFDFC),
        ),
        child: Row(
          children: [
            leading,
            AppSpacing.w14,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 34,
                  child: ElevatedButton.icon(
                    onPressed: onButtonTap,
                    icon: const Icon(Icons.file_upload_outlined, size: 16),
                    label: Text(
                      buttonText,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brandGreenDark,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                AppSpacing.h4,
                const Row(
                  children: [
                    Icon(
                      Icons.refresh_rounded,
                      size: 13,
                      color: AppColors.authTitleGold,
                    ),
                    AppSpacing.w4,
                    Text(
                      'RE-UPLOAD OPTION',
                      style: TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuidelineBox({
    required String prefix,
    required String text,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F8F2),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF047857),
            height: 1.35,
          ),
          children: [
            TextSpan(
              text: prefix,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            TextSpan(text: text),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeDropdown({
    required String value,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF64748B),
          ),
          style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          items: _timeOptions.map((time) {
            return DropdownMenuItem<String>(
              value: time,
              child: Text(time),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildDayCheckbox(int index, String label) {
    final isChecked = _selectedDays.contains(index);
    return GestureDetector(
      onTap: () => _toggleDay(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isChecked ? const Color(0xFFF0FDF4) : Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
            color: isChecked
                ? const Color(0xFF047857)
                : const Color(0xFFCBD5E1),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: isChecked
                    ? const Color(0xFF047857)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: isChecked
                      ? const Color(0xFF047857)
                      : const Color(0xFF94A3B8),
                  width: 1.4,
                ),
              ),
              child: isChecked
                  ? const Icon(
                      Icons.check,
                      size: 13,
                      color: Colors.white,
                    )
                  : null,
            ),
            AppSpacing.w8,
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isChecked
                      ? const Color(0xFF047857)
                      : const Color(0xFF475569),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceOption({
    required int index,
    required IconData icon,
    required String title,
    required bool isComingSoon,
  }) {
    final isSelected = _selectedDevice == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDevice = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF0FDF4) : Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE8DCBE),
            width: isSelected ? 1.4 : 1.0,
          ),
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 20,
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFFD97706),
                ),
              ),
            ),

            AppSpacing.w12,

            // Title & Coming Soon Badge
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFF047857)
                            : const Color(0xFF1E293B),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  if (isComingSoon) ...[
                    AppSpacing.w6,
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6.0,
                        vertical: 2.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: const Text(
                        'COMING SOON',
                        style: TextStyle(
                          color: Color(0xFFD97706),
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            AppSpacing.w10,

            // Radio Indicator
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFF94A3B8),
                  width: 1.8,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.brandGreenDark,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// Lightweight CustomPainter that renders dashed borders around upload boxes
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius;

  _DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.2,
    this.radius = 12.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const dashWidth = 5.0;
    const dashSpace = 3.5;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final length = math.min(dashWidth, metric.length - distance);
        final extractPath = metric.extractPath(distance, distance + length);
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
