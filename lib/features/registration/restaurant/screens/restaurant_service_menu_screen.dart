// ignore_for_file: deprecated_member_use, unnecessary_underscores
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';
import '../controllers/restaurant_controller.dart';

/// Step 3 of 5 in Restaurant Onboarding:
/// Service Menu, Outlet Photos, Regional Cuisines & Operational Details.
class RestaurantServiceMenuScreen extends StatefulWidget {
  const RestaurantServiceMenuScreen({super.key});

  @override
  State<RestaurantServiceMenuScreen> createState() =>
      _RestaurantServiceMenuScreenState();
}

class _RestaurantServiceMenuScreenState
    extends State<RestaurantServiceMenuScreen> {
  final ScrollController _scrollController = ScrollController();

  Future<void> _handlePickMenuImage() async {
    final c = RestaurantController.ensure();
    final source = await c.showImageSourceSheet(context);
    if (source != null) {
      await c.pickMenuWithSource(source);
    }
  }

  Future<void> _handlePickStorefrontImage() async {
    final c = RestaurantController.ensure();
    final source = await c.showImageSourceSheet(context);
    if (source != null) {
      await c.pickStorefrontWithSource(source);
    }
  }

  // Cuisines section expansion & selections
  bool _isCuisinesExpanded = true;
  final Set<String> _selectedCuisines = {
    'North Indian',
    'South Indian',
    'Biryani',
  };

  static const List<String> _allCuisines = [
    'North Indian',
    'South Indian',
    'Biryani',
    'Mughlai',
    'Street Food',
    'Maharashtrian',
    'Bengali',
    'Bihari',
    'Goan',
    'Assamese',
    'Chettinad',
    'Malwani',
    'Odia',
    'Tamil',
    'Kathiyawadi',
    'Mangalorean',
    'Lucknowi',
    'Modern Indian',
    'Rajasthani',
    'Hyderabadi',
    'Gujarati',
    'Kashmiri',
    'Malabari',
    'Kerala',
    'Andhra',
    'Awadhi',
    'Sindhi',
    'Naga',
    'Nepalese',
    'Saoji',
    'Himachali',
    'Garhwali',
    'Bohri',
    'Mizo',
    'Tripura',
    'Meghalaya',
    'Sikkimese',
    'Parsi',
    'North Eastern',
  ];

  // Timings
  String _openTime = '09:00 AM';
  String _closeTime = '11:00 PM';
  static const List<String> _timeSlots = [
    '06:00 AM',
    '07:00 AM',
    '08:00 AM',
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM',
    '01:00 PM',
    '02:00 PM',
    '08:00 PM',
    '09:00 PM',
    '10:00 PM',
    '11:00 PM',
    '11:59 PM',
  ];

  // Open days
  final Set<String> _selectedDays = {
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  };

  static const List<String> _allDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  // Ordering Device Type
  int _selectedDeviceIndex = 0; // 0: Partner App, 1: Dashboard, 2: POS

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleCuisine(String cuisine) {
    setState(() {
      if (_selectedCuisines.contains(cuisine)) {
        _selectedCuisines.remove(cuisine);
      } else {
        _selectedCuisines.add(cuisine);
      }
    });
  }

  void _toggleDay(String day) {
    setState(() {
      if (_selectedDays.contains(day)) {
        _selectedDays.remove(day);
      } else {
        _selectedDays.add(day);
      }
    });
  }

  void _toggleAllDays() {
    setState(() {
      if (_selectedDays.length == _allDays.length) {
        _selectedDays.clear();
      } else {
        _selectedDays.addAll(_allDays);
      }
    });
  }

  void _proceedToNextStep() {
    if (_selectedCuisines.isEmpty) {
      Get.snackbar(
        'Select Cuisine',
        'Please select at least one regional cuisine for your restaurant.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (_selectedDays.isEmpty) {
      Get.snackbar(
        'Select Open Days',
        'Please select at least one operating day.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    final c = RestaurantController.ensure();
    c.selectedCuisines.assignAll(_selectedCuisines);
    c.openTime.value = _openTime;
    c.closeTime.value = _closeTime;
    c.selectedDays.assignAll(_selectedDays);
    c.selectedDeviceIndex.value = _selectedDeviceIndex;

    Get.toNamed(AppRoutes.restaurantDocuments);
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
        backgroundColor: const Color(0xFFFBFBFB),
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT BODY
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 3 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 3,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  // Subtitle
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Configure delivery menu, regional cuisines & operational setup',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // 1. ADD DELIVERY MENU CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildWarmCard(
                      icon: Icons.restaurant_menu_rounded,
                      title: 'ADD DELIVERY MENU',
                      children: [
                        _buildSectionLabel(
                          title: 'CLICK TO UPLOAD MENU IMAGES:',
                          subtitle: 'JPEG, PNG, JPG with size less than 5 MB',
                        ),
                        AppSpacing.h10,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final path = c.menuCardPath.value;
                          final hasFile = path != null && path.isNotEmpty;

                          return _buildDashedUploadBox(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF7ED),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFE8DCBE),
                                    width: 1.2,
                                  ),
                                ),
                                child: hasFile
                                    ? Image.file(
                                        File(path),
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Center(
                                          child: Icon(
                                            Icons.restaurant_rounded,
                                            color: AppColors.authTitleGold,
                                            size: 30,
                                          ),
                                        ),
                                      )
                                    : Image.asset(
                                        'assets/product_page/Organic Quinoa.png',
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                const Center(
                                          child: Icon(
                                            Icons.restaurant_rounded,
                                            color: AppColors.authTitleGold,
                                            size: 30,
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            fileName: hasFile ? c.menuCardFileName.value : null,
                            buttonText: hasFile ? 'Change Image' : 'Upload Menu',
                            onButtonTap: _handlePickMenuImage,
                            onClear: hasFile
                                ? () => c.menuCardPath.value = null
                                : null,
                          );
                        }),
                        AppSpacing.h12,
                        _buildGuidelineBox(
                          prefix: 'Basic guidelines to upload: ',
                          text:
                              'Ensure menu photos are clear and well-lit with all dish names and prices clearly readable.',
                        ),
                        AppSpacing.h16,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final hasSpreadsheet =
                              c.menuSpreadsheetPath.value != null;
                          final fileName = c.menuSpreadsheetFileName.value;

                          return Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'UPLOAD SPREADSHEET (CSV OR EXCEL)',
                                      style: TextStyle(
                                        color: Color(0xFF0F5132),
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      hasSpreadsheet
                                          ? fileName
                                          : 'Bulk menu item upload via spreadsheet',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: hasSpreadsheet
                                            ? AppColors.brandGreenDark
                                            : AppColors.authTitleGold,
                                        fontSize: 11,
                                        fontWeight: hasSpreadsheet
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              AppSpacing.w10,
                              OutlinedButton.icon(
                                onPressed: () => c.pickSpreadsheet(),
                                icon: Icon(
                                  hasSpreadsheet
                                      ? Icons.check_circle_rounded
                                      : Icons.table_chart_outlined,
                                  size: 16,
                                  color: AppColors.brandGreenDark,
                                ),
                                label: Text(
                                  hasSpreadsheet ? 'Change File' : 'Upload File',
                                  style: const TextStyle(
                                    color: AppColors.brandGreenDark,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: AppColors.brandGreenDark,
                                    width: 1.2,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 2. ADD RESTAURANT PROFILE IMAGE CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildWarmCard(
                      icon: Icons.image_outlined,
                      title: 'ADD RESTAURANT PROFILE IMAGE',
                      children: [
                        _buildSectionLabel(
                          title: 'UPLOAD RESTAURANT PROFILE IMAGE',
                          subtitle: 'JPEG, PNG, JPG with size up to 5 MB',
                        ),
                        AppSpacing.h10,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final path = c.storefrontPhotosPath.value;
                          final hasFile = path != null && path.isNotEmpty;

                          return _buildDashedUploadBox(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFE8DCBE),
                                    width: 1.2,
                                  ),
                                ),
                                child: hasFile
                                    ? Image.file(
                                        File(path),
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Center(
                                          child: Icon(
                                            Icons.storefront_rounded,
                                            color: Color(0xFFFDE68A),
                                            size: 30,
                                          ),
                                        ),
                                      )
                                    : const Center(
                                        child: Icon(
                                          Icons.storefront_rounded,
                                          color: Color(0xFFFDE68A),
                                          size: 30,
                                        ),
                                      ),
                              ),
                            ),
                            fileName: hasFile
                                ? c.storefrontPhotosFileName.value
                                : null,
                            buttonText:
                                hasFile ? 'Change Photo' : 'Upload Photo',
                            onButtonTap: _handlePickStorefrontImage,
                            onClear: hasFile
                                ? () => c.storefrontPhotosPath.value = null
                                : null,
                          );
                        }),
                        AppSpacing.h12,
                        _buildGuidelineBox(
                          prefix: 'Example - Upload restaurant profile image: ',
                          text:
                              'High quality photo of restaurant entrance, dining area or logo for delivery boy and customer identification.',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 3. MOST POPULAR / REGIONAL INDIAN CUISINES CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCuisinesCard(),
                  ),

                  AppSpacing.h16,

                  // 4. RESTAURANT DELIVERY TIMING CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildTimingsCard(),
                  ),

                  AppSpacing.h16,

                  // 5. SELECT DEVICE TYPE FOR ONLINE ORDERING CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDeviceTypeCard(),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: PROCEED TO NEXT STEP
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _proceedToNextStep,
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
                                fontWeight: FontWeight.w700,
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 3 of 5)
            const RegistrationHeaderBar(
              title: 'Service Menu & Operations',
              currentStep: 3,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // WIDGET HELPERS
  // ==========================================

  Widget _buildWarmCard({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppColors.authTitleGold,
                size: 20,
              ),
              AppSpacing.w8,
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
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
            color: Color(0xFF0F5132),
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 11.0,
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
    String? fileName,
    VoidCallback? onClear,
  }) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        color: const Color(0xFF1B5E39).withValues(alpha: 0.45),
        radius: 12.0,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          color: const Color(0xFFFBFDFC),
        ),
        child: Row(
          children: [
            leading,
            AppSpacing.w14,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton.icon(
                    onPressed: onButtonTap,
                    icon: const Icon(
                      Icons.upload_rounded,
                      size: 16,
                      color: Colors.white,
                    ),
                    label: Text(
                      buttonText,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B5E39),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 8.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                  if (fileName != null && fileName.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      fileName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: onButtonTap,
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.refresh_rounded,
                              size: 13,
                              color: AppColors.authTitleGold,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'RE-UPLOAD',
                              style: TextStyle(
                                color: AppColors.authTitleGold,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (onClear != null) ...[
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: onClear,
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.close_rounded,
                                size: 13,
                                color: Color(0xFFEF4444),
                              ),
                              SizedBox(width: 2),
                              Text(
                                'REMOVE',
                                style: TextStyle(
                                  color: Color(0xFFEF4444),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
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
        color: const Color(0xFFEBF7F0),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: const Color(0xFFD1EFE0),
          width: 1.0,
        ),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: prefix,
              style: const TextStyle(
                color: Color(0xFF0F5132),
                fontSize: 11.0,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            TextSpan(
              text: text,
              style: const TextStyle(
                color: Color(0xFF1E3A2B),
                fontSize: 11.0,
                fontWeight: FontWeight.w400,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // SECTION 3: CUISINES CARD (Image 2)
  // ==========================================
  Widget _buildCuisinesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Accordion bar
          GestureDetector(
            onTap: () {
              setState(() {
                _isCuisinesExpanded = !_isCuisinesExpanded;
              });
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    '1. Most Popular / Regional Indian Cuisines',
                    style: TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                AppSpacing.w8,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7.0,
                    vertical: 2.0,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.brandGreenDark,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    '${_selectedCuisines.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _isCuisinesExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.authTitleGold,
                  size: 22,
                ),
              ],
            ),
          ),

          if (_isCuisinesExpanded) ...[
            const SizedBox(height: 16),
            // 2-column grid of cuisines
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _allCuisines.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 3.2,
              ),
              itemBuilder: (context, index) {
                final cuisine = _allCuisines[index];
                final isSelected = _selectedCuisines.contains(cuisine);
                return _buildCuisineCapsule(cuisine, isSelected);
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCuisineCapsule(String cuisine, bool isSelected) {
    return GestureDetector(
      onTap: () => _toggleCuisine(cuisine),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E9) : Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE8D375),
            width: isSelected ? 1.5 : 1.1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.brandGreenDark : Colors.white,
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFFCBD5E1),
                  width: 1.4,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 13,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                cuisine,
                style: TextStyle(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFF334155),
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // SECTION 4: RESTAURANT DELIVERY TIMING (Image 3)
  // ==========================================
  Widget _buildTimingsCard() {
    final allSelected = _selectedDays.length == _allDays.length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                color: AppColors.authTitleGold,
                size: 20,
              ),
              AppSpacing.w8,
              Text(
                'RESTAURANT DELIVERY TIMING',
                style: TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Dropdowns Row: Open Time & Close Time
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'OPEN TIME',
                      style: TextStyle(
                        color: Color(0xFF0F5132),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _buildTimeDropdown(
                      value: _openTime,
                      onChanged: (val) {
                        if (val != null) setState(() => _openTime = val);
                      },
                    ),
                  ],
                ),
              ),
              AppSpacing.w12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CLOSE TIME',
                      style: TextStyle(
                        color: Color(0xFF0F5132),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _buildTimeDropdown(
                      value: _closeTime,
                      onChanged: (val) {
                        if (val != null) setState(() => _closeTime = val);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Mark Open Days Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'MARK OPEN DAYS (CLICK CHECK WISE)',
                style: TextStyle(
                  color: Color(0xFF0F5132),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
              GestureDetector(
                onTap: _toggleAllDays,
                child: Text(
                  allSelected ? 'Deselect All' : 'Select All',
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // 2-column grid of days
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _allDays.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 8,
              childAspectRatio: 3.4,
            ),
            itemBuilder: (context, index) {
              final day = _allDays[index];
              final isSelected = _selectedDays.contains(day);
              return GestureDetector(
                onTap: () => _toggleDay(day),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 6.0,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE8F5E9) : Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.brandGreenDark
                          : const Color(0xFFE8D375),
                      width: isSelected ? 1.4 : 1.1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.brandGreenDark
                              : Colors.white,
                          borderRadius: BorderRadius.circular(4.0),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.brandGreenDark
                                : const Color(0xFFCBD5E1),
                            width: 1.4,
                          ),
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 13,
                                color: Colors.white,
                              )
                            : null,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          day,
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.brandGreenDark
                                : const Color(0xFF334155),
                            fontSize: 12,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTimeDropdown({
    required String value,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.2,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.authTitleGold,
            size: 20,
          ),
          style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
          ),
          onChanged: onChanged,
          items: _timeSlots
              .map((t) => DropdownMenuItem(value: t, child: Text(t)))
              .toList(),
        ),
      ),
    );
  }

  // ==========================================
  // SECTION 5: ONLINE ORDERING DEVICE TYPE (Image 3)
  // ==========================================
  Widget _buildDeviceTypeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.phone_android_rounded,
                color: AppColors.authTitleGold,
                size: 20,
              ),
              AppSpacing.w8,
              Expanded(
                child: Text(
                  'SELECT THE DEVICE TYPE YOU WILL USE FOR ONLINE ORDERING',
                  style: TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Option 1: METKART RESTAURANT PARTNER APP
          _buildDeviceOption(
            index: 0,
            icon: Icons.phone_android_rounded,
            title: 'METKART RESTAURANT PARTNER APP',
            badge: null,
          ),

          const SizedBox(height: 10),

          // Option 2: METKART RESTAURANT PARTNER DASHBOARD
          _buildDeviceOption(
            index: 1,
            icon: Icons.laptop_mac_rounded,
            title: 'METKART RESTAURANT PARTNER DASHBOARD',
            badge: 'COMING SOON',
          ),

          const SizedBox(height: 10),

          // Option 3: POINT OF SALE SYSTEM (POS)
          _buildDeviceOption(
            index: 2,
            icon: Icons.credit_card_rounded,
            title: 'POINT OF SALE SYSTEM (POS)',
            badge: 'COMING SOON',
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceOption({
    required int index,
    required IconData icon,
    required String title,
    String? badge,
  }) {
    final isSelected = _selectedDeviceIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDeviceIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E9) : Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE8D375),
            width: isSelected ? 1.5 : 1.1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.brandGreenDark.withValues(alpha: 0.12)
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Icon(
                icon,
                size: 18,
                color: isSelected
                    ? AppColors.brandGreenDark
                    : const Color(0xFF64748B),
              ),
            ),
            AppSpacing.w12,
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                runSpacing: 4,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.brandGreenDark
                          : const Color(0xFF1E293B),
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w800 : FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                  if (badge != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6.0,
                        vertical: 2.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: Color(0xFFB45309),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFFCBD5E1),
                  width: 2.0,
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

/// Custom painter for dashed border
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  const _DashedBorderPainter({
    required this.color,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double dashWidth = 5.0;
    const double dashSpace = 4.0;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        final extract = metric.extractPath(
          distance,
          next > metric.length ? metric.length : next,
        );
        canvas.drawPath(extract, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      color != oldDelegate.color || radius != oldDelegate.radius;
}
