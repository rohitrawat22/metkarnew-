// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/registration/mechanic/screens/mecani.register.dart'
    show MechanicRegistrationController, MechanicServiceType;
import 'package:metkart_vendor/features/registration/mechanic/screens/mecanic.form.dart'
    show MechStepScaffold;

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

class MechanicServiceOption {
  final MechanicServiceType type;
  final String title;
  final IconData icon;
  const MechanicServiceOption({
    required this.type,
    required this.title,
    required this.icon,
  });
}

/// Step 2 of 5 : Required documents + service type select
class MechanicRegistrationScreen extends StatelessWidget {
  const MechanicRegistrationScreen({super.key});

  static const List<MechanicServiceOption> _serviceOptions = [
    MechanicServiceOption(
      type: MechanicServiceType.authorizedBrandCenter,
      title: 'AUTHORIZED BRAND CENTER\nONLY',
      icon: Icons.verified_outlined,
    ),
    MechanicServiceOption(
      type: MechanicServiceType.multiBrandServiceHub,
      title: 'MULTI BRAND SERVICE HUB\nONLY',
      icon: Icons.hub_outlined,
    ),
    MechanicServiceOption(
      type: MechanicServiceType.independentWorkshop,
      title: 'INDEPENDENT / LOCAL\nWORKSHOP ONLY',
      icon: Icons.handyman_outlined,
    ),
  ];

  static const List<String> _requiredDocuments = [
    'PAN Card*',
    'Aadhaar Card*',
    'Workshop Front Photo*',
    'GST Number (If Applicable)',
    'Shop & Establishment License (Optional)',
    'Service Menu (Optional)',
    'Bank Account Details*',
  ];

  @override
  Widget build(BuildContext context) {
    // Flow ka controller yahin create hota hai, baaki screens find karte hain
    final c = MechanicRegistrationController.ensure();

    return MechStepScaffold(
      title: 'Mechanic Registration',
      step: 2,
      background: Colors.white,
      children: [
        _requiredDocsCard(),
        AppSpacing.h24,
        const Text(
          'SELECT THE SERVICE YOU WANT TO REGISTER FOR',
          style: TextStyle(
            color: Color(0xFF475569),
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        AppSpacing.h12,
        Obx(
          () => Column(
            children: _serviceOptions
                .map((o) => _optionCard(c, o, c.serviceType.value == o.type))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _requiredDocsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8F9),
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          AppSpacing.h12,
          const Text(
            'Required Documents for\nMechanic',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.25,
              letterSpacing: 0.2,
            ),
          ),
          AppSpacing.h14,
          ..._requiredDocuments.map((doc) {
            final mandatory = doc.contains('*');
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F5E9),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        size: 13,
                        color: AppColors.brandGreenDark,
                      ),
                    ),
                  ),
                  AppSpacing.w10,
                  Expanded(
                    child: Text(
                      doc,
                      style: TextStyle(
                        color: mandatory
                            ? const Color(0xFF334155)
                            : const Color(0xFF64748B),
                        fontSize: 13,
                        fontWeight: mandatory
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _optionCard(
    MechanicRegistrationController c,
    MechanicServiceOption option,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () => c.serviceType.value = option.type,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14.0),
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? const Color(0x121B5E39)
                  : const Color(0x06000000),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: Icon(
                option.icon,
                color: AppColors.brandGreenDark,
                size: 22,
              ),
            ),
            AppSpacing.w12,
            Expanded(
              child: Text(
                option.title,
                style: const TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                  letterSpacing: 0.2,
                ),
              ),
            ),
            AppSpacing.w8,
            GestureDetector(
              onTap: () {
                c.serviceType.value = option.type;
                Get.toNamed(AppRoutes.mechanicInformation);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(22.0),
                  border: Border.all(
                    color: AppColors.brandGreenDark,
                    width: 1.4,
                  ),
                ),
                child: Text(
                  'REGISTER NOW',
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.brandGreenDark,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
