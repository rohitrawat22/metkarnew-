import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../routes/app_routes.dart';

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

// =============================================================================
// MODEL (every field is nullable so nothing can crash)
// =============================================================================

/// All values collected on the "Delivery Menu" screen (Step 3).
class ShopkeeperDeliveryMenuModel {
  // Uploads (local file paths until you connect an upload API)
  final List<String>? menuImagePaths;
  final String? menuSpreadsheetPath;
  final String? profileImagePath;
  final String? storefrontImagePath;

  // Delivery timing
  final String? openTime; // e.g. "09:00 AM"
  final String? closeTime; // e.g. "10:00 PM"
  final List<String>? openDays; // e.g. ["Monday", "Tuesday"]

  // Device used for online ordering: "app" | "dashboard" | "pos"
  final String? deviceType;

  const ShopkeeperDeliveryMenuModel({
    this.menuImagePaths,
    this.menuSpreadsheetPath,
    this.profileImagePath,
    this.storefrontImagePath,
    this.openTime,
    this.closeTime,
    this.openDays,
    this.deviceType,
  });

  /// NOTE: key names are assumed. Rename them to match your backend.
  Map<String, dynamic> toJson() => {
    'menuImagePaths': menuImagePaths,
    'menuSpreadsheetPath': menuSpreadsheetPath,
    'profileImagePath': profileImagePath,
    'storefrontImagePath': storefrontImagePath,
    'openTime': openTime,
    'closeTime': closeTime,
    'openDays': openDays,
    'deviceType': deviceType,
  };

  int get menuImageCount => (menuImagePaths ?? const []).length;
}

// =============================================================================
// CONTROLLER
// =============================================================================

enum UploadTarget { menu, profile, storefront }

class ShopkeeperDeliveryMenuController extends GetxController {
  static const int maxFileBytes = 5 * 1024 * 1024; // 5 MB

  static const List<String> weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// Hourly options from 06:00 AM to 11:00 PM.
  static final List<String> timeOptions = _buildTimes();

  static List<String> _buildTimes() {
    final list = <String>[];
    for (var h = 6; h <= 23; h++) {
      final hour12 = h % 12 == 0 ? 12 : h % 12;
      final period = h < 12 ? 'AM' : 'PM';
      list.add('${hour12.toString().padLeft(2, '0')}:00 $period');
    }
    return list;
  }

  final ImagePicker _picker = ImagePicker();

  // ---- Uploads ----
  final RxList<String> menuImagePaths = <String>[].obs;
  final RxnString spreadsheetPath = RxnString();
  final RxnString spreadsheetName = RxnString();
  final RxnString profileImagePath = RxnString();
  final RxnString storefrontImagePath = RxnString();

  // ---- Timing ----
  final RxString openTime = '09:00 AM'.obs;
  final RxString closeTime = '10:00 PM'.obs;

  /// Monday = 0 ... Sunday = 6 (all days selected by default)
  final RxSet<int> selectedDays = <int>{0, 1, 2, 3, 4, 5, 6}.obs;

  // ---- Device: "app" | "dashboard" | "pos" ----
  final RxString deviceType = 'app'.obs;

  // ---------------------------------------------------------------------------
  // Uploads
  // ---------------------------------------------------------------------------
  void _notify(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  /// Returns true when the file is within the 5 MB limit.
  Future<bool> _accept(String path) async {
    try {
      final size = await File(path).length();
      if (size > maxFileBytes) {
        _notify('File too large', 'Please choose a file smaller than 5 MB.');
        return false;
      }
      return true;
    } catch (_) {
      _notify('Error', 'Could not read the selected file.');
      return false;
    }
  }

  Future<void> pickImage(UploadTarget target, ImageSource source) async {
    try {
      // Menu + gallery: allow selecting several images at once
      if (target == UploadTarget.menu && source == ImageSource.gallery) {
        final files = await _picker.pickMultiImage(imageQuality: 85);
        if (files.isEmpty) return;
        final accepted = <String>[];
        for (final f in files) {
          if (await _accept(f.path)) accepted.add(f.path);
        }
        if (accepted.isNotEmpty) menuImagePaths.assignAll(accepted);
        return;
      }

      final picked = await _picker.pickImage(source: source, imageQuality: 85);
      if (picked == null) return;
      if (!await _accept(picked.path)) return;

      switch (target) {
        case UploadTarget.menu:
          menuImagePaths.add(picked.path); // camera adds one more photo
          break;
        case UploadTarget.profile:
          profileImagePath.value = picked.path;
          break;
        case UploadTarget.storefront:
          storefrontImagePath.value = picked.path;
          break;
      }
    } catch (e) {
      _notify('Error', 'Could not pick the image. Please try again.');
    }
  }

  void clearMenuImages() => menuImagePaths.clear();

  Future<void> pickSpreadsheet() async {
    try {
      // file_picker ^12: static API, returns a single PlatformFile? (or null)
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['csv', 'xlsx', 'xls'],
      );
      if (file == null) return;

      final path = file.path;
      if (path == null) return;
      if (!await _accept(path)) return;

      spreadsheetPath.value = path;
      spreadsheetName.value = file.name;
    } catch (e) {
      _notify('Error', 'Could not pick the file. Please try again.');
    }
  }

  void removeSpreadsheet() {
    spreadsheetPath.value = null;
    spreadsheetName.value = null;
  }

  // ---------------------------------------------------------------------------
  // Timing / days / device
  // ---------------------------------------------------------------------------
  void setOpenTime(String? v) {
    if (v != null) openTime.value = v;
  }

  void setCloseTime(String? v) {
    if (v != null) closeTime.value = v;
  }

  void toggleDay(int index) {
    if (selectedDays.contains(index)) {
      selectedDays.remove(index);
    } else {
      selectedDays.add(index);
    }
  }

  bool get allDaysSelected => selectedDays.length == 7;

  void toggleAllDays() {
    if (allDaysSelected) {
      selectedDays.clear();
    } else {
      selectedDays.addAll([0, 1, 2, 3, 4, 5, 6]);
    }
  }

  /// Only the Partner App is available right now.
  void selectDevice(String type, {required bool isComingSoon}) {
    if (isComingSoon) {
      _notify('Coming soon', 'This option will be available soon.');
      return;
    }
    deviceType.value = type;
  }

  // ---------------------------------------------------------------------------
  // Submit
  // ---------------------------------------------------------------------------
  bool validate() {
    if (selectedDays.isEmpty) {
      _notify('Open days', 'Please select at least one open day.');
      return false;
    }
    final openIdx = timeOptions.indexOf(openTime.value);
    final closeIdx = timeOptions.indexOf(closeTime.value);
    if (openIdx != -1 && closeIdx != -1 && closeIdx <= openIdx) {
      _notify('Timing', 'Close time must be after the open time.');
      return false;
    }
    return true;
  }

  ShopkeeperDeliveryMenuModel buildModel() {
    final days = selectedDays.toList()..sort();
    return ShopkeeperDeliveryMenuModel(
      menuImagePaths: menuImagePaths.isEmpty ? null : menuImagePaths.toList(),
      menuSpreadsheetPath: spreadsheetPath.value,
      profileImagePath: profileImagePath.value,
      storefrontImagePath: storefrontImagePath.value,
      openTime: openTime.value,
      closeTime: closeTime.value,
      openDays: days.map((i) => weekDays[i]).toList(),
      deviceType: deviceType.value,
    );
  }

  /// Validate, then continue with everything collected so far.
  void proceed() {
    if (!validate()) return;

    final previous = Get.arguments is Map
        ? Map<String, dynamic>.from(Get.arguments as Map)
        : <String, dynamic>{};

    Get.toNamed(
      AppRoutes.shopkeeperDocuments,
      arguments: {
        ...previous, // shopTypeId, profile, ...
        'deliveryMenu': buildModel(),
      },
    );
  }
}

/// Step 3 of 5: delivery menu, storefront photos, delivery timings and the
/// device used for online ordering.
class ShopkeeperDeliveryMenuScreen extends StatefulWidget {
  const ShopkeeperDeliveryMenuScreen({super.key});

  @override
  State<ShopkeeperDeliveryMenuScreen> createState() =>
      _ShopkeeperDeliveryMenuScreenState();
}

class _ShopkeeperDeliveryMenuScreenState
    extends State<ShopkeeperDeliveryMenuScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ShopkeeperDeliveryMenuController _c;

  @override
  void initState() {
    super.initState();
    _c = Get.put(ShopkeeperDeliveryMenuController());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (Get.isRegistered<ShopkeeperDeliveryMenuController>()) {
      Get.delete<ShopkeeperDeliveryMenuController>();
    }
    super.dispose();
  }

  /// Bottom sheet: camera or gallery, then hands the image to the controller.
  Future<void> _upload(UploadTarget target) async {
    final source = await Get.bottomSheet<ImageSource>(
      Container(
        padding: const EdgeInsets.all(22.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Choose Photo',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.brandGreenDark,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            AppSpacing.h8,
            ListTile(
              leading: const Icon(
                Icons.camera_alt_outlined,
                color: AppColors.brandGreenDark,
              ),
              title: const Text('Capture with Camera'),
              onTap: () => Get.back(result: ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: AppColors.brandGreenDark,
              ),
              title: const Text('Select from Gallery'),
              subtitle: const Text('JPEG, PNG, JPG up to 5 MB'),
              onTap: () => Get.back(result: ImageSource.gallery),
            ),
            AppSpacing.h12,
          ],
        ),
      ),
    );

    if (source != null) {
      await _c.pickImage(target, source);
    }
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

                  InkWell(
                    onTap: () {
                      print("fhalflashfkl");
                      final args = Get.arguments as Map<String, dynamic>? ?? {};
                      print("fhalflashfkl${args}");
                      print("fhalflashfkl");
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: _buildMenuCard(),
                    ),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildProfileStorefrontCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildTimingCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDeviceCard(),
                  ),

                  AppSpacing.h24,

                  // PROCEED BUTTON
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _c.proceed,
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

            // 2. HEADER APP BAR
            const ShopkeeperHeaderBar(currentStep: 3, totalSteps: 5),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 1: ADD DELIVERY MENU
  // ---------------------------------------------------------------------------
  Widget _buildMenuCard() {
    return _buildCardContainer(
      titleIcon: Icons.image_outlined,
      titleText: 'ADD DELIVERY MENU',
      children: [
        _buildSectionLabel(
          title: 'CLICK TO UPLOAD MENU IMAGES:',
          subtitle: 'JPEG, PNG, JPG with size less than 5 MB',
        ),
        AppSpacing.h10,
        Obx(() {
          final paths = _c.menuImagePaths;
          return _buildDashedUploadBox(
            leading: _squarePreview(
              path: paths.isEmpty ? null : paths.first,
              fallbackIcon: Icons.restaurant_menu_rounded,
              badgeCount: paths.length > 1 ? paths.length : null,
            ),
            buttonText: paths.isEmpty ? 'Upload Images' : 'Change Images',
            onButtonTap: () => _upload(UploadTarget.menu),
          );
        }),
        AppSpacing.h12,
        _buildGuidelineBox(
          prefix: 'Basic guidelines to upload: ',
          text: 'Ensure photo is clear and well-lit with all item names and prices clearly readable.',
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
                  Obx(() {
                    final name = _c.spreadsheetName.value;
                    if (name == null) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            size: 14,
                            color: Color(0xFF047857),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF047857),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: _c.removeSpreadsheet,
                            child: const Padding(
                              padding: EdgeInsets.only(left: 6.0),
                              child: Icon(
                                Icons.close_rounded,
                                size: 15,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            AppSpacing.w10,
            OutlinedButton.icon(
              onPressed: _c.pickSpreadsheet,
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
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 2: SHOPKEEPER PROFILE & STOREFRONT IMAGE
  // ---------------------------------------------------------------------------
  Widget _buildProfileStorefrontCard() {
    return _buildCardContainer(
      titleIcon: Icons.image_outlined,
      titleText: 'ADD SHOPKEEPER PROFILE & STOREFRONT IMAGE',
      children: [
        // Profile image
        _buildSectionLabel(
          title: 'UPLOAD SHOPKEEPER PROFILE IMAGE',
          subtitle: 'JPEG, PNG, JPG with size up-to 5 MB',
        ),
        AppSpacing.h10,
        Obx(() {
          final path = _c.profileImagePath.value;
          return _buildDashedUploadBox(
            leading: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFE0F2FE),
                border: Border.all(color: const Color(0xFFE8DCBE), width: 1.4),
              ),
              child: ClipOval(
                child: path == null
                    ? Container(
                        color: const Color(0xFFF1F5F9),
                        child: const Center(
                          child: Icon(
                            Icons.person_rounded,
                            size: 38,
                            color: AppColors.brandGreenDark,
                          ),
                        ),
                      )
                    : Image.file(
                        File(path),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.person_rounded,
                          size: 38,
                          color: AppColors.brandGreenDark,
                        ),
                      ),
              ),
            ),
            buttonText: path == null ? 'Upload Photo' : 'Change Photo',
            onButtonTap: () => _upload(UploadTarget.profile),
          );
        }),
        AppSpacing.h12,
        _buildGuidelineBox(
          prefix: 'Example - ',
          text: 'Upload shopkeeper profile image: Clear face view for delivery boy and customer identification.',
        ),

        AppSpacing.h16,

        // Storefront & inventory photo
        _buildSectionLabel(
          title: 'STOREFRONT & INVENTORY PHOTO',
          subtitle: 'JPEG, PNG, JPG with size up-to 5 MB',
        ),
        AppSpacing.h10,
        Obx(() {
          final path = _c.storefrontImagePath.value;
          return _buildDashedUploadBox(
            leading: _squarePreview(
              path: path,
              fallbackIcon: Icons.storefront_rounded,
              width: 65,
              height: 52,
            ),
            buttonText: path == null ? 'Upload Photo' : 'Change Photo',
            onButtonTap: () => _upload(UploadTarget.storefront),
          );
        }),
        AppSpacing.h12,
        _buildGuidelineBox(
          prefix: 'Basic guidelines: ',
          text: 'Upload clear photos showing the outside entrance/board of the shop and inside inventory/shelves to help customers and delivery partners locate your store.',
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 3: DELIVERY TIMING
  // ---------------------------------------------------------------------------
  Widget _buildTimingCard() {
    return _buildCardContainer(
      titleIcon: Icons.access_time_rounded,
      titleText: 'SHOPKEEPER DELIVERY TIMING',
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _smallTitle('OPEN TIME'),
                  AppSpacing.h6,
                  Obx(
                    () => _buildTimeDropdown(
                      value: _c.openTime.value,
                      onChanged: _c.setOpenTime,
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.w14,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _smallTitle('CLOSE TIME'),
                  AppSpacing.h6,
                  Obx(
                    () => _buildTimeDropdown(
                      value: _c.closeTime.value,
                      onChanged: _c.setCloseTime,
                    ),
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
            Obx(
              () => GestureDetector(
                onTap: _c.toggleAllDays,
                child: Text(
                  _c.allDaysSelected ? 'Deselect All' : 'Select All',
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),

        AppSpacing.h10,

        // 7 Days Grid (2 columns)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  _buildDayCheckbox(0),
                  AppSpacing.h8,
                  _buildDayCheckbox(2),
                  AppSpacing.h8,
                  _buildDayCheckbox(4),
                  AppSpacing.h8,
                  _buildDayCheckbox(6),
                ],
              ),
            ),
            AppSpacing.w12,
            Expanded(
              child: Column(
                children: [
                  _buildDayCheckbox(1),
                  AppSpacing.h8,
                  _buildDayCheckbox(3),
                  AppSpacing.h8,
                  _buildDayCheckbox(5),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _smallTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF005B64),
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 4: DEVICE TYPE
  // ---------------------------------------------------------------------------
  Widget _buildDeviceCard() {
    return _buildCardContainer(
      titleIcon: Icons.phone_android_rounded,
      titleText: 'SELECT THE DEVICE TYPE YOU WILL USE FOR ONLINE ORDERING',
      children: [
        _buildDeviceOption(
          type: 'app',
          icon: Icons.smartphone_rounded,
          title: 'METKART SHOPKEEPER PARTNER APP',
          isComingSoon: false,
        ),
        AppSpacing.h10,
        _buildDeviceOption(
          type: 'dashboard',
          icon: Icons.desktop_windows_outlined,
          title: 'METKART SHOPKEEPER PARTNER DASHBOARD',
          isComingSoon: true,
        ),
        AppSpacing.h10,
        _buildDeviceOption(
          type: 'pos',
          icon: Icons.credit_card_rounded,
          title: 'POINT OF SALE SYSTEM (POS)',
          isComingSoon: true,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // WIDGET BUILDERS
  // ---------------------------------------------------------------------------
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
        border: Border.all(color: const Color(0xFFE8DCBE), width: 1.0),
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

  Widget _buildSectionLabel({required String title, required String subtitle}) {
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

  /// Rounded square preview of a picked image (or an icon placeholder).
  Widget _squarePreview({
    required String? path,
    required IconData fallbackIcon,
    double width = 60,
    double height = 60,
    int? badgeCount,
  }) {
    final placeholder = Center(
      child: Icon(fallbackIcon, color: AppColors.authTitleGold, size: 28),
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7ED),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE8DCBE), width: 1.2),
            ),
            child: path == null
                ? placeholder
                : Image.file(
                    File(path),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => placeholder,
                  ),
          ),
        ),
        if (badgeCount != null)
          Positioned(
            top: -6,
            right: -6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.brandGreenDark,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '+$badgeCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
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

  Widget _buildGuidelineBox({required String prefix, required String text}) {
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
    final options = ShopkeeperDeliveryMenuController.timeOptions;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: options.contains(value) ? value : null,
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
          items: options
              .map((t) => DropdownMenuItem<String>(value: t, child: Text(t)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildDayCheckbox(int index) {
    final label = ShopkeeperDeliveryMenuController.weekDays[index];

    return Obx(() {
      final isChecked = _c.selectedDays.contains(index);
      return GestureDetector(
        onTap: () => _c.toggleDay(index),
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
                    ? const Icon(Icons.check, size: 13, color: Colors.white)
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
    });
  }

  Widget _buildDeviceOption({
    required String type,
    required IconData icon,
    required String title,
    required bool isComingSoon,
  }) {
    return Obx(() {
      final isSelected = _c.deviceType.value == type;

      return GestureDetector(
        onTap: () => _c.selectDevice(type, isComingSoon: isComingSoon),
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
    });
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
