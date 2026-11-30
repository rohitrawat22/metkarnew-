// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/registration/mechanic/screens/mecani.register.dart';
import 'package:metkart_vendor/features/registration/mechanic/screens/mecanic.form.dart'
    show
        MechStepScaffold,
        MechCard,
        MechLabel,
        MechCheckRow,
        MechUploadBox,
        MechDropdown,
        MechRadio,
        MechPrimaryButton;

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

/// Step 4 of 5 : Services, menu uploads, timing, device type
class MechanicServiceMenuScreen extends StatelessWidget {
  const MechanicServiceMenuScreen({super.key});

  static const _cardTitle = Color(0xFF334155);

  @override
  Widget build(BuildContext context) {
    final c = MechanicRegistrationController.ensure();

    return MechStepScaffold(
      title: 'Service Menu & Operations',
      step: 4,
      children: [
        // ---------------- Card 1 : services + supported vehicles ----------------
        MechCard(
          title: 'SELECT SPECIFIC SERVICES OFFERED',
          titleColor: _cardTitle,
          children: [
            Obx(
              () => Column(
                children: MechanicRegistrationController.serviceOptions
                    .map(
                      (s) => MechCheckRow(
                        title: s,
                        checked: c.selectedServices.contains(s),
                        onTap: () => c.toggleInSet(c.selectedServices, s),
                      ),
                    )
                    .toList(),
              ),
            ),
            AppSpacing.h8,
            const Divider(color: Color(0xFFF1F5F9), height: 1),
            AppSpacing.h10,
            const MechLabel('Supported Vehicles'),
            Obx(
              () => Padding(
                padding: const EdgeInsets.only(left: 6.0),
                child: Column(
                  children: MechanicRegistrationController.vehicleOptions
                      .map(
                        (v) => MechCheckRow(
                          title: v,
                          isSub: true,
                          checked: c.selectedVehicles.contains(v),
                          onTap: () => c.toggleInSet(c.selectedVehicles, v),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ---------------- Card 2 : menu & workshop photos ----------------
        MechCard(
          title: 'SERVICE MENU & WORKSHOP PHOTOS',
          titleColor: _cardTitle,
          children: [
            Obx(
              () => MechUploadBox(
                icon: Icons.image_outlined,
                title: 'Service Menu Image (Optional)',
                emptyHint: 'JPEG, PNG, WEBP or PDF - Max 5MB',
                fileName: c.menuCardFileName.value.isNotEmpty &&
                        c.menuCardPath.value != null
                    ? c.menuCardFileName.value
                    : c.menuImage.value?.name,
                filePath: c.menuCardPath.value,
                onPick: () async {
                  final source = await c.showImageSourceSheet(context);
                  if (source != null) {
                    await c.pickMenuCardWithSource(source);
                  }
                },
                onClear: c.menuCardPath.value != null
                    ? () {
                        c.menuCardPath.value = null;
                        c.menuImage.value = null;
                      }
                    : null,
              ),
            ),
            AppSpacing.h10,
            Obx(
              () => MechUploadBox(
                icon: Icons.table_chart_outlined,
                title: 'Upload Spreadsheet (CSV or Excel)',
                emptyHint: 'For bulk menu upload (.csv / .xls / .xlsx)',
                fileName: c.menuSpreadsheetFileName.value.isNotEmpty &&
                        c.menuSpreadsheetPath.value != null
                    ? c.menuSpreadsheetFileName.value
                    : c.menuSheet.value?.name,
                filePath: c.menuSpreadsheetPath.value,
                onPick: c.pickSpreadsheet,
                onClear: c.menuSpreadsheetPath.value != null
                    ? () {
                        c.menuSpreadsheetPath.value = null;
                        c.menuSheet.value = null;
                      }
                    : null,
              ),
            ),
            AppSpacing.h10,
            Obx(
              () => MechUploadBox(
                icon: Icons.camera_alt_outlined,
                title: 'Workshop Front Photo*',
                emptyHint: 'Mechanic facility workshop image (Max 5MB)',
                fileName: c.workshopFrontFileName.value.isNotEmpty &&
                        c.workshopFrontPath.value != null
                    ? c.workshopFrontFileName.value
                    : c.workshopFront.value?.name,
                filePath: c.workshopFrontPath.value,
                onPick: () async {
                  final source = await c.showImageSourceSheet(context);
                  if (source != null) {
                    await c.pickWorkshopFrontWithSource(source);
                  }
                },
                onClear: c.workshopFrontPath.value != null
                    ? () {
                        c.workshopFrontPath.value = null;
                        c.workshopFront.value = null;
                      }
                    : null,
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ---------------- Card 3 : timing ----------------
        MechCard(
          title: 'MECHANIC SERVICES TIMING',
          titleColor: _cardTitle,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MechLabel('Open Time'),
                      AppSpacing.h6,
                      Obx(
                        () => MechDropdown(
                          value: c.openTime.value,
                          items: MechanicRegistrationController.openTimeOptions,
                          onChanged: (v) {
                            if (v != null) c.openTime.value = v;
                          },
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
                      const MechLabel('Close Time'),
                      AppSpacing.h6,
                      Obx(
                        () => MechDropdown(
                          value: c.closeTime.value,
                          items:
                              MechanicRegistrationController.closeTimeOptions,
                          onChanged: (v) {
                            if (v != null) c.closeTime.value = v;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AppSpacing.h16,
            const MechLabel('Week Open Days*'),
            AppSpacing.h8,
            Obx(
              () => Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ...List.generate(7, (i) {
                    final sel = c.selectedDays.contains(i);
                    return GestureDetector(
                      onTap: () => c.toggleInSet(c.selectedDays, i),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: sel ? AppColors.brandGreenDark : Colors.white,
                          border: Border.all(
                            color: sel
                                ? AppColors.brandGreenDark
                                : const Color(0xFFCBD5E1),
                            width: 1.2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            MechanicRegistrationController.dayLabels[i],
                            style: TextStyle(
                              color: sel
                                  ? Colors.white
                                  : const Color(0xFF475569),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  GestureDetector(
                    onTap: c.toggleAllDays,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 7.0,
                      ),
                      decoration: BoxDecoration(
                        color: c.selectedDays.length == 7
                            ? AppColors.brandGreenDark
                            : const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: c.selectedDays.length == 7
                              ? AppColors.brandGreenDark
                              : const Color(0xFFC8E6C9),
                        ),
                      ),
                      child: Text(
                        'All Days',
                        style: TextStyle(
                          color: c.selectedDays.length == 7
                              ? Colors.white
                              : AppColors.brandGreenDark,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ---------------- Card 4 : device type ----------------
        MechCard(
          title: 'DEVICE TYPE FOR ONLINE ORDERS',
          titleColor: _cardTitle,
          children: [
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MechRadio(
                    title: 'MetKart Mechanic Partner App',
                    selected: c.deviceType.value == 0,
                    onTap: () => c.deviceType.value = 0,
                  ),
                  AppSpacing.h8,
                  MechRadio(
                    title: 'MetKart Mechanic Partner Dashboard (Coming Soon)',
                    selected: c.deviceType.value == 1,
                    disabledLook: true,
                    onTap: () => c.toast(
                      'Coming Soon',
                      'Dashboard option will be available soon.',
                    ),
                  ),
                  AppSpacing.h8,
                  MechRadio(
                    title: 'Point of Sale System (POS) (Coming Soon)',
                    selected: c.deviceType.value == 2,
                    disabledLook: true,
                    onTap: () => c.toast(
                      'Coming Soon',
                      'POS option will be available soon.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        AppSpacing.h24,

        Obx(
          () => MechPrimaryButton(
            label: 'PROCEED TO DOCUMENTS',
            loading: c.isSavingDraft.value,
            onPressed: () {
              if (!c.validateServiceMenu()) return;
              c.saveDraft(); // silent draft (PUT)
              Get.toNamed(AppRoutes.mechanicDocuments);
            },
          ),
        ),
      ],
    );
  }
}
