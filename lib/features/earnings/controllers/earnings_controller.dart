import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';

class BankAccountEntity {
  final String id;
  final String bankName;
  final String accountNumber;
  final bool isPrimary;

  const BankAccountEntity({
    required this.id,
    required this.bankName,
    required this.accountNumber,
    this.isPrimary = false,
  });
}

class TransactionEntity {
  final String title;
  final String subtitle;
  final String amount;
  final bool isCredit;
  final IconData icon;

  const TransactionEntity({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.icon,
  });
}

/// GetX controller managing vendor balances, payouts, and bank accounts.
class EarningsController extends GetxController {
  final RxDouble totalBalance = 14450.00.obs;
  final RxDouble availableBalance = 4250.00.obs;

  final RxString selectedBankName = 'Chase Checking'.obs;
  final RxString selectedAccountNumber = '•••• 8412'.obs;
  final RxBool isSelectedBankPrimary = true.obs;

  final RxList<BankAccountEntity> bankAccounts = <BankAccountEntity>[
    const BankAccountEntity(
      id: 'acc_1',
      bankName: 'Chase Checking',
      accountNumber: '•••• 8412',
      isPrimary: true,
    ),
    const BankAccountEntity(
      id: 'acc_2',
      bankName: 'Wells Fargo Savings',
      accountNumber: '•••• 1234',
      isPrimary: false,
    ),
  ].obs;

  final RxList<TransactionEntity> transactions = const [
    TransactionEntity(
      title: 'Order Payout #ORD-8824',
      subtitle: 'Oct 24, 2023 - Direct Deposit',
      amount: '+₹742.00',
      isCredit: true,
      icon: Icons.arrow_downward_rounded,
    ),
    TransactionEntity(
      title: 'Order Payment #8819',
      subtitle: 'Oct 24, 2023 - Cash/Online',
      amount: '+₹660.00',
      isCredit: true,
      icon: Icons.arrow_downward_rounded,
    ),
    TransactionEntity(
      title: 'Bank Withdrawal',
      subtitle: 'Oct 22, 2023 - Chase Bank',
      amount: '-₹5,000.00',
      isCredit: false,
      icon: Icons.arrow_upward_rounded,
    ),
    TransactionEntity(
      title: 'Order Payout #ORD-8815',
      subtitle: 'Oct 21, 2023 - Eco-Produce',
      amount: '+₹340.00',
      isCredit: true,
      icon: Icons.arrow_downward_rounded,
    ),
    TransactionEntity(
      title: 'Refund / Processing Fee',
      subtitle: 'Oct 20, 2023 - MetKart fee',
      amount: '-₹45.00',
      isCredit: false,
      icon: Icons.receipt_outlined,
    ),
  ].obs;

  void selectBankAccount(BankAccountEntity account) {
    selectedBankName.value = account.bankName;
    selectedAccountNumber.value = account.accountNumber;
    isSelectedBankPrimary.value = account.isPrimary;
  }

  void addBankAccount(String bankName, String accountNumber) {
    final masked = accountNumber.length > 4
        ? '•••• ${accountNumber.substring(accountNumber.length - 4)}'
        : accountNumber;

    final newAcc = BankAccountEntity(
      id: 'acc_${DateTime.now().millisecondsSinceEpoch}',
      bankName: bankName,
      accountNumber: masked,
      isPrimary: false,
    );
    bankAccounts.add(newAcc);
    selectBankAccount(newAcc);
  }

  void processWithdrawal(double amount) {
    if (amount <= availableBalance.value) {
      availableBalance.value -= amount;
      totalBalance.value -= amount;
      Get.snackbar(
        'Withdrawal Success',
        '₹${amount.toStringAsFixed(2)} successfully sent to ${selectedBankName.value}.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.brandGreenDark,
        colorText: Colors.white,
      );
    }
  }
}
