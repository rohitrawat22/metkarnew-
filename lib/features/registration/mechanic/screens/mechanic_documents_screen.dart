// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:metkart_vendor/features/registration/mechanic/screens/mecani.register.dart'
    show MechanicRegistrationController;
import 'package:metkart_vendor/features/registration/mechanic/screens/mecanic.form.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

/// Step 5 of 5 : PAN, Aadhaar, GST, Workshop license, Bank + final submit
class MechanicDocumentsScreen extends StatelessWidget {
  const MechanicDocumentsScreen({super.key});

  static const _qLabel = TextStyle(
    color: Color(0xFF334155),
    fontSize: 11.5,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.3,
  );

  @override
  Widget build(BuildContext context) {
    final c = MechanicRegistrationController.ensure();

    return MechStepScaffold(
      title: 'Mechanic Documents',
      step: 5,
      children: [
        const Text(
          'Enter details & upload valid documents for verification',
          style: TextStyle(color: Color(0xFF64748B), fontSize: 12.5),
        ),
        AppSpacing.h16,

        // ================= PAN =================
        MechCard(
          icon: Icons.credit_card_outlined,
          iconInCircle: true,
          titleColor: AppColors.brandGreenDark,
          title: 'PAN Card',
          subtitle:
              'Enter PAN details for identity verification and tax compliance',
          children: [
            const MechLabel('PAN NUMBER *'),
            AppSpacing.h6,
            MechTextField(
              controller: c.panNumberCtrl,
              hint: 'ABCDE1234F',
              capitalization: TextCapitalization.characters,
              formatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                LengthLimitingTextInputFormatter(10),
              ],
            ),
            AppSpacing.h12,
            const MechLabel('OWNER NAME (AS PER PAN) *'),
            AppSpacing.h6,
            MechTextField(
              controller: c.panNameCtrl,
              hint: 'Enter full name as per PAN',
              formatters: [LengthLimitingTextInputFormatter(120)],
            ),
            AppSpacing.h14,
            Obx(
              () => MechUploadBox(
                title: 'UPLOAD PAN CARD *',
                emptyHint: 'Clear & readable image or PDF (Max 5MB)',
                fileName: c.panCardFileName.value.isNotEmpty &&
                        c.panCardPath.value != null
                    ? c.panCardFileName.value
                    : c.panFile.value?.name,
                filePath: c.panCardPath.value,
                onPick: c.pickPanCard,
                onClear: c.panCardPath.value != null
                    ? () {
                        c.panCardPath.value = null;
                        c.panFile.value = null;
                      }
                    : null,
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ================= AADHAAR =================
        MechCard(
          icon: Icons.badge_outlined,
          iconInCircle: true,
          titleColor: AppColors.brandGreenDark,
          title: 'AADHAAR CARD DETAILS',
          subtitle: 'Enter valid 12-digit Aadhaar for KYC verification',
          children: [
            const MechLabel('AADHAAR NUMBER *'),
            AppSpacing.h6,
            MechTextField(
              controller: c.aadhaarNumberCtrl,
              hint: '123456789012',
              keyboardType: TextInputType.number,
              formatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(12),
              ],
            ),
            AppSpacing.h12,
            const MechLabel('FULL NAME (AS PER AADHAAR) *'),
            AppSpacing.h6,
            MechTextField(
              controller: c.aadhaarNameCtrl,
              hint: 'Enter full name as per Aadhaar',
            ),
            AppSpacing.h12,
            const MechLabel('PERMANENT ADDRESS (AS PER AADHAAR)'),
            AppSpacing.h6,
            MechTextField(
              controller: c.aadhaarAddressCtrl,
              hint: 'Enter your permanent address',
              maxLines: 2,
            ),
            AppSpacing.h14,
            Obx(
              () => MechUploadBox(
                title: 'UPLOAD AADHAAR CARD *',
                emptyHint: 'Front & back photo or PDF (Max 5MB)',
                fileName: c.aadhaarCardFileName.value.isNotEmpty &&
                        c.aadhaarCardPath.value != null
                    ? c.aadhaarCardFileName.value
                    : c.aadhaarFile.value?.name,
                filePath: c.aadhaarCardPath.value,
                onPick: c.pickAadhaarCard,
                onClear: c.aadhaarCardPath.value != null
                    ? () {
                        c.aadhaarCardPath.value = null;
                        c.aadhaarFile.value = null;
                      }
                    : null,
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ================= GST =================
        MechCard(
          icon: Icons.receipt_long_outlined,
          iconInCircle: true,
          titleColor: AppColors.brandGreenDark,
          title: 'GST Certificate',
          subtitle: 'Select if your workshop holds a registered GSTIN',
          children: [
            const Text('DO YOU HAVE GST REGISTRATION?', style: _qLabel),
            AppSpacing.h8,
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      MechRadio(
                        title: 'YES',
                        selected: c.hasGst.value,
                        onTap: () => c.hasGst.value = true,
                      ),
                      const SizedBox(width: 24),
                      MechRadio(
                        title: 'NO',
                        selected: !c.hasGst.value,
                        onTap: () => c.hasGst.value = false,
                      ),
                    ],
                  ),
                  if (c.hasGst.value) ...[
                    AppSpacing.h14,
                    const MechLabel('GSTIN NUMBER *'),
                    AppSpacing.h6,
                    MechTextField(
                      controller: c.gstNumberCtrl,
                      hint: '22AAAAA0000A1Z5',
                      capitalization: TextCapitalization.characters,
                      formatters: [LengthLimitingTextInputFormatter(15)],
                    ),
                    AppSpacing.h12,
                    const MechLabel('LEGAL BUSINESS NAME *'),
                    AppSpacing.h6,
                    MechTextField(
                      controller: c.gstNameCtrl,
                      hint: 'Enter legal registered business name',
                    ),
                    AppSpacing.h12,
                    const MechLabel(
                      'REGISTERED BUSINESS ADDRESS (defaults to workshop address)',
                    ),
                    AppSpacing.h6,
                    MechTextField(
                      controller: c.gstAddressCtrl,
                      hint: 'Enter GST registered address',
                      maxLines: 2,
                    ),
                    AppSpacing.h14,
                    Obx(
                      () => MechUploadBox(
                        title: 'UPLOAD GST CERTIFICATE *',
                        emptyHint: 'Upload GST registration document',
                        fileName: c.gstCertificateFileName.value.isNotEmpty &&
                                c.gstCertificatePath.value != null
                            ? c.gstCertificateFileName.value
                            : c.gstFile.value?.name,
                        filePath: c.gstCertificatePath.value,
                        onPick: c.pickGstCertificate,
                        onClear: c.gstCertificatePath.value != null
                            ? () {
                                c.gstCertificatePath.value = null;
                                c.gstFile.value = null;
                              }
                            : null,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ================= WORKSHOP / TRADE LICENSE =================
        MechCard(
          icon: Icons.verified_user_outlined,
          iconInCircle: true,
          titleColor: AppColors.brandGreenDark,
          title: 'WORKSHOP & POLLUTION CERTIFICATE',
          subtitle: 'Workshop establishment license or state pollution control certificate',
          children: [
            const Text(
              'DO YOU HAVE WORKSHOP LICENSE / CERTIFICATE?',
              style: _qLabel,
            ),
            AppSpacing.h8,
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      MechRadio(
                        title: 'YES',
                        selected: c.hasLicense.value,
                        onTap: () => c.hasLicense.value = true,
                      ),
                      const SizedBox(width: 24),
                      MechRadio(
                        title: 'NO',
                        selected: !c.hasLicense.value,
                        onTap: () => c.hasLicense.value = false,
                      ),
                    ],
                  ),
                  if (c.hasLicense.value) ...[
                    AppSpacing.h14,
                    const MechLabel('LICENSE / CERTIFICATE NUMBER *'),
                    AppSpacing.h6,
                    MechTextField(
                      controller: c.licenseNumberCtrl,
                      hint: 'e.g. TL-12345',
                    ),
                    AppSpacing.h14,
                    Obx(
                      () => MechUploadBox(
                        title: 'UPLOAD LICENSE / CERTIFICATE',
                        emptyHint: 'Valid establishment or pollution certificate',
                        fileName: c.tradeLicenseFileName.value.isNotEmpty &&
                                c.tradeLicensePath.value != null
                            ? c.tradeLicenseFileName.value
                            : c.licenseFile.value?.name,
                        filePath: c.tradeLicensePath.value,
                        onPick: c.pickTradeLicense,
                        onClear: c.tradeLicensePath.value != null
                            ? () {
                                c.tradeLicensePath.value = null;
                                c.licenseFile.value = null;
                              }
                            : null,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),

        AppSpacing.h16,

        // ================= BANK =================
        MechCard(
          icon: Icons.account_balance_outlined,
          iconInCircle: true,
          titleColor: AppColors.brandGreenDark,
          title: 'BANK ACCOUNT DETAILS',
          subtitle:
              'Bank account for receiving customer payouts and service fees',
          children: [
            const MechLabel('BANK ACCOUNT NUMBER *'),
            AppSpacing.h6,
            Obx(
              () => MechTextField(
                controller: c.bankAccountCtrl,
                hint: 'Enter bank account number',
                keyboardType: TextInputType.number,
                obscure: c.obscureBank.value,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(18),
                ],
                onChanged: (_) => c.onAccountChanged(),
                suffix: IconButton(
                  icon: Icon(
                    c.obscureBank.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                    color: const Color(0xFF64748B),
                  ),
                  onPressed: () =>
                      c.obscureBank.value = !c.obscureBank.value,
                ),
              ),
            ),
            AppSpacing.h12,
            const MechLabel('RE-ENTER BANK ACCOUNT NUMBER *'),
            AppSpacing.h6,
            Obx(
              () => MechTextField(
                controller: c.bankConfirmCtrl,
                hint: 'Re-enter account number',
                keyboardType: TextInputType.number,
                borderColor: c.accountMismatch.value
                    ? const Color(0xFFEF4444)
                    : null,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(18),
                ],
                onChanged: (_) => c.onAccountChanged(),
              ),
            ),
            Obx(
              () => c.accountMismatch.value
                  ? const Padding(
                      padding: EdgeInsets.only(top: 4.0),
                      child: Text(
                        'Bank account number does not match',
                        style: TextStyle(
                          color: Color(0xFFEF4444),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            AppSpacing.h12,
            const MechLabel('IFSC CODE (11 CHARACTERS) *'),
            AppSpacing.h6,
            MechTextField(
              controller: c.ifscCtrl,
              hint: 'HDFC0001234',
              capitalization: TextCapitalization.characters,
              formatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                LengthLimitingTextInputFormatter(11),
              ],
            ),
            AppSpacing.h12,
            const MechLabel('ACCOUNT TYPE *'),
            AppSpacing.h6,
            Obx(
              () => MechDropdown(
                value: c.accountType.value,
                items: MechanicRegistrationController.accountTypes,
                onChanged: (v) {
                  if (v != null) c.accountType.value = v;
                },
              ),
            ),
            AppSpacing.h14,
            const MechLabel('UPLOAD CANCELLED CHEQUE / PASSBOOK (OPTIONAL)'),
            AppSpacing.h6,
            Obx(
              () => MechUploadBox(
                title: 'CANCELLED CHEQUE / PASSBOOK',
                emptyHint: 'Upload cancelled cheque or passbook copy (Max 5MB)',
                fileName: c.bankProofFileName.value.isNotEmpty &&
                        c.bankProofPath.value != null
                    ? c.bankProofFileName.value
                    : c.bankProof.value?.name,
                filePath: c.bankProofPath.value,
                onPick: c.pickBankProof,
                onClear: c.bankProofPath.value != null
                    ? () {
                        c.bankProofPath.value = null;
                        c.bankProof.value = null;
                      }
                    : null,
              ),
            ),
          ],
        ),

        AppSpacing.h20,

        // ================= DECLARATION =================
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
          decoration: BoxDecoration(
            color: AppColors.brandGreenDark,
            borderRadius: BorderRadius.circular(14.0),
            boxShadow: const [
              BoxShadow(
                color: Color(0x18000000),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Theme(
                data: ThemeData(unselectedWidgetColor: Colors.white70),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: Obx(
                    () => Checkbox(
                      value: c.agreedToDeclaration.value,
                      activeColor: Colors.white,
                      checkColor: AppColors.brandGreenDark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (v) =>
                          c.agreedToDeclaration.value = v ?? false,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'I hereby declare that all information and documents provided are genuine, authentic and accurate to the best of my knowledge.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),

        AppSpacing.h20,

        // ================= SUBMIT (POST API) =================
        Obx(
          () => MechPrimaryButton(
            label: 'SUBMIT APPLICATION',
            loading: c.isSubmitting.value,
            onPressed: c.submit,
          ),
        ),
      ],
    );
  }
}
