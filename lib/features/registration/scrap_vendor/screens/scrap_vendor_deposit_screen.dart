// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../controllers/scrap_vendor_controller.dart';

/// Screen for MetKart Franchise Security Deposit Payment (Image 3).
class ScrapVendorDepositScreen extends StatefulWidget {
  const ScrapVendorDepositScreen({super.key});

  @override
  State<ScrapVendorDepositScreen> createState() =>
      _ScrapVendorDepositScreenState();
}

class _ScrapVendorDepositScreenState extends State<ScrapVendorDepositScreen> {
  late final ScrapVendorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrapVendorController.ensure();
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
        backgroundColor: const Color(0xFFF8F9FA),
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Deposit Summary Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20.0),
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
                          const Text(
                            'MetKart Franchise Security Deposit',
                            style: TextStyle(
                              color: Color(0xFF1E293B),
                              fontSize: 14.0,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          AppSpacing.h4,
                          Obx(() => Text(
                                'Request ID: #${_controller.inquiryRequestId.value}',
                                style: const TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              )),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 14.0),
                            child: Divider(
                              color: Color(0xFFF1F5F9),
                              height: 1,
                              thickness: 1,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                'Amount Payable',
                                style: TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '₹10,000',
                                style: TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 22.0,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h20,

                  // Payment Options Heading
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: Text(
                      'Select Payment Option',
                      style: TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),

                  AppSpacing.h12,

                  // Radio Card 1: UPI
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildPaymentOptionCard(
                          title: 'UPI',
                          subtitle: 'Google Pay, PhonePe, Paytm, BHIM',
                          icon: Icons.qr_code_rounded,
                          value: 'UPI',
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 3.0,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: const Text(
                              'GPay • PhonePe',
                              style: TextStyle(
                                color: Color(0xFF475569),
                                fontSize: 10.0,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        )),
                  ),

                  AppSpacing.h10,

                  // Radio Card 2: Net Banking
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildPaymentOptionCard(
                          title: 'Net Banking',
                          subtitle: 'All Major Indian Banks Supported',
                          icon: Icons.account_balance_rounded,
                          value: 'NetBanking',
                        )),
                  ),

                  AppSpacing.h10,

                  // Radio Card 3: Credit / Debit Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildPaymentOptionCard(
                          title: 'Credit / Debit Card',
                          subtitle: 'Visa, MasterCard, RuPay, Maestro',
                          icon: Icons.credit_card_rounded,
                          value: 'Card',
                        )),
                  ),

                  AppSpacing.h20,

                  // Security Refund Note
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            size: 18,
                            color: AppColors.brandGreenDark,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '100% Refundable Security Deposit upon termination of franchise agreement as per MetKart Partner terms.',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 11.5,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ACTION BUTTON: PAY ₹10,000
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: Obx(() {
                        final isProcessing =
                            _controller.isPaymentProcessing.value;

                        return ElevatedButton(
                          onPressed: isProcessing
                              ? null
                              : _controller.payDepositAndProceed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brandGreenDark,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: isProcessing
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
                                      'PAY ₹10,000 & ACTIVATE FRANCHISE',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(Icons.arrow_forward_rounded, size: 18),
                                  ],
                                ),
                        );
                      }),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. SHORT GREEN APP BAR
            RegistrationHeaderBar(
              title: 'Security Deposit',
              showBack: true,
              rightWidget: const Padding(
                padding: EdgeInsets.only(right: 4.0),
                child: Icon(
                  Icons.shield_outlined,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOptionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
    Widget? trailing,
  }) {
    final isSelected = _controller.selectedPaymentMethod.value == value;

    return GestureDetector(
      onTap: () => _controller.setPaymentMethod(value),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE2E8F0),
            width: isSelected ? 1.6 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? const Color(0x0F1B5E39)
                  : const Color(0x04000000),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFF94A3B8),
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(
                        Icons.circle,
                        size: 10,
                        color: AppColors.brandGreenDark,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Icon(
              icon,
              size: 22,
              color: isSelected
                  ? AppColors.brandGreenDark
                  : const Color(0xFF64748B),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: const Color(0xFF1E293B),
                      fontSize: 13.0,
                      fontWeight:
                          isSelected ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 11.0,
                    ),
                  ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
