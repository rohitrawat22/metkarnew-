import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

// =============================================================================
// MODELS (every field is nullable so nothing can crash)
// =============================================================================

/// A document picked from the device (local file until you connect an upload API).
class PickedDocument {
  final String? path;
  final String? name;
  final int? sizeBytes;

  const PickedDocument({this.path, this.name, this.sizeBytes});

  String get displayName => name ?? 'document';

  bool get isPdf => displayName.toLowerCase().endsWith('.pdf');

  /// "1.4 MB" / "320 KB"
  String get sizeText {
    final b = sizeBytes ?? 0;
    if (b >= 1024 * 1024) return '${(b / (1024 * 1024)).toStringAsFixed(1)} MB';
    if (b >= 1024) return '${(b / 1024).toStringAsFixed(0)} KB';
    return '$b B';
  }
}

/// All values collected on the "Documents" screen (Step 4).
/// Flags are stored as "true"/"false" strings, files as local paths.
class ShopkeeperDocumentsModel {
  // PAN
  final String? panNumber;
  final String? panName;
  final String? panFilePath;

  // Aadhaar
  final String? aadhaarNumber; // 12 digits, no spaces
  final String? aadhaarName;
  final String? aadhaarAddress;
  final String? aadhaarFilePath;

  // GST
  final String? isGstRegistered;
  final String? gstNumber;
  final String? gstLegalName;
  final String? gstAddress;
  final String? gstFilePath;

  // Trade license
  final String? hasTradeLicense;
  final String? tradeLicenseNumber;
  final String? tradeIssuingAuthority;
  final String? tradeAddress;
  final String? tradeLicenseFilePath;

  const ShopkeeperDocumentsModel({
    this.panNumber,
    this.panName,
    this.panFilePath,
    this.aadhaarNumber,
    this.aadhaarName,
    this.aadhaarAddress,
    this.aadhaarFilePath,
    this.isGstRegistered,
    this.gstNumber,
    this.gstLegalName,
    this.gstAddress,
    this.gstFilePath,
    this.hasTradeLicense,
    this.tradeLicenseNumber,
    this.tradeIssuingAuthority,
    this.tradeAddress,
    this.tradeLicenseFilePath,
  });

  bool get gstRegistered => (isGstRegistered ?? '') == 'true';
  bool get tradeLicensePresent => (hasTradeLicense ?? '') == 'true';

  /// NOTE: key names are assumed. Rename them to match your backend.
  Map<String, dynamic> toJson() => {
    'pan': {'number': panNumber, 'name': panName, 'filePath': panFilePath},
    'aadhaar': {
      'number': aadhaarNumber,
      'name': aadhaarName,
      'address': aadhaarAddress,
      'filePath': aadhaarFilePath,
    },
    'gst': {
      'isRegistered': gstRegistered,
      'number': gstNumber,
      'legalName': gstLegalName,
      'address': gstAddress,
      'filePath': gstFilePath,
    },
    'tradeLicense': {
      'hasLicense': tradeLicensePresent,
      'number': tradeLicenseNumber,
      'issuingAuthority': tradeIssuingAuthority,
      'address': tradeAddress,
      'filePath': tradeLicenseFilePath,
    },
  };
}

// =============================================================================
// CONTROLLER
// =============================================================================

enum DocType { pan, aadhaar, gst, tradeLicense }

class ShopkeeperDocumentsController extends GetxController {
  static const int maxFileBytes = 5 * 1024 * 1024; // 5 MB

  static final RegExp _panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');
  static final RegExp _gstRegex = RegExp(
    r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z][1-9A-Z]Z[0-9A-Z]$',
  );

  // ---- PAN ----
  final TextEditingController panNumberController = TextEditingController();
  final TextEditingController panNameController = TextEditingController();
  final Rxn<PickedDocument> panFile = Rxn<PickedDocument>();

  // ---- Aadhaar ----
  final TextEditingController aadhaarNumberController = TextEditingController();
  final TextEditingController aadhaarNameController = TextEditingController();
  final TextEditingController aadhaarAddressController =
      TextEditingController();
  final Rxn<PickedDocument> aadhaarFile = Rxn<PickedDocument>();

  // ---- GST (optional) ----
  final RxBool isGstRegistered = false.obs;
  final TextEditingController gstNumberController = TextEditingController();
  final TextEditingController gstNameController = TextEditingController();
  final TextEditingController gstAddressController = TextEditingController();
  final Rxn<PickedDocument> gstFile = Rxn<PickedDocument>();

  // ---- Trade license (optional) ----
  final RxBool hasTradeLicense = false.obs;
  final TextEditingController tradeLicenseNumberController =
      TextEditingController();
  final TextEditingController tradeIssuingAuthorityController =
      TextEditingController();
  final TextEditingController tradeAddressController = TextEditingController();
  final Rxn<PickedDocument> tradeFile = Rxn<PickedDocument>();

  @override
  void onClose() {
    panNumberController.dispose();
    panNameController.dispose();
    aadhaarNumberController.dispose();
    aadhaarNameController.dispose();
    aadhaarAddressController.dispose();
    gstNumberController.dispose();
    gstNameController.dispose();
    gstAddressController.dispose();
    tradeLicenseNumberController.dispose();
    tradeIssuingAuthorityController.dispose();
    tradeAddressController.dispose();
    super.onClose();
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------
  void _notify(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  String _t(TextEditingController c) => c.text.trim();

  Rxn<PickedDocument> _fileFor(DocType type) {
    switch (type) {
      case DocType.pan:
        return panFile;
      case DocType.aadhaar:
        return aadhaarFile;
      case DocType.gst:
        return gstFile;
      case DocType.tradeLicense:
        return tradeFile;
    }
  }

  void toggleGst(bool value) => isGstRegistered.value = value;
  void toggleTradeLicense(bool value) => hasTradeLicense.value = value;

  // ---------------------------------------------------------------------------
  // Upload (PDF / PNG / JPG up to 5 MB)
  // ---------------------------------------------------------------------------
  Future<void> pickDocument(DocType type) async {
    try {
      // file_picker ^12 static API. On older versions use
      // FilePicker.platform.pickFiles(...) instead.
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg'],
      );
      if (file == null) return;

      final path = file.path;
      if (path == null) return;

      final size = await File(path).length();
      if (size > maxFileBytes) {
        _notify('File too large', 'Please choose a file smaller than 5 MB.');
        return;
      }

      _fileFor(type).value = PickedDocument(
        path: path,
        name: file.name,
        sizeBytes: size,
      );
    } catch (e) {
      _notify('Error', 'Could not pick the file. Please try again.');
    }
  }

  void showFileInfo(DocType type) {
    final doc = _fileFor(type).value;
    if (doc == null) return;
    _notify(doc.displayName, 'Size: ${doc.sizeText}');
  }

  void removeDocument(DocType type) => _fileFor(type).value = null;

  // ---------------------------------------------------------------------------
  // Validation + submit
  // ---------------------------------------------------------------------------
  bool validate() {
    // PAN (mandatory)
    if (!_panRegex.hasMatch(_t(panNumberController).toUpperCase())) {
      _notify(
        'PAN Number',
        'Enter a valid 10-character PAN (e.g. ABCDE1234F).',
      );
      return false;
    }
    final panNumber = _t(panNumberController).toUpperCase();

    if (panNumber.isEmpty) {
      _notify('PAN Number', 'Please enter your PAN card number.');
      return false;
    }

    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');

    if (!panRegex.hasMatch(panNumber)) {
      _notify(
        'Invalid PAN',
        'Please enter a valid 10-character PAN number (e.g. ABCDE1234F).',
      );
      return false;
    }
    if (panFile.value == null) {
      _notify('PAN Card', 'Please upload your PAN card.');
      return false;
    }

    // Aadhaar (mandatory)
    final aadhaar = _t(aadhaarNumberController).replaceAll(' ', '');
    if (!RegExp(r'^[0-9]{12}$').hasMatch(aadhaar)) {
      _notify('Aadhaar Number', 'Enter a valid 12-digit Aadhaar number.');
      return false;
    }
    if (_t(aadhaarNameController).isEmpty) {
      _notify('Aadhaar Name', 'Please enter your full name as per Aadhaar.');
      return false;
    }
    if (_t(aadhaarAddressController).isEmpty) {
      _notify('Aadhaar Address', 'Please enter your address as per Aadhaar.');
      return false;
    }
    if (aadhaarFile.value == null) {
      _notify('Aadhaar Card', 'Please upload your Aadhaar card.');
      return false;
    }

    // GST (only when registered)
    if (isGstRegistered.value) {
      if (!_gstRegex.hasMatch(_t(gstNumberController).toUpperCase())) {
        _notify('GSTIN', 'Enter a valid 15-character GSTIN.');
        return false;
      }
      if (_t(gstNameController).isEmpty) {
        _notify('GST Name', 'Please enter the legal business name as per GST.');
        return false;
      }
      if (_t(gstAddressController).isEmpty) {
        _notify('GST Address', 'Please enter the registered business address.');
        return false;
      }
      if (gstFile.value == null) {
        _notify('GST Certificate', 'Please upload your GST certificate.');
        return false;
      }
    }

    // Trade license (only when available)
    if (hasTradeLicense.value) {
      if (_t(tradeLicenseNumberController).isEmpty) {
        _notify('Trade License', 'Please enter the trade license number.');
        return false;
      }
      if (_t(tradeIssuingAuthorityController).isEmpty) {
        _notify('Trade License', 'Please enter the issuing authority.');
        return false;
      }
      if (_t(tradeAddressController).isEmpty) {
        _notify('Trade License', 'Please enter the address on the license.');
        return false;
      }
      if (tradeFile.value == null) {
        _notify(
          'Trade License',
          'Please upload your trade license certificate.',
        );
        return false;
      }
    }

    return true;
  }

  ShopkeeperDocumentsModel buildModel() {
    String? orNull(String v) => v.isEmpty ? null : v;
    final gst = isGstRegistered.value;
    final trade = hasTradeLicense.value;

    return ShopkeeperDocumentsModel(
      panNumber: orNull(_t(panNumberController).toUpperCase()),
      panName: orNull(_t(panNameController)),
      panFilePath: panFile.value?.path,
      aadhaarNumber: orNull(_t(aadhaarNumberController).replaceAll(' ', '')),
      aadhaarName: orNull(_t(aadhaarNameController)),
      aadhaarAddress: orNull(_t(aadhaarAddressController)),
      aadhaarFilePath: aadhaarFile.value?.path,
      isGstRegistered: gst.toString(),
      gstNumber: gst ? orNull(_t(gstNumberController).toUpperCase()) : null,
      gstLegalName: gst ? orNull(_t(gstNameController)) : null,
      gstAddress: gst ? orNull(_t(gstAddressController)) : null,
      gstFilePath: gst ? gstFile.value?.path : null,
      hasTradeLicense: trade.toString(),
      tradeLicenseNumber: trade
          ? orNull(_t(tradeLicenseNumberController).toUpperCase())
          : null,
      tradeIssuingAuthority: trade
          ? orNull(_t(tradeIssuingAuthorityController))
          : null,
      tradeAddress: trade ? orNull(_t(tradeAddressController)) : null,
      tradeLicenseFilePath: trade ? tradeFile.value?.path : null,
    );
  }

  /// Validate, then continue with everything collected so far.
  void proceed() {
    // if (!validate()) return;

    final previous = Get.arguments is Map
        ? Map<String, dynamic>.from(Get.arguments as Map)
        : <String, dynamic>{};

    Get.toNamed(
      AppRoutes.shopkeeperBanking,
      arguments: {
        ...previous, // shopTypeId, profile, deliveryMenu, ...
        'documents': buildModel(),
      },
    );
  }
}

/// Step 4 of 5: Documents verification with PAN Card, Aadhaar Card,
/// GST Details and Trade License Details (PAN & Aadhaar are mandatory).
class ShopkeeperDocumentsScreen extends StatefulWidget {
  const ShopkeeperDocumentsScreen({super.key});

  @override
  State<ShopkeeperDocumentsScreen> createState() =>
      _ShopkeeperDocumentsScreenState();
}

class _ShopkeeperDocumentsScreenState extends State<ShopkeeperDocumentsScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ShopkeeperDocumentsController _c;

  @override
  void initState() {
    super.initState();

    _c = Get.put(ShopkeeperDocumentsController());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (Get.isRegistered<ShopkeeperDocumentsController>()) {
      Get.delete<ShopkeeperDocumentsController>();
    }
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

                  // Step Progress Line (Step 4 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 4,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  InkWell(
                    onTap: () {
                      print("fhalflashfkl");
                      final args = Get.arguments as Map<String, dynamic>? ?? {};
                      print("fhalflashfkl${args}");
                      print("fhalflashfkl");
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        'Enter details, upload valid documents for verification',
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildPanCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildAadhaarCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildGstCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildTradeLicenseCard(),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: VERIFY & PROCEED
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

            // 2. SHOPKEEPER ONBOARDING APP BAR
            const ShopkeeperHeaderBar(currentStep: 4, totalSteps: 5),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. PAN CARD (mandatory)
  // ---------------------------------------------------------------------------
  Widget _buildPanCard() {
    return _buildSectionCard(
      icon: Icons.credit_card_outlined,
      title: 'PAN CARD DETAILS*',
      subtitle: 'Enter the PAN details of the person or company who legally owns the shop.',
      isMandatory: true,
      children: [
        _buildFieldLabel('PAN Number*'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.panNumberController,
          hint: 'ABCDE1234F',
          textCapitalization: TextCapitalization.characters,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
            LengthLimitingTextInputFormatter(10),
          ],
        ),
        AppSpacing.h14,
        _buildFieldLabel('Full Name as per PAN*'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.panNameController,
          hint: 'John Doe',
          textCapitalization: TextCapitalization.words,
        ),
        AppSpacing.h14,
        _buildFieldLabel('Upload Your PAN Card*'),
        AppSpacing.h6,
        _buildDocumentUpload(
          type: DocType.pan,
          file: _c.panFile,
          emptyTitle: 'Tap to upload PAN Card',
          subtitle: 'PNG, JPG or PDF up to 5MB',
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. AADHAAR CARD (mandatory)
  // ---------------------------------------------------------------------------
  Widget _buildAadhaarCard() {
    return _buildSectionCard(
      icon: Icons.badge_outlined,
      title: 'AADHAAR CARD DETAILS*',
      subtitle: 'Enter the 12-digit Aadhaar details of the person who legally owns the shop for identity verification.',
      isMandatory: true,
      children: [
        _buildFieldLabel('Aadhaar Number*'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.aadhaarNumberController,
          hint: '5482 9104 3821',
          keyboardType: TextInputType.number,
          inputFormatters: [_AadhaarInputFormatter()],
        ),
        AppSpacing.h14,
        _buildFieldLabel('Full Name as per Aadhaar*'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.aadhaarNameController,
          hint: 'John Doe',
          textCapitalization: TextCapitalization.words,
        ),
        AppSpacing.h14,
        _buildFieldLabel('Address as per Aadhaar*'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.aadhaarAddressController,
          hint: 'Enter residential address...',
          maxLines: 2,
        ),
        AppSpacing.h14,
        _buildFieldLabel('Upload Your Aadhaar Card (Front & Back)*'),
        AppSpacing.h6,
        _buildDocumentUpload(
          type: DocType.aadhaar,
          file: _c.aadhaarFile,
          emptyTitle: 'Tap to upload Aadhaar Card',
          subtitle: 'PDF/JPEG/PNG < 5MB',
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 3. GST DETAILS (optional)
  // ---------------------------------------------------------------------------
  Widget _buildGstCard() {
    return _buildSectionCard(
      icon: Icons.receipt_long_outlined,
      title: 'GST DETAILS',
      subtitle: 'This should be linked to the PAN provided earlier for tax calculation.',
      children: [
        // Toggle GST Box
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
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
              Obx(
                () => Switch(
                  value: _c.isGstRegistered.value,
                  onChanged: _c.toggleGst,
                  activeThumbColor: Colors.white,
                  activeTrackColor: AppColors.brandGreenDark,
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (!_c.isGstRegistered.value) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSpacing.h14,
              _buildFieldLabel('GSTIN (GST Identification Number) *'),
              AppSpacing.h6,
              _buildTextInput(
                controller: _c.gstNumberController,
                hint: '22AAAAA0000A1Z5',
                textCapitalization: TextCapitalization.characters,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                  LengthLimitingTextInputFormatter(15),
                ],
              ),
              AppSpacing.h14,
              _buildFieldLabel('Legal Name of Business as per GST *'),
              AppSpacing.h6,
              _buildTextInput(
                controller: _c.gstNameController,
                hint: 'John Doe Trading',
              ),
              AppSpacing.h14,
              _buildFieldLabel('Full Address of The Registered Business *'),
              AppSpacing.h6,
              _buildTextInput(
                controller: _c.gstAddressController,
                hint: 'Enter registered business address...',
                maxLines: 2,
              ),
              AppSpacing.h14,
              _buildFieldLabel('Upload Your GST Certificate *'),
              AppSpacing.h6,
              _buildDocumentUpload(
                type: DocType.gst,
                file: _c.gstFile,
                emptyTitle: 'Tap to upload GST Certificate',
                subtitle: 'PDF, PNG or JPG up to 5MB',
              ),
            ],
          );
        }),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 4. TRADE LICENSE (optional)
  // ---------------------------------------------------------------------------
  Widget _buildTradeLicenseCard() {
    return _buildSectionCard(
      icon: Icons.article_outlined,
      title: 'TRADE LICENSE DETAILS',
      subtitle: 'Local municipal trade license issued for operating the shop business.',
      children: [
        // Toggle Trade License Box
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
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
              Obx(
                () => Row(
                  children: [
                    Text(
                      _c.hasTradeLicense.value ? 'YES' : 'NO',
                      style: TextStyle(
                        color: _c.hasTradeLicense.value
                            ? AppColors.brandGreenDark
                            : const Color(0xFF94A3B8),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    AppSpacing.w6,
                    Switch(
                      value: _c.hasTradeLicense.value,
                      onChanged: _c.toggleTradeLicense,
                      activeThumbColor: Colors.white,
                      activeTrackColor: AppColors.brandGreenDark,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (!_c.hasTradeLicense.value) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSpacing.h14,
              _buildFieldLabel('Trade License Number*'),
              AppSpacing.h6,
              _buildTextInput(
                controller: _c.tradeLicenseNumberController,
                hint: 'TL-2024-89421',
                textCapitalization: TextCapitalization.characters,
              ),
              AppSpacing.h14,
              _buildFieldLabel('Issuing Authority / Municipal Corporation*'),
              AppSpacing.h6,
              _buildTextInput(
                controller: _c.tradeIssuingAuthorityController,
                hint: 'Municipal Corporation of Delhi',
              ),
              AppSpacing.h14,
              _buildFieldLabel('Full Address on Trade License*'),
              AppSpacing.h6,
              _buildTextInput(
                controller: _c.tradeAddressController,
                hint: 'Enter address on the license...',
                maxLines: 2,
              ),
              AppSpacing.h14,
              _buildFieldLabel('Upload Your Trade License Certificate*'),
              AppSpacing.h6,
              _buildDocumentUpload(
                type: DocType.tradeLicense,
                file: _c.tradeFile,
                emptyTitle: 'Tap to Upload',
                subtitle: 'PDF/JPEG < 5MB',
                dashed: true,
              ),
            ],
          );
        }),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // WIDGET BUILDERS
  // ---------------------------------------------------------------------------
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
    List<TextInputFormatter>? inputFormatters,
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
        inputFormatters: inputFormatters,
        maxLines: maxLines,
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

  /// Shows the upload box, or the uploaded-file card once a file is picked.
  Widget _buildDocumentUpload({
    required DocType type,
    required Rxn<PickedDocument> file,
    required String emptyTitle,
    required String subtitle,
    bool dashed = false,
  }) {
    return Obx(() {
      final doc = file.value;
      if (doc == null) {
        return _buildUploadBox(
          title: emptyTitle,
          subtitle: subtitle,
          dashed: dashed,
          onTap: () => _c.pickDocument(type),
        );
      }
      return _buildUploadedFileCard(
        doc: doc,
        onInfo: () => _c.showFileInfo(type),
        onReupload: () => _c.pickDocument(type),
        onRemove: () => _c.removeDocument(type),
      );
    });
  }

  Widget _buildUploadedFileCard({
    required PickedDocument doc,
    required VoidCallback onInfo,
    required VoidCallback onReupload,
    required VoidCallback onRemove,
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
            child: Icon(
              doc.isPdf ? Icons.picture_as_pdf_outlined : Icons.image_outlined,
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
                  doc.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${doc.sizeText} • Uploaded',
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
            onPressed: onInfo,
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
          IconButton(
            icon: const Icon(
              Icons.close_rounded,
              size: 19,
              color: Color(0xFFDC2626),
            ),
            onPressed: onRemove,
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
    bool dashed = false,
  }) {
    final box = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 14.0),
        decoration: BoxDecoration(
          color: dashed ? const Color(0xFFFBFDFC) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12.0),
          border: dashed ? null : Border.all(color: const Color(0xFFCBD5E1)),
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
              child: Icon(
                dashed
                    ? Icons.upload_file_outlined
                    : Icons.file_upload_outlined,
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
                    style: TextStyle(
                      color: dashed
                          ? AppColors.brandGreenDark
                          : const Color(0xFF1E293B),
                      fontSize: 13,
                      fontWeight: dashed ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: dashed
                          ? AppColors.authTitleGold
                          : const Color(0xFF94A3B8),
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

    if (!dashed) return box;

    return CustomPaint(
      painter: _DashedBorderPainter(
        color: const Color(0xFFA7F3D0),
        strokeWidth: 1.3,
        radius: 12.0,
      ),
      child: box,
    );
  }
}

/// Formats Aadhaar input as "XXXX XXXX XXXX" (digits only, max 12).
class _AadhaarInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 12 ? digits.substring(0, 12) : digits;

    final buffer = StringBuffer();
    for (var i = 0; i < limited.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(limited[i]);
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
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
