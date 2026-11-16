import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

class ShopkeeperProfileLocationScreen extends StatefulWidget {
  const ShopkeeperProfileLocationScreen({super.key});

  @override
  State<ShopkeeperProfileLocationScreen> createState() =>
      _ShopkeeperProfileLocationScreenState();
}

class _ShopkeeperProfileLocationScreenState
    extends State<ShopkeeperProfileLocationScreen> {
  // Shop Details
  String? _selectedCategory;
  final TextEditingController _shopNameController =
      TextEditingController(text: 'Patel Kirana Store');

  // Owner Details
  final TextEditingController _ownerNameController =
      TextEditingController(text: 'Ramesh Patel');
  final TextEditingController _emailController =
      TextEditingController(text: 'ramesh.patel@gmail.com');
  final TextEditingController _mobileController =
      TextEditingController(text: '9876543210');

  bool _canOperateApp = true;
  bool _sameAsOwnerMobile = true;

  // Address Details
  final TextEditingController _shopNoController =
      TextEditingController(text: 'Shop 12, Ground Floor');
  final TextEditingController _floorController =
      TextEditingController(text: 'Connaught Plaza');
  final TextEditingController _areaController =
      TextEditingController(text: 'Sector 18, Commercial Belt');
  final TextEditingController _cityController =
      TextEditingController(text: 'Noida');
  final TextEditingController _landmarkController =
      TextEditingController(text: 'Near Metro Station Gate 2');

  final ScrollController _scrollController = ScrollController();

  final List<String> _categories = [
    'Grocery & Daily Staples',
    'Supermarket & General Store',
    'Wholesale & Bulk Supply',
    'Fruits & Vegetables',
    'Dairy, Bakery & FMCG',
    'Packaged Food & Beverages',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _shopNameController.dispose();
    _ownerNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _shopNoController.dispose();
    _floorController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _landmarkController.dispose();
    super.dispose();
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

            // 2. FOREGROUND LAYER: Scrollable Content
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

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Fill in basic details and location for your vendor account setup.',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),

              AppSpacing.h16,

              // 3. Card 1: Shop Details
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _buildCardContainer(
                  titleIcon: Icons.storefront_outlined,
                  titleText: 'Shop Details',
                  children: [
                    _buildFieldLabel('Product Category / Selection *'),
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
                            'Select a category',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 13.5,
                            ),
                          ),
                          isExpanded: true,
                          icon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF64748B),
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
                    AppSpacing.h14,
                    _buildFieldLabel('Business / Shop Name (as per trade / PAN) *'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _shopNameController,
                      hint: 'Enter shop name',
                    ),
                  ],
                ),
              ),

              AppSpacing.h16,

              // 4. Card 2: Owner Details
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _buildCardContainer(
                  titleIcon: Icons.person_outline_rounded,
                  titleText: 'Owner Details',
                  trailingText: '(As per PAN or ID)',
                  children: [
                    _buildFieldLabel('Full Name *'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _ownerNameController,
                      hint: "Enter owner's full name",
                    ),
                    AppSpacing.h14,
                    _buildFieldLabel('Email Address *'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _emailController,
                      hint: 'username@example.com',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    AppSpacing.h14,
                    _buildFieldLabel('Mobile Number *'),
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
                                horizontal: 12.0, vertical: 14.0),
                            decoration: const BoxDecoration(
                              border: Border(
                                right: BorderSide(color: Color(0xFFE2E8F0)),
                              ),
                            ),
                            child: const Text(
                              '+91',
                              style: TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _mobileController,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: const InputDecoration(
                                hintText: '10-digit mobile number',
                                hintStyle: TextStyle(
                                  color: Color(0xFF94A3B8),
                                  fontSize: 13.5,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 14.0, vertical: 14.0),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.h10,
                    // WhatsApp OTP row
                    Row(
                      children: [
                        const Icon(
                          Icons.chat_bubble_outline_rounded,
                          size: 15,
                          color: Color(0xFF165330),
                        ),
                        AppSpacing.w6,
                        const Text(
                          'Verify with WhatsApp OTP',
                          style: TextStyle(
                            color: Color(0xFF165330),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.h14,
                    // Checkbox: Can shopkeeper operate app
                    InkWell(
                      onTap: () {
                        setState(() {
                          _canOperateApp = !_canOperateApp;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: _canOperateApp
                                  ? AppColors.brandGreenDark
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: _canOperateApp
                                    ? AppColors.brandGreenDark
                                    : const Color(0xFF94A3B8),
                                width: 1.5,
                              ),
                            ),
                            child: _canOperateApp
                                ? const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                          AppSpacing.w10,
                          const Expanded(
                            child: Text(
                              'Can shopkeeper operate the MetKart App?',
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.h14,
                    // Radio: Same as above mobile number
                    InkWell(
                      onTap: () {
                        setState(() {
                          _sameAsOwnerMobile = !_sameAsOwnerMobile;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _sameAsOwnerMobile
                                  ? AppColors.brandGreenDark
                                  : Colors.transparent,
                              border: Border.all(
                                color: _sameAsOwnerMobile
                                    ? AppColors.brandGreenDark
                                    : const Color(0xFF94A3B8),
                                width: 1.5,
                              ),
                            ),
                            child: _sameAsOwnerMobile
                                ? const Center(
                                    child: Icon(
                                      Icons.circle,
                                      size: 8,
                                      color: Colors.white,
                                    ),
                                  )
                                : null,
                          ),
                          AppSpacing.w10,
                          const Expanded(
                            child: Text(
                              'Shopkeeper Primary Contact: Same as owner mobile number',
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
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

              // 5. Card 3: Location / Map Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _buildCardContainer(
                  titleIcon: Icons.location_on_outlined,
                  titleText: "ADD YOUR SHOP KEEPER'S LOCATION FOR ORDER PICKUP",
                  children: [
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
                          // Abstract Map roads & blocks styling
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14.0),
                              child: CustomPaint(
                                painter: _MapPreviewPainter(),
                              ),
                            ),
                          ),
                          // Floating Search Box
                          Positioned(
                            top: 10,
                            left: 12,
                            right: 12,
                            child: Container(
                              height: 38,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x1A000000),
                                    blurRadius: 6,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.search,
                                      size: 18, color: Color(0xFF64748B)),
                                  AppSpacing.w8,
                                  Expanded(
                                    child: Text(
                                      'Search area or street...',
                                      style: TextStyle(
                                        color: Color(0xFF94A3B8),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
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
                                      horizontal: 8.0, vertical: 3.0),
                                  decoration: BoxDecoration(
                                    color: AppColors.brandGreenDark,
                                    borderRadius: BorderRadius.circular(8.0),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x2A000000),
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: const Text(
                                    'MetKart Pickup',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.location_pin,
                                  size: 34,
                                  color: Color(0xFFE53935),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    AppSpacing.h16,

                    _buildFieldLabel('Shop No. / Building No. *'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _shopNoController,
                      hint: 'e.g. Shop 12, Ground Floor',
                    ),

                    AppSpacing.h14,

                    _buildFieldLabel('Floor / Wing'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _floorController,
                      hint: 'e.g. Connaught Plaza',
                    ),

                    AppSpacing.h14,

                    _buildFieldLabel('Area / Sector / Locality *'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _areaController,
                      hint: 'Start typing area...',
                    ),

                    AppSpacing.h14,

                    _buildFieldLabel('City *'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _cityController,
                      hint: 'Enter City',
                    ),

                    AppSpacing.h14,

                    _buildFieldLabel('Add Any Nearby Landmark'),
                    AppSpacing.h6,
                    _buildTextInput(
                      controller: _landmarkController,
                      hint: 'e.g. Near Metro Station',
                    ),
                  ],
                ),
              ),

              AppSpacing.h24,

              // 6. Action Button: Proceed To Next Step
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.shopkeeperDeliveryMenu);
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
            // 2. SHOPKEEPER ONBOARDING APP BAR (With dynamic role registration subtitle & step badge)
            const ShopkeeperHeaderBar(
              currentStep: 2,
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
          hintStyle: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 13.5,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 13.0),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

/// Lightweight CustomPainter that renders subtle street map grid lines
class _MapPreviewPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPaint = Paint()..color = const Color(0xFFEAEFF5);
    canvas.drawRect(Offset.zero & size, backgroundPaint);

    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    // Horizontal main road
    path.moveTo(0, size.height * 0.45);
    path.lineTo(size.width, size.height * 0.45);

    // Diagonal arterial road
    path.moveTo(size.width * 0.2, 0);
    path.lineTo(size.width * 0.8, size.height);

    // Secondary road
    path.moveTo(size.width * 0.65, 0);
    path.lineTo(size.width * 0.4, size.height);

    canvas.drawPath(path, roadPaint);

    final blockPaint = Paint()
      ..color = const Color(0xFFDCE4EE)
      ..style = PaintingStyle.fill;

    // Small city blocks
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.05, size.height * 0.1, 40, 30),
        const Radius.circular(4),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.75, size.height * 0.6, 50, 35),
        const Radius.circular(4),
      ),
      blockPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
