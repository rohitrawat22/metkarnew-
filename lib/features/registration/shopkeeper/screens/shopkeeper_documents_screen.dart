import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen for Step 4 of Shopkeeper Onboarding:
/// Documents verification with PAN Card, Aadhaar Card, GST Details,
/// and Trade License Details (PAN & Aadhaar are mandatory).
class ShopkeeperDocumentsScreen extends StatefulWidget {
  const ShopkeeperDocumentsScreen({super.key});

  @override
  State<ShopkeeperDocumentsScreen> createState() =>
      _ShopkeeperDocumentsScreenState();
}

class _ShopkeeperDocumentsScreenState extends State<ShopkeeperDocumentsScreen> {
  // 1. PAN Controllers
  final TextEditingController _panNumberController =
      TextEditingController(text: 'ABCDE1234F');
  final TextEditingController _panNameController =
      TextEditingController(text: 'John Doe');
  bool _hasUploadedPan = true;

  // 2. Aadhaar Controllers
  final TextEditingController _aadhaarNumberController =
      TextEditingController(text: '5482 9104 3821');
  final TextEditingController _aadhaarNameController =
      TextEditingController(text: 'John Doe');
  final TextEditingController _aadhaarAddressController = TextEditingController(
      text: 'House No. 42, Green Park Main, South Delhi, New Delhi - 110016');
  bool _hasUploadedAadhaar = true;

  // 3. GST Controllers
  bool _isGstRegistered = true;
  final TextEditingController _gstNumberController =
      TextEditingController(text: '22AAAAA0000A1Z5');
  final TextEditingController _gstNameController =
      TextEditingController(text: 'John Doe Trading');
  final TextEditingController _gstAddressController =
      TextEditingController(text: 'Same as PAN Address...');
  bool _hasUploadedGst = false;

  // 4. Trade License Controllers
  bool _hasTradeLicense = true;
  final TextEditingController _tradeLicenseNumberController =
      TextEditingController(text: 'TL-2024-89421');
  final TextEditingController _tradeIssuingAuthorityController =
      TextEditingController(text: 'Municipal Corporation of Delhi');
  final TextEditingController _tradeAddressController =
      TextEditingController(text: 'Same as PAN address...');
  bool _hasUploadedTradeLicense = false;

  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    _panNumberController.dispose();
    _panNameController.dispose();
    _aadhaarNumberController.dispose();
    _aadhaarNameController.dispose();
    _aadhaarAddressController.dispose();
    _gstNumberController.dispose();
    _gstNameController.dispose();
    _gstAddressController.dispose();
    _tradeLicenseNumberController.dispose();
    _tradeIssuingAuthorityController.dispose();
    _tradeAddressController.dispose();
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
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 4 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 4,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Enter details, upload valid documents for verification',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // 1. PAN CARD DETAILS CARD (MANDATORY)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.credit_card_outlined,
                      title: 'PAN CARD DETAILS*',
                      subtitle:
                          'Enter the PAN details of the person or company who legally owns the shop.',
                      isMandatory: true,
                      children: [
                        _buildFieldLabel('PAN Number*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panNumberController,
                          hint: 'ABCDE1234F',
                          textCapitalization: TextCapitalization.characters,
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Full Name as per PAN*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panNameController,
                          hint: 'John Doe',
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Upload Your PAN Card*'),
                        AppSpacing.h6,
                        if (_hasUploadedPan)
                          _buildUploadedFileCard(
                            fileName: 'pan_card_front.jpg',
                            fileSizeInfo: '1.4 MB • Uploaded',
                            onReupload: () {
                              setState(() {
                                _hasUploadedPan = true;
                              });
                            },
                          )
                        else
                          _buildUploadBox(
                            title: 'Tap to upload PAN Card',
                            subtitle: 'PNG, JPG or PDF up to 5MB',
                            onTap: () {
                              setState(() {
                                _hasUploadedPan = true;
                              });
                            },
                          ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 2. AADHAAR CARD DETAILS CARD (MANDATORY)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.badge_outlined,
                      title: 'AADHAAR CARD DETAILS*',
                      subtitle:
                          'Enter the 12-digit Aadhaar details of the person who legally owns the shop for identity verification.',
                      isMandatory: true,
                      children: [
                        _buildFieldLabel('Aadhaar Number*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNumberController,
                          hint: '5482 9104 3821',
                          keyboardType: TextInputType.number,
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Full Name as per Aadhaar*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNameController,
                          hint: 'John Doe',
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Address as per Aadhaar*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarAddressController,
                          hint: 'Enter residential address...',
                          maxLines: 2,
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel(
                            'Upload Your Aadhaar Card (Front & Back)*'),
                        AppSpacing.h6,
                        if (_hasUploadedAadhaar) ...[
                          _buildUploadedFileCard(
                            fileName: 'aadhaar_card.pdf',
                            fileSizeInfo: '1.8 MB • Uploaded',
                            onReupload: () {
                              setState(() {
                                _hasUploadedAadhaar = true;
                              });
                            },
                          ),
                          AppSpacing.h4,
                          const Padding(
                            padding: EdgeInsets.only(left: 4.0),
                            child: Text(
                              'PDF/JPEG/PNG < 5MB',
                              style: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ] else
                          _buildUploadBox(
                            title: 'Tap to upload Aadhaar Card',
                            subtitle: 'PDF/JPEG/PNG < 5MB',
                            onTap: () {
                              setState(() {
                                _hasUploadedAadhaar = true;
                              });
                            },
                          ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 3. GST DETAILS CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.receipt_long_outlined,
                      title: 'GST DETAILS',
                      subtitle:
                          'This should be linked to the PAN provided earlier for tax calculation.',
                      children: [
                        // Toggle GST Box
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14.0, vertical: 10.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F8F4),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFD1E7DD)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Are you GST Registered?',
                                style: TextStyle(
                                  color: Color(0xFF165330),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Switch(
                                value: _isGstRegistered,
                                onChanged: (val) {
                                  setState(() {
                                    _isGstRegistered = val;
                                  });
                                },
                                activeThumbColor: Colors.white,
                                activeTrackColor: AppColors.brandGreenDark,
                              ),
                            ],
                          ),
                        ),
                        if (_isGstRegistered) ...[
                          AppSpacing.h14,
                          _buildFieldLabel(
                              'GSTIN (GST Identification Number) *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstNumberController,
                            hint: '22AAAAA0000A1Z5',
                            textCapitalization: TextCapitalization.characters,
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel(
                              'Legal Name of Business as per GST *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstNameController,
                            hint: 'John Doe Trading',
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel(
                              'Full Address of The Registered Business *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstAddressController,
                            hint: 'Same as PAN Address...',
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel('Upload Your GST Certificate *'),
                          AppSpacing.h6,
                          _buildUploadBox(
                            title: _hasUploadedGst
                                ? 'gst_certificate.pdf (Uploaded)'
                                : 'Tap to upload GST Certificate',
                            subtitle: 'PDF, PNG or JPG up to 5MB',
                            onTap: () {
                              setState(() {
                                _hasUploadedGst = !_hasUploadedGst;
                              });
                            },
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 4. TRADE LICENSE DETAILS CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.article_outlined,
                      title: 'TRADE LICENSE DETAILS',
                      subtitle:
                          'Local municipal trade license issued for operating the shop business.',
                      children: [
                        // Toggle Trade License Box (Cream background with subtle gold border)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14.0, vertical: 8.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFDF5),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFFDE68A)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Do you have a Trade License?',
                                style: TextStyle(
                                  color: Color(0xFF92400E),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    _hasTradeLicense ? 'YES' : 'NO',
                                    style: TextStyle(
                                      color: _hasTradeLicense
                                          ? AppColors.brandGreenDark
                                          : const Color(0xFF94A3B8),
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  AppSpacing.w6,
                                  Switch(
                                    value: _hasTradeLicense,
                                    onChanged: (val) {
                                      setState(() {
                                        _hasTradeLicense = val;
                                      });
                                    },
                                    activeThumbColor: Colors.white,
                                    activeTrackColor: AppColors.brandGreenDark,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        if (_hasTradeLicense) ...[
                          AppSpacing.h14,
                          _buildFieldLabel('Trade License Number*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _tradeLicenseNumberController,
                            hint: 'TL-2024-89421',
                            textCapitalization: TextCapitalization.characters,
                            suffixIcon: const Icon(
                              Icons.check_circle_outline,
                              color: AppColors.brandGreenDark,
                              size: 20,
                            ),
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel(
                              'Issuing Authority / Municipal Corporation*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _tradeIssuingAuthorityController,
                            hint: 'Municipal Corporation of Delhi',
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel('Full Address on Trade License*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _tradeAddressController,
                            hint: 'Same as PAN address...',
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel(
                              'Upload Your Trade License Certificate*'),
                          AppSpacing.h6,
                          CustomPaint(
                            painter: _DashedBorderPainter(
                              color: const Color(0xFFA7F3D0),
                              strokeWidth: 1.3,
                              radius: 12.0,
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _hasUploadedTradeLicense =
                                      !_hasUploadedTradeLicense;
                                });
                              },
                              borderRadius: BorderRadius.circular(12.0),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14.0,
                                  horizontal: 14.0,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.0),
                                  color: const Color(0xFFFBFDFC),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8F5E9),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        border: Border.all(
                                          color: const Color(0xFFA7F3D0),
                                          width: 1.0,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.upload_file_outlined,
                                        color: AppColors.brandGreenDark,
                                        size: 20,
                                      ),
                                    ),
                                    AppSpacing.w12,
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _hasUploadedTradeLicense
                                                ? 'trade_license.pdf (Uploaded)'
                                                : 'Tap to Upload',
                                            style: const TextStyle(
                                              color: AppColors.brandGreenDark,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const Text(
                                            'PDF/JPEG < 5MB',
                                            style: TextStyle(
                                              color: AppColors.authTitleGold,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: VERIFY & PROCEED
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.shopkeeperBanking);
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
                              'VERIFY & PROCEED TO NEXT',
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
              currentStep: 4,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    bool isMandatory = false,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: const Color(0xFFE8DCBE)),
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
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Icon(icon, size: 18, color: AppColors.brandGreenDark),
              ),
              AppSpacing.w8,
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              if (isMandatory)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 3.0,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: const Text(
                    'MANDATORY',
                    style: TextStyle(
                      color: Color(0xFFEF4444),
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
            ],
          ),
          AppSpacing.h6,
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11.5,
              height: 1.35,
            ),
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
        color: AppColors.authTitleGold,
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
    TextCapitalization textCapitalization = TextCapitalization.none,
    Widget? suffixIcon,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        maxLines: maxLines,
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
          suffixIcon: suffixIcon,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 13.0),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildUploadedFileCard({
    required String fileName,
    required String fileSizeInfo,
    required VoidCallback onReupload,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE8DCBE)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: const Icon(
              Icons.image_outlined,
              color: AppColors.authTitleGold,
              size: 22,
            ),
          ),
          AppSpacing.w12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  fileSizeInfo,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.info_outline,
              size: 19,
              color: AppColors.brandGreenDark,
            ),
            onPressed: () {},
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6),
          ),
          IconButton(
            icon: const Icon(
              Icons.refresh_rounded,
              size: 20,
              color: AppColors.brandGreenDark,
            ),
            onPressed: onReupload,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadBox({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 14.0),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: const Color(0xFFCBD5E1),
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Icon(
                Icons.file_upload_outlined,
                color: AppColors.brandGreenDark,
                size: 20,
              ),
            ),
            AppSpacing.w12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF1E293B),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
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
