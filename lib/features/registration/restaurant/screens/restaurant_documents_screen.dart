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

/// Step 4 of 5 in Restaurant Onboarding:
/// Document Details (FSSAI License [Mandatory], PAN Card Details, and GST Details).
class RestaurantDocumentsScreen extends StatefulWidget {
  const RestaurantDocumentsScreen({super.key});

  @override
  State<RestaurantDocumentsScreen> createState() =>
      _RestaurantDocumentsScreenState();
}

class _RestaurantDocumentsScreenState extends State<RestaurantDocumentsScreen> {
  final ScrollController _scrollController = ScrollController();

  // FSSAI Controllers
  final TextEditingController _fssaiNumberController =
      TextEditingController(text: '11223344556677');
  final TextEditingController _fssaiBusinessNameController =
      TextEditingController(text: 'The Gourmet Kitchen');
  final TextEditingController _fssaiExpiryController =
      TextEditingController(text: '31-12-2028');

  // PAN Controllers
  final TextEditingController _panNumberController =
      TextEditingController(text: 'ABCDE1234F');
  final TextEditingController _panNameController =
      TextEditingController(text: 'Chef Sanjeev');
  final TextEditingController _panDateController =
      TextEditingController(text: '15-05-1990');

  // Aadhaar Controllers (Mandatory for MetKart Restaurant Onboarding)
  final TextEditingController _aadhaarNumberController =
      TextEditingController(text: '123456789012');
  final TextEditingController _aadhaarFullNameController =
      TextEditingController(text: 'Chef Sanjeev');

  // GST Controllers
  bool _isGstRegistered = true;
  final TextEditingController _gstNumberController =
      TextEditingController(text: '22AAAAA0000A1Z5');
  final TextEditingController _gstNameController =
      TextEditingController(text: 'Gourmet Foods Pvt Ltd');
  final TextEditingController _gstAddressController =
      TextEditingController(text: 'Connaught Place, New Delhi');

  @override
  void initState() {
    super.initState();
    final c = RestaurantController.ensure();
    if (c.fssaiNumberController.text.isNotEmpty) {
      _fssaiNumberController.text = c.fssaiNumberController.text;
    }
    if (c.fssaiBusinessNameController.text.isNotEmpty) {
      _fssaiBusinessNameController.text = c.fssaiBusinessNameController.text;
    }
    if (c.fssaiExpiryController.text.isNotEmpty) {
      _fssaiExpiryController.text = c.fssaiExpiryController.text;
    }
    if (c.panNumberController.text.isNotEmpty) {
      _panNumberController.text = c.panNumberController.text;
    }
    if (c.panNameController.text.isNotEmpty) {
      _panNameController.text = c.panNameController.text;
    }
    if (c.panDateController.text.isNotEmpty) {
      _panDateController.text = c.panDateController.text;
    }
    if (c.aadhaarNumberController.text.isNotEmpty) {
      _aadhaarNumberController.text = c.aadhaarNumberController.text;
    }
    if (c.aadhaarFullNameController.text.isNotEmpty) {
      _aadhaarFullNameController.text = c.aadhaarFullNameController.text;
    }
    _isGstRegistered = c.gstRegistered.value;
    if (c.gstNumberController.text.isNotEmpty) {
      _gstNumberController.text = c.gstNumberController.text;
    }
    if (c.gstNameController.text.isNotEmpty) {
      _gstNameController.text = c.gstNameController.text;
    }
    if (c.gstAddressController.text.isNotEmpty) {
      _gstAddressController.text = c.gstAddressController.text;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _fssaiNumberController.dispose();
    _fssaiBusinessNameController.dispose();
    _fssaiExpiryController.dispose();
    _panNumberController.dispose();
    _panNameController.dispose();
    _panDateController.dispose();
    _aadhaarNumberController.dispose();
    _aadhaarFullNameController.dispose();
    _gstNumberController.dispose();
    _gstNameController.dispose();
    _gstAddressController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({
    required TextEditingController controller,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.brandGreenDark,
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E293B),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final day = picked.day.toString().padLeft(2, '0');
      final month = picked.month.toString().padLeft(2, '0');
      final year = picked.year.toString();
      setState(() {
        controller.text = '$day-$month-$year';
      });
    }
  }

  void _submitRegistration() {
    final fssai = _fssaiNumberController.text.trim();
    final fssaiName = _fssaiBusinessNameController.text.trim();
    final pan = _panNumberController.text.trim();
    final panName = _panNameController.text.trim();
    final aadhaar = _aadhaarNumberController.text.trim();
    final aadhaarName = _aadhaarFullNameController.text.trim();

    if (fssai.isEmpty || fssai.length != 14) {
      Get.snackbar(
        'FSSAI Required',
        'Please enter a valid 14-digit FSSAI License or Registration number.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (fssaiName.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter the restaurant or business name as per FSSAI.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (pan.isEmpty || pan.length != 10) {
      Get.snackbar(
        'PAN Required',
        'Please enter a valid 10-character PAN number.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (panName.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter full name as per PAN.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (aadhaar.isEmpty || aadhaar.length != 12) {
      Get.snackbar(
        'Aadhaar Required',
        'Please enter a valid 12-digit Aadhaar number.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (aadhaarName.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter full name as per Aadhaar.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (_isGstRegistered) {
      final gst = _gstNumberController.text.trim();
      if (gst.isEmpty || gst.length != 15) {
        Get.snackbar(
          'GST Required',
          'Please enter a valid 15-character GST identification number.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.white,
          colorText: Colors.black87,
          margin: const EdgeInsets.all(16),
        );
        return;
      }
    }

    final c = RestaurantController.ensure();
    c.fssaiNumberController.text = _fssaiNumberController.text.trim();
    c.fssaiBusinessNameController.text =
        _fssaiBusinessNameController.text.trim();
    c.fssaiExpiryController.text = _fssaiExpiryController.text.trim();
    c.panNumberController.text =
        _panNumberController.text.trim().toUpperCase();
    c.panNameController.text = _panNameController.text.trim();
    c.panDateController.text = _panDateController.text.trim();
    c.aadhaarNumberController.text = _aadhaarNumberController.text.trim();
    c.aadhaarFullNameController.text = _aadhaarFullNameController.text.trim();
    c.gstRegistered.value = _isGstRegistered;
    c.gstNumberController.text =
        _gstNumberController.text.trim().toUpperCase();
    c.gstNameController.text = _gstNameController.text.trim();
    c.gstAddressController.text = _gstAddressController.text.trim();

    Get.toNamed(AppRoutes.restaurantBanking);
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

                  // Subtitle
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Enter license details, upload valid documents for verification',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // 1. FSSAI LICENSE DETAILS (MANDATORY)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.verified_user_rounded,
                      title: 'FSSAI LICENSE DETAILS*',
                      subtitle:
                          'Enter the 14-digit FSSAI license or registration number mandatory for all food businesses under FSSAI regulations.',
                      isMandatory: true,
                      children: [
                        _buildFieldLabel('FSSAI License / Registration Number*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _fssaiNumberController,
                          hint: '11223344556677',
                          keyboardType: TextInputType.number,
                          maxLength: 14,
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel(
                            'Restaurant / Business Name as per FSSAI*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _fssaiBusinessNameController,
                          hint: 'The Gourmet Kitchen',
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('FSSAI License Expiry Date*'),
                        AppSpacing.h6,
                        _buildDateField(
                          controller: _fssaiExpiryController,
                          hint: '31-12-2028',
                          onTap: () {
                            _pickDate(
                              controller: _fssaiExpiryController,
                              initialDate: DateTime(2028, 12, 31),
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2040),
                            );
                          },
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel(
                            'Upload Your FSSAI Certificate / License*'),
                        AppSpacing.h6,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final path = c.fssaiCertificatePath.value;
                          final hasFile = path != null && path.isNotEmpty;
                          final fileName = c.fssaiCertificateFileName.value;

                          if (hasFile) {
                            return _buildUploadedFileCard(
                              isPdf: fileName.toLowerCase().endsWith('.pdf'),
                              fileName: fileName,
                              fileSizeInfo:
                                  'Certificate selected • Ready to submit',
                              onReupload: () => c.pickFssaiCertificate(),
                            );
                          }
                          return _buildUploadBox(
                            title: 'Tap to upload FSSAI Certificate',
                            subtitle: 'PDF/JPEG/PNG < 5MB',
                            onTap: () => c.pickFssaiCertificate(),
                          );
                        }),
                        AppSpacing.h6,
                        const Text(
                          'PDF/JPEG/PNG < 5MB',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 2. PAN DETAILS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.credit_card_rounded,
                      title: 'PAN DETAILS*',
                      subtitle:
                          'Enter the PAN details of the person or company who legally owns the restaurant.',
                      isMandatory: true,
                      children: [
                        _buildFieldLabel('PAN Number*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panNumberController,
                          hint: 'ABCDE1234F',
                          textCapitalization: TextCapitalization.characters,
                          maxLength: 10,
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Full Name as per PAN*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panNameController,
                          hint: 'Chef Sanjeev',
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Confirm Date of PAN*'),
                        AppSpacing.h6,
                        _buildDateField(
                          controller: _panDateController,
                          hint: '15-05-1990',
                          onTap: () {
                            _pickDate(
                              controller: _panDateController,
                              initialDate: DateTime(1990, 5, 15),
                              firstDate: DateTime(1950),
                              lastDate: DateTime.now(),
                            );
                          },
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Upload Your PAN Card*'),
                        AppSpacing.h6,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final path = c.panCardPath.value;
                          final hasFile = path != null && path.isNotEmpty;
                          final fileName = c.panCardFileName.value;

                          if (hasFile) {
                            return _buildUploadedFileCard(
                              isPdf: fileName.toLowerCase().endsWith('.pdf'),
                              fileName: fileName,
                              fileSizeInfo:
                                  'PAN document selected • Ready to submit',
                              onReupload: () => c.pickPanCard(),
                            );
                          }
                          return _buildUploadBox(
                            title: 'Tap to upload PAN Card',
                            subtitle: 'JPEG/PNG/PDF < 5MB',
                            onTap: () => c.pickPanCard(),
                          );
                        }),
                        AppSpacing.h6,
                        const Text(
                          'JPEG/PNG/PDF < 5MB',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 3. AADHAAR DETAILS (MANDATORY AS PER BACKEND)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.badge_outlined,
                      title: 'AADHAAR VERIFICATION DETAILS*',
                      subtitle:
                          'Enter 12-digit Aadhaar number and upload Aadhaar card document for verification.',
                      isMandatory: true,
                      children: [
                        _buildFieldLabel('Aadhaar Number (12 Digits)*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNumberController,
                          hint: '123456789012',
                          keyboardType: TextInputType.number,
                          maxLength: 12,
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Full Name as per Aadhaar*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarFullNameController,
                          hint: 'Chef Sanjeev',
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Upload Your Aadhaar Card*'),
                        AppSpacing.h6,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final path = c.aadhaarCardPath.value;
                          final hasFile = path != null && path.isNotEmpty;
                          final fileName = c.aadhaarCardFileName.value;

                          if (hasFile) {
                            return _buildUploadedFileCard(
                              isPdf: fileName.toLowerCase().endsWith('.pdf'),
                              fileName: fileName,
                              fileSizeInfo:
                                  'Aadhaar document selected • Ready to submit',
                              onReupload: () => c.pickAadhaarCard(),
                            );
                          }
                          return _buildUploadBox(
                            title: 'Tap to upload Aadhaar Card',
                            subtitle: 'JPEG/PNG/PDF < 5MB',
                            onTap: () => c.pickAadhaarCard(),
                          );
                        }),
                        AppSpacing.h6,
                        const Text(
                          'PDF/JPEG/PNG < 5MB',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 4. GST DETAILS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.receipt_long_rounded,
                      title: 'GST DETAILS',
                      subtitle:
                          'This should be linked to the PAN provided earlier for tax calculation.',
                      isMandatory: false,
                      children: [
                        // GST Toggle Switch Row
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 10.0,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFAF8EE),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: const Color(0xFFE8DCBE),
                              width: 1.0,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Are you GST Registered?',
                                style: TextStyle(
                                  color: AppColors.authTitleGold,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    _isGstRegistered ? 'YES' : 'NO',
                                    style: TextStyle(
                                      color: _isGstRegistered
                                          ? AppColors.brandGreenDark
                                          : const Color(0xFF64748B),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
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
                            ],
                          ),
                        ),

                        if (_isGstRegistered) ...[
                          AppSpacing.h14,
                          _buildFieldLabel('GST Number*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstNumberController,
                            hint: '22AAAAA0000A1Z5',
                            textCapitalization: TextCapitalization.characters,
                            maxLength: 15,
                            suffixIcon: const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.brandGreenDark,
                              size: 20,
                            ),
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel('Full Name as per GST*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstNameController,
                            hint: 'Gourmet Foods Pvt Ltd',
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel(
                              'Full Address of Your Registered Business*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstAddressController,
                            hint: 'Connaught Place, New Delhi',
                            maxLines: 2,
                          ),
                          AppSpacing.h14,
                          _buildFieldLabel('Upload GST Certificate'),
                          AppSpacing.h6,
                          Obx(() {
                            final c = RestaurantController.ensure();
                            final path = c.gstCertificatePath.value;
                            final hasFile = path != null && path.isNotEmpty;
                            final fileName = c.gstCertificateFileName.value;

                            if (hasFile) {
                              return _buildUploadedFileCard(
                                isPdf: fileName.toLowerCase().endsWith('.pdf'),
                                fileName: fileName,
                                fileSizeInfo:
                                    'GST Certificate selected • Ready to submit',
                                onReupload: () => c.pickGstCertificate(),
                              );
                            }
                            return _buildUploadBox(
                              title: 'Tap to upload GST Certificate',
                              subtitle: 'PDF/JPEG/PNG < 5MB',
                              onTap: () => c.pickGstCertificate(),
                            );
                          }),
                          AppSpacing.h6,
                          const Text(
                            'PDF/JPEG/PNG < 5MB',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: SUBMIT REGISTRATION
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _submitRegistration,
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
                              'VERIFY & PROCEED TO BANKING',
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 4 of 5)
            const RegistrationHeaderBar(
              title: 'Restaurant Documents',
              currentStep: 4,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // HELPER WIDGETS
  // ==========================================

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isMandatory,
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
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Icon(
                  icon,
                  color: AppColors.brandGreenDark,
                  size: 17,
                ),
              ),
              AppSpacing.w10,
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
                    color: const Color(0xFFFFEEEE),
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(
                      color: const Color(0xFFFFCDD2),
                      width: 1.0,
                    ),
                  ),
                  child: const Text(
                    'MANDATORY',
                    style: TextStyle(
                      color: Color(0xFFD32F2F),
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11.5,
              height: 1.35,
              fontWeight: FontWeight.w400,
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
    int? maxLength,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.1,
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        maxLines: maxLines,
        maxLength: maxLength,
        buildCounter: (context,
                {required currentLength,
                required isFocused,
                maxLength}) =>
            null,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 13.0,
          ),
          suffixIcon: suffixIcon,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 13.0),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String hint,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 13.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: const Color(0xFFE8D375),
            width: 1.1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              controller.text.isEmpty ? hint : controller.text,
              style: TextStyle(
                color: controller.text.isEmpty
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF1E293B),
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: Color(0xFF1E293B),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadedFileCard({
    required bool isPdf,
    required String fileName,
    required String fileSizeInfo,
    required VoidCallback onReupload,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: const Color(0xFFE8D375),
          width: 1.1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8EE),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(
              isPdf
                  ? Icons.picture_as_pdf_outlined
                  : Icons.image_outlined,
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
                    fontWeight: FontWeight.w700,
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
            onPressed: () {
              Get.snackbar(
                'Document Info',
                'File is verified and valid for regulatory review.',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6.0),
          ),
          IconButton(
            icon: const Icon(
              Icons.refresh_rounded,
              size: 19,
              color: AppColors.brandGreenDark,
            ),
            onPressed: onReupload,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6.0),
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          color: const Color(0xFFFBFDFC),
          border: Border.all(
            color: const Color(0xFFE8DCBE),
            width: 1.0,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.brandGreenDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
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
    );
  }
}
