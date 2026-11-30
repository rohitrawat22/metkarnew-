import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// get and dio both export FormData / MultipartFile / Response -> hide get's
import 'package:get/get.dart' hide FormData, MultipartFile, Response;
import 'package:metkart_vendor/core/constants/app_spacing.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';
import 'package:metkart_vendor/features/api/dio.errro.dart'; // AppDioErrorHandler
import 'package:metkart_vendor/features/api/dioclient2.dart';
import 'package:metkart_vendor/features/api/toast.dart'; // AppToast
import 'package:metkart_vendor/features/registration/shopkeeper/screens/shopkeeper_delivery_menu_screen.dart'
    show ShopkeeperDeliveryMenuModel;
import 'package:metkart_vendor/features/registration/shopkeeper/screens/shopkeeper_documents_screen.dart'
    show ShopkeeperDocumentsModel;
import 'package:metkart_vendor/features/registration/shopkeeper/screens/shopkeeper_profile_location_screen.dart'
    show ShopProfileLocationModel;

import '../../../../routes/app_routes.dart';

// TODO: adjust these three paths (models from the previous steps)
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

// =============================================================================
// MODELS (every field is nullable so nothing can crash)
// =============================================================================

/// Passbook / cancelled cheque picked from the device.
class PickedBankFile {
  final String? path;
  final String? name;
  final int? sizeBytes;

  const PickedBankFile({this.path, this.name, this.sizeBytes});

  String get displayName => name ?? 'document';
  bool get isPdf => displayName.toLowerCase().endsWith('.pdf');

  String get sizeText {
    final b = sizeBytes ?? 0;
    if (b >= 1024 * 1024) return '${(b / (1024 * 1024)).toStringAsFixed(1)} MB';
    if (b >= 1024) return '${(b / 1024).toStringAsFixed(0)} KB';
    return '$b B';
  }
}

/// Bank details returned by the IFSC lookup.
class IfscInfo {
  final String? bank;
  final String? branch;
  final String? city;

  const IfscInfo({this.bank, this.branch, this.city});

  factory IfscInfo.fromJson(Map<String, dynamic> json) {
    String? s(dynamic v) {
      final t = v?.toString().trim();
      return (t == null || t.isEmpty) ? null : t;
    }

    return IfscInfo(
      bank: s(json['BANK']),
      branch: s(json['BRANCH']),
      city: s(json['CITY']),
    );
  }

  /// "State Bank of India • Connaught Place"
  String get label {
    final parts = [bank, branch].whereType<String>().toList();
    return parts.isEmpty ? 'Valid IFSC' : parts.join(' • ');
  }
}

/// All values collected on the "Banking" screen (Step 5).
class ShopkeeperBankingModel {
  final String? accountNumber;
  final String? ifscCode;
  final String? accountType; // "Savings A/C" | "Current A/C"
  final String? bankName;
  final String? branchName;
  final String? chequeFilePath;
  final String? upiId;

  const ShopkeeperBankingModel({
    this.accountNumber,
    this.ifscCode,
    this.accountType,
    this.bankName,
    this.branchName,
    this.chequeFilePath,
    this.upiId,
  });

  /// "Savings A/C" -> "Savings", "Current A/C" -> "Current" (API format)
  String? get accountTypeApi {
    final t = accountType;
    if (t == null) return null;
    return t.replaceAll('A/C', '').trim();
  }

  Map<String, dynamic> toJson() => {
    'accountNumber': accountNumber,
    'ifscCode': ifscCode,
    'accountType': accountType,
    'bankName': bankName,
    'branchName': branchName,
    'chequeFilePath': chequeFilePath,
    'upiId': upiId,
  };
}

// =============================================================================
// CONTROLLER
// =============================================================================

class ShopkeeperBankingController extends GetxController {
  /// POST /api/vendor/onboarding/{onboardingType}/submit  (multipart/form-data)
  /// Change this if your backend uses a different type name. It can also be
  /// passed in Get.arguments['onboardingType'].
  static const String defaultOnboardingType = 'shopkeeper';

  static const int maxFileBytes = 5 * 1024 * 1024; // 5 MB
  static final RegExp _ifscRegex = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
  static final RegExp _upiRegex = RegExp(
    r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$',
  );

  final DioClient _dioClient = DioClient();

  // ---- Bank account ----
  final TextEditingController bankAccountController = TextEditingController();
  final TextEditingController confirmAccountController =
      TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final RxString accountType = 'Savings A/C'.obs;
  final RxBool obscureAccount = true.obs;

  // Mirrors of the text fields so the UI can react (mismatch / UPI badge)
  final RxString account = ''.obs;
  final RxString confirmAccount = ''.obs;
  final RxString upiText = ''.obs;

  // ---- IFSC lookup ----
  final Rxn<IfscInfo> ifscInfo = Rxn<IfscInfo>();
  final RxBool isIfscLoading = false.obs;
  final RxString ifscError = ''.obs;
  String _lastLookedUp = '';

  // ---- Passbook / cheque ----
  final Rxn<PickedBankFile> chequeFile = Rxn<PickedBankFile>();

  // ---- UPI ----
  final TextEditingController upiController = TextEditingController();

  // ---- Submit ----
  final RxBool isSubmitting = false.obs;

  bool get isAccountMatched =>
      confirmAccount.value.isEmpty || account.value == confirmAccount.value;

  bool get isUpiValid => _upiRegex.hasMatch(upiText.value.trim());

  @override
  void onInit() {
    super.onInit();
    bankAccountController.addListener(
      () => account.value = bankAccountController.text.trim(),
    );
    confirmAccountController.addListener(
      () => confirmAccount.value = confirmAccountController.text.trim(),
    );
    upiController.addListener(() => upiText.value = upiController.text.trim());
    ifscController.addListener(_onIfscChanged);
  }

  @override
  void onClose() {
    bankAccountController.dispose();
    confirmAccountController.dispose();
    ifscController.dispose();
    upiController.dispose();
    super.onClose();
  }

  void _notify(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  void toggleObscure() => obscureAccount.value = !obscureAccount.value;

  void setAccountType(String? v) {
    if (v != null) accountType.value = v;
  }

  // ---------------------------------------------------------------------------
  // IFSC lookup (public API: https://ifsc.razorpay.com/{IFSC})
  // ---------------------------------------------------------------------------
  void _onIfscChanged() {
    final code = ifscController.text.trim().toUpperCase();

    if (code.length != 11 || !_ifscRegex.hasMatch(code)) {
      _lastLookedUp = '';
      ifscInfo.value = null;
      ifscError.value = code.length == 11 ? 'Invalid IFSC code format.' : '';
      return;
    }
    if (code == _lastLookedUp) return;
    _lastLookedUp = code;
    _lookupIfsc(code);
  }

  Future<void> _lookupIfsc(String code) async {
    try {
      isIfscLoading.value = true;
      ifscError.value = '';
      ifscInfo.value = null;

      final dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      final res = await dio.get('https://ifsc.razorpay.com/$code');

      // Ignore the answer if the user already changed the code
      if (ifscController.text.trim().toUpperCase() != code) return;

      final data = res.data;
      if (data is Map) {
        ifscInfo.value = IfscInfo.fromJson(Map<String, dynamic>.from(data));
      } else {
        ifscError.value = 'Could not verify IFSC code.';
      }
    } on DioException catch (e) {
      if (ifscController.text.trim().toUpperCase() != code) return;
      ifscError.value = e.response?.statusCode == 404
          ? 'IFSC code not found.'
          : 'Could not verify IFSC (check your connection).';
    } catch (_) {
      ifscError.value = 'Could not verify IFSC code.';
    } finally {
      isIfscLoading.value = false;
    }
  }

  // ---------------------------------------------------------------------------
  // Passbook / cancelled cheque upload (PDF / PNG / JPG up to 5 MB)
  // ---------------------------------------------------------------------------
  Future<void> pickCheque() async {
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

      chequeFile.value = PickedBankFile(
        path: path,
        name: file.name,
        sizeBytes: size,
      );
    } catch (e) {
      _notify('Error', 'Could not pick the file. Please try again.');
    }
  }

  void removeCheque() => chequeFile.value = null;

  // ---------------------------------------------------------------------------
  // Validation
  // ---------------------------------------------------------------------------
  bool validate() {
    final acc = account.value;
    if (!RegExp(r'^[0-9]{9,18}$').hasMatch(acc)) {
      _notify(
        'Account Number',
        'Enter a valid bank account number (9-18 digits).',
      );
      return false;
    }
    if (confirmAccount.value.isEmpty || acc != confirmAccount.value) {
      _notify('Account Number', 'Account numbers do not match.');
      return false;
    }
    final ifsc = ifscController.text.trim().toUpperCase();
    if (!_ifscRegex.hasMatch(ifsc)) {
      _notify('IFSC Code', 'Enter a valid 11-character IFSC code.');
      return false;
    }
    if (ifscInfo.value == null && ifscError.value.isNotEmpty) {
      _notify('IFSC Code', ifscError.value);
      return false;
    }
    if (chequeFile.value == null) {
      _notify(
        'Passbook / Cheque',
        'Please upload your passbook or cancelled cheque.',
      );
      return false;
    }
    if (!isUpiValid) {
      _notify('UPI ID', 'Enter a valid UPI ID (e.g. mobile@upi).');
      return false;
    }
    return true;
  }

  ShopkeeperBankingModel buildModel() {
    return ShopkeeperBankingModel(
      accountNumber: account.value.isEmpty ? null : account.value,
      ifscCode: ifscController.text.trim().toUpperCase(),
      accountType: accountType.value,
      bankName: ifscInfo.value?.bank,
      branchName: ifscInfo.value?.branch,
      chequeFilePath: chequeFile.value?.path,
      upiId: upiText.value.isEmpty ? null : upiText.value,
    );
  }

  // ---------------------------------------------------------------------------
  // Final submit -> POST /api/vendor/onboarding/{type}/submit (multipart)
  // ---------------------------------------------------------------------------
  String _fileName(String path) => path.split(Platform.pathSeparator).last;

  /// vendorId of the logged-in vendor.
  /// TODO: read it from your stored login/session, e.g.
  ///   GetStorage().read('vendorId')  or  your AuthController.
  String? _vendorId(Map<String, dynamic> args) {
    final v = args['vendorId']?.toString();
    return (v == null || v.isEmpty) ? null : v;
  }

  Future<FormData> _buildFormData(
    Map<String, dynamic> args,
    ShopkeeperBankingModel banking,
  ) async {
    final profile = args['profile'] is ShopProfileLocationModel
        ? args['profile'] as ShopProfileLocationModel
        : null;
    final delivery = args['deliveryMenu'] is ShopkeeperDeliveryMenuModel
        ? args['deliveryMenu'] as ShopkeeperDeliveryMenuModel
        : null;
    final docs = args['documents'] is ShopkeeperDocumentsModel
        ? args['documents'] as ShopkeeperDocumentsModel
        : null;

    final form = FormData();

    // Text field: sirf tab add hoga jab value ho
    void field(String key, dynamic value) {
      if (value == null) return;
      final s = value.toString().trim();
      if (s.isEmpty) return;
      form.fields.add(MapEntry(key, s));
    }

    // File field: sirf tab add hoga jab file exist kare
    Future<void> file(String key, String? path) async {
      if (path == null || path.isEmpty) return;
      if (!await File(path).exists()) return;
      form.files.add(
        MapEntry(
          key,
          await MultipartFile.fromFile(path, filename: _fileName(path)),
        ),
      );
    }

    final gstOn = docs?.gstRegistered ?? false;
    final tradeOn = docs?.tradeLicensePresent ?? false;

    // ===== STATIC TEST DATA (baad mein real values se replace karna) =====
    const staticEmail = 'vendor.test@gmail.com'; // profile?.email
    const staticPan = 'ABCDE1234F'; // docs?.panNumber
    const staticTradeLicenseNo = 'TL-12345'; // docs?.tradeLicenseNumber
    // =====================================================================

    // ---------- 1. COMMON FIELDS ----------
    // vendorId: bhejna nahi hai, backend token se auto-fill karta hai
    field('businessTypeId', args['businessTypeId']); // REQUIRED
    field('shopTypeId', args['shopTypeId']); // REQUIRED
    field('categoryId', profile?.productCategoryId); // REQUIRED
    field('productCategoryId', profile?.productCategoryId); // optional
    // field('productCategory', profile?.productCategoryName); // optional (display name)

    field('ownerFullName', profile?.ownerName); // REQUIRED
    field('email', staticEmail); // REQUIRED (static)
    field(
      'mobileNumber',
      profile?.mobile == null ? null : '+91 ${profile!.mobile}',
    ); // REQUIRED
    field('whatsappUpdates', 'true'); // optional
    field('primaryContactSameAsOwner', 'true'); // optional

    // ---------- 2. LOCATION ----------
    field('area', profile?.area); // REQUIRED
    field('city', profile?.city); // REQUIRED
    // Agar aapke profile model mein ye fields hain toh uncomment karo:
    // field('shopNo', profile?.shopNo);
    // field('floor', profile?.floor);
    // field('state', profile?.state);
    // field('pincode', profile?.pincode);
    // field('nearbyLandmark', profile?.landmark);
    // field('latitude', profile?.latitude);
    // field('longitude', profile?.longitude);

    // ---------- 3. SHOPKEEPER SPECIFIC ----------
    field('shopkeeperName', profile?.shopName); // REQUIRED

    // ---------- 4. PAN ----------
    field('panNumber', staticPan); // REQUIRED (static)
    field('panFullName', docs?.panName); // REQUIRED

    // ---------- 5. GST ----------
    field('gstRegistered', gstOn); // REQUIRED -> "true" / "false"
    if (gstOn) {
      // teeno required hain jab gstRegistered=true
      field('gstNumber', docs?.gstNumber);
      field('gstFullName', docs?.gstLegalName);
      field('registeredBusinessAddress', docs?.gstAddress);
    }

    // ---------- 6. TRADE LICENSE ----------
    // gstRegistered=false ho toh number (ya file) required hai
    if (!gstOn || tradeOn) {
      field('tradeLicenseNumber', staticTradeLicenseNo); // static
    }

    // ---------- 7. BANK ----------
    field('bankAccountNumber', banking.accountNumber); // REQUIRED
    field('bankAccountNumberConfirm', banking.accountNumber); // REQUIRED
    field('ifscCode', banking.ifscCode); // REQUIRED
    field('accountType', banking.accountType); // "Savings A/C" / "Current A/C"

    // ---------- 8. TERMS ----------
    field('termsAccepted', 'true'); // optional

    // NOTE: upiId, bankName, branchName backend whitelist mein nahi hain.
    // Inhe bhejoge toh "Unsupported shopkeeper fields" error aayega.

    // ---------- FILES ----------
    await file('panCard', docs?.panFilePath); // REQUIRED
    await file('aadhaarCard', docs?.aadhaarFilePath); // REQUIRED
    await file('storefrontPhotos', delivery?.storefrontImagePath); // REQUIRED
    if (gstOn) {
      await file('gstCertificate', docs?.gstFilePath); // REQUIRED if GST on
    }
    if (tradeOn) {
      await file('tradeLicense', docs?.tradeLicenseFilePath); // optional
    }
    await file(
      'cancelledCheque',
      banking.chequeFilePath,
    ); // optional bank proof

    return form;
  }

  Future<void> submit() async {
    if (isSubmitting.value) return;
    if (!validate()) return;

    try {
      isSubmitting.value = true;

      final args = Get.arguments is Map
          ? Map<String, dynamic>.from(Get.arguments as Map)
          : <String, dynamic>{};

      final type = args['onboardingType']?.toString() ?? defaultOnboardingType;
      final form = await _buildFormData(args, buildModel());

      final res = await _dioClient.post(
        '/api/vendor/onboarding/$type/submit',
        data: form,
      );

      final msg = res.data is Map ? res.data['message']?.toString() : null;

      if (res.statusCode == 200 || res.statusCode == 201) {
        AppToast.success(msg ?? 'Registration submitted successfully.');
        Get.offAllNamed(AppRoutes.shopkeeperSuccess);
      } else {
        throw Exception(msg ?? 'Registration failed.');
      }
    } on DioException catch (e) {
      AppToast.failed(AppDioErrorHandler.getErrorMessage(e));
    } catch (e) {
      AppToast.failed(e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  void _debugPrintForm(String type, FormData form) {
    if (!kDebugMode) return;

    final fields = <String, dynamic>{};
    for (final f in form.fields) {
      fields[f.key] = f.value;
    }

    final files = form.files.map((f) {
      return {
        'key': f.key,
        'filename': f.value.filename,
        'size': f.value.length,
        'contentType': f.value.contentType?.toString(),
      };
    }).toList();

    final pretty = const JsonEncoder.withIndent('  ').convert({
      'url': '/api/vendor/onboarding/$type/submit',
      'fields': fields,
      'files': files,
    });

    debugPrint('========== ONBOARDING FORM DATA ==========');
    for (final line in pretty.split('\n')) {
      debugPrint(line);
    }
    debugPrint('==========================================');
  }
}

/// Step 5 of 5 (last step): Bank Account Details, Passbook & Cancelled Cheque,
/// and UPI Details. Submitting here sends the whole registration.
class ShopkeeperBankingScreen extends StatefulWidget {
  const ShopkeeperBankingScreen({super.key});

  @override
  State<ShopkeeperBankingScreen> createState() =>
      _ShopkeeperBankingScreenState();
}

class _ShopkeeperBankingScreenState extends State<ShopkeeperBankingScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ShopkeeperBankingController _c;

  @override
  void initState() {
    super.initState();
    _c = Get.put(ShopkeeperBankingController());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (Get.isRegistered<ShopkeeperBankingController>()) {
      Get.delete<ShopkeeperBankingController>();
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

                  // Step Progress Line (Step 5 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 5,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Enter banking & settlement details for earnings deposit',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildBankCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildChequeCard(),
                  ),

                  AppSpacing.h16,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildUpiCard(),
                  ),

                  AppSpacing.h16,

                  // NOTE BANNER
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: const Color(0xFFE8DCBE)),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            size: 18,
                            color: AppColors.brandGreenDark,
                          ),
                          AppSpacing.w10,
                          Expanded(
                            child: Text(
                              'Click button to verify bank account details are correct',
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h20,

                  // ACTION BUTTON: VERIFY & PROCEED TO NEXT
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: _c.isSubmitting.value ? null : _c.submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brandGreenDark,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: AppColors.brandGreenDark
                                .withValues(alpha: 0.6),
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                          ),
                          child: _c.isSubmitting.value
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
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
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. SHOPKEEPER ONBOARDING APP BAR (Step 5 of 5)
            const ShopkeeperHeaderBar(currentStep: 5, totalSteps: 5),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 1: BANK ACCOUNT DETAILS
  // ---------------------------------------------------------------------------
  Widget _buildBankCard() {
    return _buildSectionCard(
      icon: Icons.account_balance_outlined,
      title: 'BANK ACCOUNT DETAILS',
      subtitle: 'This is where MetKart will deposit your earnings.',
      children: [
        _buildFieldLabel('Bank Account Number*'),
        AppSpacing.h6,
        Obx(
          () => _buildTextInput(
            controller: _c.bankAccountController,
            hint: 'Enter account number',
            keyboardType: TextInputType.number,
            obscureText: _c.obscureAccount.value,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(18),
            ],
            suffixIcon: IconButton(
              icon: Icon(
                _c.obscureAccount.value
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20,
                color: const Color(0xFF64748B),
              ),
              onPressed: _c.toggleObscure,
            ),
          ),
        ),
        AppSpacing.h14,
        _buildFieldLabel('Re-enter Bank Account Number*'),
        AppSpacing.h6,
        Obx(
          () => _buildTextInput(
            controller: _c.confirmAccountController,
            hint: 'Re-enter account number',
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(18),
            ],
            borderColor: _c.isAccountMatched ? null : const Color(0xFFEF4444),
          ),
        ),
        Obx(() {
          if (_c.isAccountMatched) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 6.0,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(6.0),
              ),
              child: const Row(
                children: [
                  Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 16),
                  AppSpacing.w6,
                  Text(
                    'Account Number Mismatch',
                    style: TextStyle(
                      color: Color(0xFFB91C1C),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        AppSpacing.h14,
        _buildFieldLabel('Enter IFSC Code*'),
        AppSpacing.h6,
        Obx(() {
          Widget? suffix;
          if (_c.isIfscLoading.value) {
            suffix = const Padding(
              padding: EdgeInsets.all(14.0),
              child: SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.brandGreenDark,
                ),
              ),
            );
          } else if (_c.ifscInfo.value != null) {
            suffix = const Icon(
              Icons.check_circle_outline,
              color: AppColors.brandGreenDark,
              size: 20,
            );
          }

          return _buildTextInput(
            controller: _c.ifscController,
            hint: 'SBIN0001234',
            textCapitalization: TextCapitalization.characters,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
              LengthLimitingTextInputFormatter(11),
            ],
            suffixIcon: suffix,
            borderColor: _c.ifscError.value.isNotEmpty
                ? const Color(0xFFEF4444)
                : null,
          );
        }),
        Obx(() {
          final info = _c.ifscInfo.value;
          final error = _c.ifscError.value;

          if (info != null) {
            return Padding(
              padding: const EdgeInsets.only(top: 4.0, left: 4.0),
              child: Text(
                info.label,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }
          if (error.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.only(top: 4.0, left: 4.0),
              child: Text(
                error,
                style: const TextStyle(
                  color: Color(0xFFB91C1C),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
        AppSpacing.h14,
        _buildFieldLabel('Account Type*'),
        AppSpacing.h6,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          child: Obx(
            () => DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _c.accountType.value,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF64748B),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Savings A/C',
                    child: Text(
                      'Savings A/C',
                      style: TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: 'Current A/C',
                    child: Text(
                      'Current A/C',
                      style: TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
                onChanged: _c.setAccountType,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 2: PASSBOOK & CANCEL CHEQUE DETAILS
  // ---------------------------------------------------------------------------
  Widget _buildChequeCard() {
    return _buildSectionCard(
      icon: Icons.description_outlined,
      title: 'PASSBOOK & CANCEL CHEQUE DETAILS',
      subtitle: 'Upload a clear copy of your bank passbook (front page) or cancelled cheque showing account number, name, and IFSC code.',
      children: [
        _buildFieldLabel('Upload Passbook / Cancelled Cheque*'),
        AppSpacing.h8,
        Obx(() {
          final doc = _c.chequeFile.value;
          if (doc == null) {
            return _buildUploadBox(
              title: 'Tap to upload Passbook / Cancelled Cheque',
              subtitle: 'PDF, JPEG, PNG (under 5 MB)',
              onTap: _c.pickCheque,
            );
          }
          return _buildUploadedCard(doc);
        }),
        AppSpacing.h4,
        const Padding(
          padding: EdgeInsets.only(left: 4.0),
          child: Text(
            'Accepted formats: PDF, JPEG, PNG (under 5 MB)',
            style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadedCard(PickedBankFile doc) {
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
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(
              doc.isPdf ? Icons.picture_as_pdf_outlined : Icons.check,
              color: AppColors.brandGreenDark,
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
          GestureDetector(
            onTap: _c.pickCheque,
            child: const Row(
              children: [
                Icon(
                  Icons.refresh_rounded,
                  size: 16,
                  color: AppColors.brandGreenDark,
                ),
                AppSpacing.w4,
                Text(
                  'Re-upload',
                  style: TextStyle(
                    color: AppColors.brandGreenDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.w6,
          IconButton(
            icon: const Icon(
              Icons.close_rounded,
              size: 19,
              color: Color(0xFFDC2626),
            ),
            onPressed: _c.removeCheque,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CARD 3: UPI DETAILS
  // ---------------------------------------------------------------------------
  Widget _buildUpiCard() {
    return _buildSectionCard(
      icon: Icons.qr_code_2_rounded,
      title: 'UPI DETAILS',
      subtitle: 'Add your UPI ID (VPA) for fast daily settlement and direct payment credit.',
      children: [
        _buildFieldLabel('Enter UPI ID / VPA*'),
        AppSpacing.h6,
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _c.upiController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'e.g. mobile@upi',
                    hintStyle: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 13.5,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 13.0,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              // "Valid" badge appears once the UPI ID format is correct
              Obx(() {
                if (!_c.isUpiValid) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 6.0,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(color: const Color(0xFFA7F3D0)),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 15,
                          color: AppColors.brandGreenDark,
                        ),
                        AppSpacing.w4,
                        Text(
                          'Valid',
                          style: TextStyle(
                            color: AppColors.brandGreenDark,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        AppSpacing.h12,
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 6,
          runSpacing: 6,
          children: [
            const Text(
              'Supported: ',
              style: TextStyle(
                color: Color(0xFF92400E),
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            _buildAppBadge('Google Pay'),
            _buildAppBadge('PhonePe'),
            _buildAppBadge('Paytm'),
            _buildAppBadge('BHIM'),
          ],
        ),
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
    bool obscureText = false,
    Widget? suffixIcon,
    Color? borderColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: borderColor ?? const Color(0xFFCBD5E1)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        obscureText: obscureText,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 13.0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildAppBadge(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 3.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(6.0),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Text(
        name,
        style: const TextStyle(
          color: Color(0xFF92400E),
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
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
          border: Border.all(color: const Color(0xFFCBD5E1)),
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
