// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';
import '../controllers/restaurant_controller.dart';

class RestaurantInformationScreen extends StatefulWidget {
  const RestaurantInformationScreen({super.key});

  @override
  State<RestaurantInformationScreen> createState() =>
      _RestaurantInformationScreenState();
}

class _RestaurantInformationScreenState
    extends State<RestaurantInformationScreen> {
  final ScrollController _scrollController = ScrollController();

  // Controllers with realistic demo data
  final TextEditingController _restaurantNameController = TextEditingController(
    text: 'The Royal Spice Restaurant',
  );
  final TextEditingController _fullNameController = TextEditingController(
    text: 'Vikram Singh',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'vikram.singh@royalspice.in',
  );
  final TextEditingController _mobileController = TextEditingController(
    text: '9876543210',
  );
  final TextEditingController _altContactController = TextEditingController(
    text: '9812345678',
  );
  final TextEditingController _searchLocationController = TextEditingController(
    text: 'Sector 62, Noida',
  );
  final TextEditingController _shopNoController = TextEditingController(
    text: 'Plot 4A, Commercial Hub',
  );
  final TextEditingController _floorController = TextEditingController(
    text: '1st Floor',
  );
  final TextEditingController _areaController = TextEditingController(
    text: 'Sector 62',
  );
  final TextEditingController _cityController = TextEditingController(
    text: 'Noida',
  );
  final TextEditingController _landmarkController = TextEditingController(
    text: 'Near Stellar IT Park',
  );

  // States
  bool _whatsAppUpdates = true;
  bool _sameAsOwnerMobile = true;
  bool _isOtpVerified = true;

  @override
  void dispose() {
    _scrollController.dispose();
    _restaurantNameController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _altContactController.dispose();
    _searchLocationController.dispose();
    _shopNoController.dispose();
    _floorController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _landmarkController.dispose();
    super.dispose();
  }

  void _verifyWhatsAppOtp() {
    final phone = _mobileController.text.trim();
    if (phone.isEmpty || phone.length < 10) {
      Get.snackbar(
        'Phone Number Required',
        'Please enter a valid 10-digit mobile number before verifying.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    setState(() {
      _isOtpVerified = true;
    });

    Get.snackbar(
      'OTP Sent via WhatsApp',
      'Verification code sent successfully to +91 $phone.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
    );
  }

  void _proceedToNextStep() {
    final name = _restaurantNameController.text.trim();
    final owner = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _mobileController.text.trim();
    final area = _areaController.text.trim();
    final city = _cityController.text.trim();

    if (name.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter the restaurant name as per FSSAI License.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (owner.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter the owner full name.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar(
        'Required Field',
        'Please enter a valid email address.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (phone.isEmpty || phone.length < 10) {
      Get.snackbar(
        'Required Field',
        'Please enter a valid 10-digit mobile number.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (area.isEmpty || city.isEmpty) {
      Get.snackbar(
        'Location Incomplete',
        'Please enter area and city for your restaurant pick-up location.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    final c = RestaurantController.ensure();
    c.restaurantNameController.text = _restaurantNameController.text.trim();
    c.fullNameController.text = _fullNameController.text.trim();
    c.emailController.text = _emailController.text.trim();
    c.mobileController.text = _mobileController.text.trim();
    c.altContactController.text = _altContactController.text.trim();
    c.shopNoController.text = _shopNoController.text.trim();
    c.floorController.text = _floorController.text.trim();
    c.areaController.text = _areaController.text.trim();
    c.cityController.text = _cityController.text.trim();
    c.landmarkController.text = _landmarkController.text.trim();
    c.whatsAppUpdates.value = _whatsAppUpdates;
    c.sameAsOwnerMobile.value = _sameAsOwnerMobile;

    Get.toNamed(AppRoutes.restaurantServiceMenu);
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
            // 1. SCROLLABLE CONTENT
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

                  AppSpacing.h14,

                  // 3. CARD 1: RESTAURANT INFORMATION
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText: 'RESTAURANT INFORMATION',
                      children: [
                        _buildFieldLabel('Restaurant Name*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _restaurantNameController,
                          hint: 'Enter restaurant name',
                        ),
                        AppSpacing.h4,
                        const Text(
                          'According to FSSAI License',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 4. CARD 2: OWNER DETAILS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText: 'OWNER DETAILS',
                      subtitleText: 'According to FSSAI License',
                      children: [
                        _buildFieldLabel('Full Name*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _fullNameController,
                          hint: 'Enter full name',
                        ),
                        AppSpacing.h12,

                        _buildFieldLabel('Email Address*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _emailController,
                          hint: 'Enter email address',
                          keyboardType: TextInputType.emailAddress,
                        ),
                        AppSpacing.h12,

                        _buildFieldLabel('Mobile Number*'),
                        AppSpacing.h6,
                        // Mobile number input with "Verify with WhatsApp OTP"
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _mobileController,
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(10),
                                  ],
                                  style: const TextStyle(
                                    color: Color(0xFF1E293B),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'Enter mobile number',
                                    hintStyle: TextStyle(
                                      color: Color(0xFF94A3B8),
                                      fontSize: 13.0,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 14.0,
                                      vertical: 13.0,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: _verifyWhatsAppOtp,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                    vertical: 8.0,
                                  ),
                                  child: Text(
                                    _isOtpVerified
                                        ? '✓ Verified'
                                        : 'Verify with WhatsApp OTP',
                                    style: TextStyle(
                                      color: _isOtpVerified
                                          ? AppColors.brandGreenDark
                                          : const Color(0xFF1E7E34),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h12,

                        // Checkbox: Get restaurant updates via WhatsApp*
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _whatsAppUpdates = !_whatsAppUpdates;
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: _whatsAppUpdates
                                      ? AppColors.brandGreenDark
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(4.0),
                                  border: Border.all(
                                    color: _whatsAppUpdates
                                        ? AppColors.brandGreenDark
                                        : const Color(0xFFCBD5E1),
                                    width: 1.5,
                                  ),
                                ),
                                child: _whatsAppUpdates
                                    ? const Center(
                                        child: Icon(
                                          Icons.check,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Get restaurant updates via WhatsApp*',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h16,

                        // Restaurant's Primary Contact Number Header
                        const Text(
                          "Restaurant's Primary Contact Number",
                          style: TextStyle(
                            color: AppColors.authTitleGold,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'This number will be visible to customers.',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11.5,
                          ),
                        ),

                        AppSpacing.h10,

                        // Radio 1: Same as owner mobile number
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _sameAsOwnerMobile = true;
                            });
                          },
                          child: Row(
                            children: [
                              _buildRadioIndicator(_sameAsOwnerMobile),
                              const SizedBox(width: 8),
                              const Text(
                                'Same as owner mobile number',
                                style: TextStyle(
                                  color: AppColors.authTitleGold,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h8,

                        // Radio 2: Use a different contact number
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _sameAsOwnerMobile = false;
                            });
                          },
                          child: Row(
                            children: [
                              _buildRadioIndicator(!_sameAsOwnerMobile),
                              const SizedBox(width: 8),
                              const Text(
                                'Use a different contact number',
                                style: TextStyle(
                                  color: AppColors.authTitleGold,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        if (!_sameAsOwnerMobile) ...[
                          AppSpacing.h12,
                          _buildTextInput(
                            controller: _altContactController,
                            hint: 'Enter restaurant contact number',
                            keyboardType: TextInputType.phone,
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 5. CARD 3: ADD LOCATION FOR ORDER PICK-UP
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText:
                          "ADD YOUR RESTAURANT'S LOCATION FOR ORDER PICK-UP",
                      children: [
                        // Search location on Google Maps
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: TextField(
                            controller: _searchLocationController,
                            style: const TextStyle(
                              color: Color(0xFF1E293B),
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Search location on Google Maps',
                              hintStyle: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 13.0,
                              ),
                              prefixIcon: Icon(
                                Icons.search_rounded,
                                color: Color(0xFF64748B),
                                size: 20,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 14.0,
                                vertical: 12.0,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),

                        AppSpacing.h10,

                        // Use Current Location Button
                        SizedBox(
                          width: double.infinity,
                          height: 44,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Get.snackbar(
                                'Location Detected',
                                'Restaurant pick-up coordinates set to current location.',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.white,
                                colorText: Colors.black87,
                                margin: const EdgeInsets.all(16),
                              );
                            },
                            icon: const Icon(
                              Icons.my_location_rounded,
                              size: 18,
                              color: AppColors.brandGreenDark,
                            ),
                            label: const Text(
                              'Use Current Location',
                              style: TextStyle(
                                color: AppColors.brandGreenDark,
                                fontSize: 13.0,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: const BorderSide(
                                color: AppColors.brandGreenDark,
                                width: 1.2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                        ),

                        AppSpacing.h12,

                        // Styled Map Preview Card
                        Container(
                          height: 155,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E8F0),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFCBD5E1)),
                          ),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12.0),
                                  child: CustomPaint(
                                    painter: _RestaurantMapPainter(),
                                  ),
                                ),
                              ),
                              // Center Map Pin Marker with food icon
                              Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: AppColors.brandGreenDark,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2.5,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x35000000),
                                            blurRadius: 10,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.restaurant_rounded,
                                          color: Colors.white,
                                          size: 22,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x18000000),
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: const Text(
                                        'Order Pick-up Point',
                                        style: TextStyle(
                                          color: AppColors.brandGreenDark,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h16,

                        _buildFieldLabel('Shop No. / Building No. (Optional)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _shopNoController,
                          hint: '',
                        ),
                        AppSpacing.h12,

                        _buildFieldLabel('Floor / Tower (Optional)'),
                        AppSpacing.h6,
                        _buildTextInput(controller: _floorController, hint: ''),
                        AppSpacing.h12,

                        _buildFieldLabel('Area / Sector / Locality*'),
                        AppSpacing.h6,
                        _buildTextInput(controller: _areaController, hint: ''),
                        AppSpacing.h12,

                        _buildFieldLabel('City*'),
                        AppSpacing.h6,
                        _buildTextInput(controller: _cityController, hint: ''),
                        AppSpacing.h12,

                        _buildFieldLabel('Add Any Nearby Landmark (Optional)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _landmarkController,
                          hint: '',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 6. PROCEED TO NEXT STEP BUTTON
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
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'SUBMIT REGISTRATION',
                              style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_rounded, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 2 of 5)
            const RegistrationHeaderBar(
              title: 'Restaurant Information',
              currentStep: 2,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContainer({
    required String titleText,
    String? subtitleText,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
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
          Text(
            titleText,
            style: const TextStyle(
              color: Color(0xFF475569),
              fontSize: 12.0,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          if (subtitleText != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitleText,
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 11.5),
            ),
          ],
          AppSpacing.h14,
          ...children,
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.authTitleGold,
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13.0),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 13.0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildRadioIndicator(bool isSelected) {
    return Container(
      width: 18,
      height: 18,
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
    );
  }
}

/// Lightweight CustomPainter that renders street map grid lines
class _RestaurantMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFE8EEF5);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 9.0
      ..style = PaintingStyle.stroke;

    final roadBorderPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 11.0
      ..style = PaintingStyle.stroke;

    final paths = [
      Path()
        ..moveTo(0, size.height * 0.35)
        ..cubicTo(
          size.width * 0.3,
          size.height * 0.45,
          size.width * 0.6,
          size.height * 0.2,
          size.width,
          size.height * 0.3,
        ),
      Path()
        ..moveTo(size.width * 0.25, 0)
        ..lineTo(size.width * 0.35, size.height),
      Path()
        ..moveTo(size.width * 0.7, 0)
        ..cubicTo(
          size.width * 0.65,
          size.height * 0.5,
          size.width * 0.8,
          size.height * 0.7,
          size.width * 0.75,
          size.height,
        ),
      Path()
        ..moveTo(0, size.height * 0.8)
        ..lineTo(size.width, size.height * 0.65),
    ];

    for (final path in paths) {
      canvas.drawPath(path, roadBorderPaint);
      canvas.drawPath(path, roadPaint);
    }

    final blockPaint = Paint()
      ..color = const Color(0xFFD6E2EE)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(12, 12, size.width * 0.18, size.height * 0.25),
        const Radius.circular(6),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.4,
          15,
          size.width * 0.22,
          size.height * 0.18,
        ),
        const Radius.circular(6),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.08,
          size.height * 0.5,
          size.width * 0.15,
          size.height * 0.22,
        ),
        const Radius.circular(6),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.42,
          size.height * 0.45,
          size.width * 0.2,
          size.height * 0.26,
        ),
        const Radius.circular(6),
      ),
      blockPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
