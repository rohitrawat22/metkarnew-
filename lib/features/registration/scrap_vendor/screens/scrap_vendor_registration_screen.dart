// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../controllers/scrap_vendor_controller.dart';
import '../widgets/scrap_header_bar.dart';

export '../controllers/scrap_vendor_controller.dart'
    show ScrapFacilityModel, ScrapBusinessTypeInfo;

/// Screen 1 in Figma: Scrap Vendor Registration & Facility Selection.
///
/// Features:
/// - Curved Green MetKart Header Bar with Logo & Taglines
/// - Required Documents for Scrap Vendor Card
/// - Facility Selection Options (Industrial Scrap Dealer Only, Commercial & Household Scrap Hub)
/// - "REGISTER NOW" Action Button per facility
class ScrapVendorRegistrationScreen extends StatefulWidget {
  final String? businessTypeId;

  const ScrapVendorRegistrationScreen({super.key, this.businessTypeId});

  @override
  State<ScrapVendorRegistrationScreen> createState() =>
      _ScrapVendorRegistrationScreenState();
}

class _ScrapVendorRegistrationScreenState
    extends State<ScrapVendorRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ScrapVendorController _controller;
  late final String _businessTypeId;

  static const List<String> _requiredDocuments = [
    'Owner PAN Card & Aadhaar Card*',
    'Scrap Merchant Permit / PCB NOC*',
    'GST Registration (If Applicable)',
    'Yard / Storage Facility Photos',
    'Bank Account Details',
  ];

  @override
  void initState() {
    super.initState();
    _controller = ScrapVendorController.ensure();

    final args = Get.arguments;
    _businessTypeId = widget.businessTypeId ??
        (args is Map ? args['businessTypeId']?.toString() : null) ??
        _controller.businessTypeId.value;

    if (_businessTypeId.isNotEmpty) {
      _controller.businessTypeId.value = _businessTypeId;
    }
    if (args is Map && args['businessTypeName'] != null) {
      _controller.businessTypeName.value =
          args['businessTypeName'].toString();
    }

    _controller.fetchFacilityTypes(
      overrideBusinessTypeId: _businessTypeId,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  IconData _iconForFacility(ScrapFacilityModel type) {
    final key = type.key;
    if (key.contains('industrial')) {
      return Icons.factory_outlined;
    }
    return Icons.warehouse_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: SingleChildScrollView(
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. CURVED GREEN METKART HEADER BAR (Matching Figma)
              const ScrapHeaderBar(showBack: true),

              AppSpacing.h16,

              // 2. REQUIRED DOCUMENTS FOR SCRAP VENDOR CARD
              _buildRequiredDocumentsCard(),

              AppSpacing.h24,

              // 3. SECTION TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'SELECT THE FACILITY TYPE YOU WANT TO REGISTER FOR',
                  style: TextStyle(
                    color: Color(0xFF475569),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              AppSpacing.h14,

              // 4. DYNAMIC FACILITY TYPES (Industrial Scrap Dealer, Commercial Scrap Hub, etc.)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Obx(() {
                  final loading = _controller.isLoadingFacilities.value;
                  final facilities = _controller.facilityTypes;
                  final selectedId = _controller.selectedFacility.value?.id;

                  if (loading && facilities.isEmpty) {
                    return const SizedBox(
                      width: double.infinity,
                      height: 180,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.brandGreenDark,
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: facilities.map((facility) {
                      final isSelected = selectedId == facility.id;
                      return _buildFacilityCard(facility, isSelected);
                    }).toList(),
                  );
                }),
              ),

              AppSpacing.h32,
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // REQUIRED DOCUMENTS CARD
  // ===========================================================================

  Widget _buildRequiredDocumentsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: const Color(0xFFE2E8F0)),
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
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFEF3C7),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.description_outlined,
                      color: AppColors.authTitleGold,
                      size: 18,
                    ),
                  ),
                ),
                AppSpacing.w10,
                const Text(
                  'Required Documents for\nScrap Vendor',
                  style: TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 15.0,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
            AppSpacing.h14,
            ..._requiredDocuments.map(
              (doc) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Row(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8F5E9),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.check,
                          size: 12,
                          color: AppColors.brandGreenDark,
                        ),
                      ),
                    ),
                    AppSpacing.w10,
                    Expanded(
                      child: Text(
                        doc,
                        style: TextStyle(
                          color: doc.contains('*')
                              ? const Color(0xFF334155)
                              : const Color(0xFF64748B),
                          fontSize: 12.5,
                          fontWeight: doc.contains('*')
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // FACILITY CARD (Matching Figma Screen 1)
  // ===========================================================================

  Widget _buildFacilityCard(ScrapFacilityModel option, bool isSelected) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 22.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: isSelected
              ? AppColors.brandGreenDark
              : const Color(0xFFE2E8F0),
          width: isSelected ? 1.6 : 1.0,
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F8F5),
              borderRadius: BorderRadius.circular(14.0),
            ),
            child: Center(
              child: Icon(
                _iconForFacility(option),
                color: AppColors.brandGreenDark,
                size: 26,
              ),
            ),
          ),
          AppSpacing.h14,
          Text(
            option.displayName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 14.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
          if (option.displaySubtitle.isNotEmpty) ...[
            AppSpacing.h6,
            Text(
              option.displaySubtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 11.5,
              ),
            ),
          ],
          AppSpacing.h16,
          SizedBox(
            width: 200,
            height: 42,
            child: OutlinedButton(
              onPressed: () => _controller.registerNow(option),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.brandGreenDark,
                side: const BorderSide(
                  color: AppColors.brandGreenDark,
                  width: 1.4,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22.0),
                ),
              ),
              child: const Text(
                'REGISTER NOW',
                style: TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
