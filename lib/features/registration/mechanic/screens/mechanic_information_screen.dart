// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/registration/mechanic/screens/mecani.register.dart'
    show MechanicRegistrationController;
import 'package:metkart_vendor/features/registration/mechanic/screens/mecanic.form.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

/// Step 3 of 5 : Service setup + owner details + location
class MechanicInformationScreen extends StatelessWidget {
  const MechanicInformationScreen({super.key});

  static final _digits10 = [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(10),
  ];

  @override
  Widget build(BuildContext context) {
    final c = MechanicRegistrationController.ensure();

    return MechStepScaffold(
      title: 'Mechanic Information',
      step: 3,
      children: [
        const Text(
          'Fill in basic details and location for your mechanic setup.',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontSize: 12.5,
            height: 1.35,
          ),
        ),
        AppSpacing.h16,

        // ---------------- Card 1 : Service setup ----------------
        MechCard(
          icon: Icons.miscellaneous_services_outlined,
          title: 'Service Setup',
          children: [
            const MechLabel('Product Category Selection*'),
            AppSpacing.h6,
            Obx(
              () => MechDropdown(
                value: c.selectedCategory.value,
                items: MechanicRegistrationController.categories,
                hint: 'Select Category',
                fill: const Color(0xFFF1F5F9),
                onChanged: (v) => c.selectedCategory.value = v,
              ),
            ),
            AppSpacing.h16,
            const MechLabel('Mechanic Name*'),
            const SizedBox(height: 2),
            const Text(
              'Matching to PAN / Aadhaar',
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
            ),
            AppSpacing.h6,
            MechTextField(
              controller: c.mechanicNameCtrl,
              hint: 'Enter mechanic / garage name',
              formatters: [LengthLimitingTextInputFormatter(120)],
            ),
          ],
        ),

        AppSpacing.h16,

        // ---------------- Card 2 : Owner details ----------------
        MechCard(
          icon: Icons.person_outline,
          title: 'Owner Details',
          trailingText: 'According to PAN / Aadhaar',
          children: [
            const MechLabel('Full Name*'),
            AppSpacing.h6,
            MechTextField(
              controller: c.ownerNameCtrl,
              hint: 'e.g. Ramesh Kumar',
              formatters: [LengthLimitingTextInputFormatter(120)],
            ),
            AppSpacing.h14,
            const MechLabel('Email Address*'),
            AppSpacing.h6,
            MechTextField(
              controller: c.emailCtrl,
              hint: 'example@email.com',
              keyboardType: TextInputType.emailAddress,
            ),
            AppSpacing.h14,
            const MechLabel('Mobile Number*'),
            AppSpacing.h6,
            _mobileRow(c),
            AppSpacing.h12,

            // WhatsApp updates
            Obx(
              () => MechCheckRow(
                title: 'Get mechanics updates via WhatsApp',
                checked: c.whatsAppUpdates.value,
                onTap: () => c.whatsAppUpdates.toggle(),
              ),
            ),

            AppSpacing.h8,
            const Divider(color: Color(0xFFF1F5F9), height: 1),
            AppSpacing.h14,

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
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MechRadio(
                    title: 'Same as owner mobile number',
                    selected: c.sameAsOwnerMobile.value,
                    onTap: () => c.sameAsOwnerMobile.value = true,
                  ),
                  AppSpacing.h8,
                  MechRadio(
                    title: 'Use a different contact number',
                    selected: !c.sameAsOwnerMobile.value,
                    onTap: () => c.sameAsOwnerMobile.value = false,
                  ),
                  if (!c.sameAsOwnerMobile.value) ...[
                    AppSpacing.h10,
                    MechTextField(
                      controller: c.altPhoneCtrl,
                      hint: 'Enter alternative 10 digit number',
                      keyboardType: TextInputType.phone,
                      formatters: _digits10,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ---------------- Card 3 : Location ----------------
        MechCard(
          icon: Icons.location_on_outlined,
          title: "ADD YOUR MECHANIC'S LOCATION FOR BOOKING",
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: TextField(
                controller: c.searchLocationCtrl,
                textInputAction: TextInputAction.search,
                onSubmitted: c.searchLocation,
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                decoration: const InputDecoration(
                  hintText: 'Search location...',
                  hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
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
            SizedBox(
              width: double.infinity,
              child: Obx(
                () => ElevatedButton.icon(
                  onPressed: c.isLocating.value ? null : c.useCurrentLocation,
                  icon: c.isLocating.value
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(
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
                    padding: const EdgeInsets.symmetric(vertical: 11.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      side: const BorderSide(color: Color(0xFFC8E6C9)),
                    ),
                  ),
                ),
              ),
            ),
            AppSpacing.h12,
            _mapPreview(c),
            AppSpacing.h14,
            const MechLabel('Shop No. / Building No. (Optional)'),
            AppSpacing.h6,
            MechTextField(
              controller: c.shopNoCtrl,
              hint: 'e.g. Workshop #12, Ground Floor',
            ),
            AppSpacing.h12,
            const MechLabel('Floor / Tower (Optional)'),
            AppSpacing.h6,
            MechTextField(
              controller: c.floorCtrl,
              hint: 'e.g. Auto Complex Block B',
            ),
            AppSpacing.h12,
            const MechLabel('Area / Sector / Locality*'),
            AppSpacing.h6,
            MechTextField(controller: c.areaCtrl, hint: 'Start typing area...'),
            AppSpacing.h12,
            const MechLabel('City*'),
            AppSpacing.h6,
            MechTextField(controller: c.cityCtrl, hint: 'Enter City'),
            AppSpacing.h12,
            const MechLabel('Add Any Nearby Landmark (Optional)'),
            AppSpacing.h6,
            MechTextField(
              controller: c.landmarkCtrl,
              hint: 'e.g. Near Shell Petrol Pump',
            ),
          ],
        ),

        AppSpacing.h24,

        Obx(
          () => MechPrimaryButton(
            label: 'PROCEED TO NEXT STEP',
            loading: c.isSavingDraft.value,
            onPressed: () {
              if (!c.validateInfo()) return;
              c.saveDraft(); // silent draft (PUT)
              Get.toNamed(AppRoutes.mechanicServiceMenu);
            },
          ),
        ),
      ],
    );
  }

  Widget _mobileRow(MechanicRegistrationController c) {
    return Container(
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
              border: Border(right: BorderSide(color: Color(0xFFE2E8F0))),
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
              controller: c.phoneCtrl,
              keyboardType: TextInputType.phone,
              inputFormatters: _digits10,
              style: const TextStyle(
                color: Color(0xFF1E293B),
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
              decoration: const InputDecoration(
                hintText: '10 digit number',
                hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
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
              onPressed: c.sendOtp,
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
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapPreview(MechanicRegistrationController c) {
    return Container(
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
              child: CustomPaint(painter: MapPreviewPainter()),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(
                  () => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 3.0,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.brandGreenDark,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Text(
                      c.latitude.value == null
                          ? 'Workshop Pin'
                          : '${c.latitude.value!.toStringAsFixed(4)}, ${c.longitude.value!.toStringAsFixed(4)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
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
    );
  }
}
