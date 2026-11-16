import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

class MechanicInformationScreen extends StatefulWidget {
  const MechanicInformationScreen({super.key});

  @override
  State<MechanicInformationScreen> createState() =>
      _MechanicInformationScreenState();
}

class _MechanicInformationScreenState extends State<MechanicInformationScreen> {
  final ScrollController _scrollController = ScrollController();

  // Controllers with realistic demo data
  String? _selectedCategory = 'Multi-Brand All Vehicles Hub';
  final TextEditingController _mechanicNameController = TextEditingController(
    text: 'Speedy Auto Care & Services',
  );
  final TextEditingController _fullNameController = TextEditingController(
    text: 'Rahul Sharma',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'rahul.speedy@gmail.com',
  );
  final TextEditingController _phoneController = TextEditingController(
    text: '9876543210',
  );
  final TextEditingController _altPhoneController = TextEditingController(
    text: '9812345678',
  );
  final TextEditingController _searchLocationController = TextEditingController(
    text: 'Sector 18, Noida',
  );
  final TextEditingController _shopNoController = TextEditingController(
    text: 'Shop 12, Auto Complex',
  );
  final TextEditingController _floorController = TextEditingController(
    text: 'Ground Floor',
  );
  final TextEditingController _areaController = TextEditingController(
    text: 'Sector 18',
  );
  final TextEditingController _cityController = TextEditingController(
    text: 'Noida',
  );
  final TextEditingController _landmarkController = TextEditingController(
    text: 'Opposite Metro Station',
  );

  bool _whatsAppUpdates = true;
  bool _sameAsOwnerMobile = true;

  final List<String> _categories = [
    'Two-Wheeler / Bike Care Only',
    'Four-Wheeler / Car Care Only',
    'Commercial & Heavy Vehicles',
    'Multi-Brand All Vehicles Hub',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _mechanicNameController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _altPhoneController.dispose();
    _searchLocationController.dispose();
    _shopNoController.dispose();
    _floorController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _landmarkController.dispose();
    super.dispose();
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
        backgroundColor: const Color(0xFFF8F9FA),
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

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Fill in basic details and location for your mechanic setup.',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // 1. Card 1: Service Setup
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.miscellaneous_services_outlined,
                      titleText: 'Service Setup',
                      children: [
                        _buildFieldLabel('Product Category Selection*'),
                        AppSpacing.h6,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedCategory,
                              hint: const Text(
                                'Select Category',
                                style: TextStyle(
                                  color: Color(0xFF94A3B8),
                                  fontSize: 13.5,
                                ),
                              ),
                              isExpanded: true,
                              icon: const Icon(
                                Icons.unfold_more_rounded,
                                color: Color(0xFF64748B),
                                size: 20,
                              ),
                              items: _categories.map((cat) {
                                return DropdownMenuItem<String>(
                                  value: cat,
                                  child: Text(
                                    cat,
                                    style: const TextStyle(
                                      color: Color(0xFF1E293B),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) {
                                setState(() {
                                  _selectedCategory = val;
                                });
                              },
                            ),
                          ),
                        ),

                        AppSpacing.h16,

                        _buildFieldLabel('Mechanic Name*'),
                        const SizedBox(height: 2),
                        const Text(
                          'Matching to PAN / Aadhaar',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 11,
                          ),
                        ),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _mechanicNameController,
                          hint: 'Enter full name',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 2. Card 2: Owner Details
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.person_outline,
                      titleText: 'Owner Details',
                      trailingText: 'According to PAN / Aadhaar',
                      children: [
                        _buildFieldLabel('Full Name*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _fullNameController,
                          hint: 'e.g. Ramesh Kumar',
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Email Address*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _emailController,
                          hint: 'example@email.com',
                          keyboardType: TextInputType.emailAddress,
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Mobile Number*'),
                        AppSpacing.h6,
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 13.0,
                                ),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    right: BorderSide(color: Color(0xFFE2E8F0)),
                                  ),
                                ),
                                child: const Text(
                                  '+91',
                                  style: TextStyle(
                                    color: Color(0xFF1E293B),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: TextField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: const TextStyle(
                                    color: Color(0xFF1E293B),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: '10 digit number',
                                    hintStyle: TextStyle(
                                      color: Color(0xFF94A3B8),
                                      fontSize: 13.5,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                      vertical: 13.0,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: TextButton.icon(
                                  onPressed: () {
                                    Get.snackbar(
                                      'OTP Sent',
                                      'Verification OTP sent to phone',
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.phonelink_ring_outlined,
                                    size: 15,
                                    color: AppColors.brandGreenDark,
                                  ),
                                  label: const Text(
                                    'Send OTP',
                                    style: TextStyle(
                                      color: AppColors.brandGreenDark,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  style: TextButton.styleFrom(
                                    backgroundColor: const Color(0xFFE8F5E9),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0,
                                      vertical: 6.0,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h12,

                        // WhatsApp updates checkbox
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _whatsAppUpdates = !_whatsAppUpdates;
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: _whatsAppUpdates
                                      ? AppColors.brandGreenDark
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(4.0),
                                  border: Border.all(
                                    color: _whatsAppUpdates
                                        ? AppColors.brandGreenDark
                                        : const Color(0xFFCBD5E1),
                                    width: 1.5,
                                  ),
                                ),
                                child: _whatsAppUpdates
                                    ? const Icon(
                                        Icons.check,
                                        size: 13,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              AppSpacing.w10,
                              const Expanded(
                                child: Text(
                                  'Get mechanics updates via WhatsApp*',
                                  style: TextStyle(
                                    color: Color(0xFF475569),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h14,

                        const Divider(color: Color(0xFFF1F5F9), height: 1),

                        AppSpacing.h14,

                        // Mechanic Primary Contact Number
                        const Text(
                          "Mechanic's Primary Contact Number",
                          style: TextStyle(
                            color: AppColors.authTitleGold,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.1,
                          ),
                        ),
                        AppSpacing.h2,
                        const Text(
                          'To connect with platform, they call on this number for booking and support.',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11,
                            height: 1.35,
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
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: _sameAsOwnerMobile
                                        ? AppColors.brandGreenDark
                                        : const Color(0xFFCBD5E1),
                                    width: 1.5,
                                  ),
                                ),
                                child: _sameAsOwnerMobile
                                    ? const Center(
                                        child: Icon(
                                          Icons.circle,
                                          size: 8,
                                          color: AppColors.brandGreenDark,
                                        ),
                                      )
                                    : null,
                              ),
                              AppSpacing.w10,
                              const Text(
                                'Same as owner mobile number',
                                style: TextStyle(
                                  color: Color(0xFF334155),
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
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
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: !_sameAsOwnerMobile
                                        ? AppColors.brandGreenDark
                                        : const Color(0xFFCBD5E1),
                                    width: 1.5,
                                  ),
                                ),
                                child: !_sameAsOwnerMobile
                                    ? const Center(
                                        child: Icon(
                                          Icons.circle,
                                          size: 8,
                                          color: AppColors.brandGreenDark,
                                        ),
                                      )
                                    : null,
                              ),
                              AppSpacing.w10,
                              const Text(
                                'Use a different contact number',
                                style: TextStyle(
                                  color: Color(0xFF334155),
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        if (!_sameAsOwnerMobile) ...[
                          AppSpacing.h10,
                          _buildTextInput(
                            controller: _altPhoneController,
                            hint: 'Enter alternative 10 digit number',
                            keyboardType: TextInputType.phone,
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 3. Card 3: Location / Map Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleIcon: Icons.location_on_outlined,
                      titleText: "ADD YOUR MECHANIC'S LOCATION FOR BOOKING",
                      children: [
                        // Search Location field
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: TextField(
                            controller: _searchLocationController,
                            style: const TextStyle(
                              color: Color(0xFF1E293B),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Search location...',
                              hintStyle: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 13,
                              ),
                              prefixIcon: Icon(
                                Icons.search,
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
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Get.snackbar(
                                'Location Detected',
                                'Coordinates pinned to your current workshop location.',
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            },
                            icon: const Icon(
                              Icons.my_location_rounded,
                              size: 16,
                              color: AppColors.brandGreenDark,
                            ),
                            label: const Text(
                              'Use Current Location',
                              style: TextStyle(
                                color: AppColors.brandGreenDark,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE8F5E9),
                              foregroundColor: AppColors.brandGreenDark,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                vertical: 11.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                side: const BorderSide(
                                  color: Color(0xFFC8E6C9),
                                ),
                              ),
                            ),
                          ),
                        ),

                        AppSpacing.h12,

                        // Styled Map Preview Widget
                        Container(
                          height: 155,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E8F0),
                            borderRadius: BorderRadius.circular(14.0),
                            border: Border.all(color: const Color(0xFFCBD5E1)),
                          ),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(14.0),
                                  child: CustomPaint(
                                    painter: _MapPreviewPainter(),
                                  ),
                                ),
                              ),
                              // Center Map Pin Marker
                              Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                        vertical: 3.0,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.brandGreenDark,
                                        borderRadius: BorderRadius.circular(
                                          8.0,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x2A000000),
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: const Text(
                                        'Workshop Pin',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.location_on,
                                      color: Color(0xFFDC2626),
                                      size: 32,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Shop No. / Building No. (Optional)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _shopNoController,
                          hint: 'e.g. Workshop #12, Ground Floor',
                        ),

                        AppSpacing.h12,

                        _buildFieldLabel('Floor / Tower (Optional)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _floorController,
                          hint: 'e.g. Auto Complex Block B',
                        ),

                        AppSpacing.h12,

                        _buildFieldLabel('Area / Sector / Locality*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _areaController,
                          hint: 'Start typing area...',
                        ),

                        AppSpacing.h12,

                        _buildFieldLabel('City*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _cityController,
                          hint: 'Enter City',
                        ),

                        AppSpacing.h12,

                        _buildFieldLabel('Add Any Nearby Landmark (Optional)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _landmarkController,
                          hint: 'e.g. Near Shell Petrol Pump',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h24,

                  // 4. Primary Action Button: PROCEED TO NEXT STEP →
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.mechanicServiceMenu);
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 3 of 5)
            const RegistrationHeaderBar(
              title: 'Mechanic Information',
              currentStep: 3,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContainer({
    required IconData titleIcon,
    required String titleText,
    String? trailingText,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.0),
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
          Row(
            children: [
              Icon(titleIcon, size: 19, color: AppColors.authTitleGold),
              AppSpacing.w8,
              Expanded(
                child: Text(
                  titleText,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              if (trailingText != null) ...[
                Text(
                  trailingText,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                  ),
                ),
              ],
            ],
          ),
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
        color: Color(0xFF334155),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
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
        borderRadius: BorderRadius.circular(12.0),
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
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 13.0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

/// Lightweight CustomPainter that renders street map grid lines
class _MapPreviewPainter extends CustomPainter {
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
