import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/shopkeeper_controller.dart';
import '../widgets/shopkeeper_header_bar.dart';

class ShopTypeOption {
  final ShopType type;
  final String titleLine1;
  final String titleLine2;
  final String subtitle;
  final IconData icon;

  const ShopTypeOption({
    required this.type,
    required this.titleLine1,
    required this.titleLine2,
    required this.subtitle,
    required this.icon,
  });
}

class ShopkeeperRegistrationScreen extends StatefulWidget {
  const ShopkeeperRegistrationScreen({super.key});

  @override
  State<ShopkeeperRegistrationScreen> createState() => _ShopkeeperRegistrationScreenState();
}

class _ShopkeeperRegistrationScreenState extends State<ShopkeeperRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  final ShopkeeperController _controller = Get.find<ShopkeeperController>();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  static const List<ShopTypeOption> _shopTypes = [
    ShopTypeOption(
      type: ShopType.wholesaler,
      titleLine1: 'WHOLESALER /',
      titleLine2: 'DISTRIBUTOR ONLY',
      subtitle: 'Bulk sales',
      icon: Icons.warehouse_outlined,
    ),
    ShopTypeOption(
      type: ShopType.retailer,
      titleLine1: 'RETAILER /',
      titleLine2: 'LOCAL SHOP ONLY',
      subtitle: 'Direct retail',
      icon: Icons.storefront_outlined,
    ),
    ShopTypeOption(
      type: ShopType.supermarket,
      titleLine1: 'SUPERMARKET /',
      titleLine2: 'GENERAL STORE',
      subtitle: 'Comprehensive retail',
      icon: Icons.shopping_bag_outlined,
    ),
  ];

  static const List<String> _requiredDocuments = [
    'Business / Owner PAN Card*',
    'Aadhaar Card*',
    'GST Registration (Optional)',
    'Trade License Certificate',
    'Storefront & Inventory Photos',
  ];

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
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT (Layer 1: Scrolls under the green header)
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  AppSpacing.h16,

                  // Required Documents Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F8F9),
                        borderRadius: BorderRadius.circular(18.0),
                        border: Border.all(
                          color: const Color(0xFFEEEEEE),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.assignment_outlined,
                                size: 19,
                                color: AppColors.authTitleGold,
                              ),
                              AppSpacing.w8,
                              Text(
                                'Required Documents',
                                style: TextStyle(
                                  color: AppColors.authTitleGold,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),

                          AppSpacing.h12,

                          // Document items list
                          ..._requiredDocuments.map((doc) => Padding(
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
                                          color: doc.contains('*')
                                              ? const Color(0xFF334155)
                                              : const Color(0xFF64748B),
                                          fontSize: 13,
                                          fontWeight: doc.contains('*')
                                              ? FontWeight.w600
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // Section Title: "SELECT THE SHOP TYPE YOU WANT TO REGISTER FOR"
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'SELECT THE SHOP TYPE YOU WANT TO REGISTER FOR',
                      style: TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),

                  AppSpacing.h12,

                  // Shop Type Options List
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(
                      () => Column(
                        children: _shopTypes.map((option) {
                          final isSelected =
                              _controller.selectedShopType.value == option.type;
                          return _buildShopTypeCard(option, isSelected);
                        }).toList(),
                      ),
                    ),
                  ),

                  AppSpacing.h24,
                ],
              ),
            ),

            // 2. SHOPKEEPER ONBOARDING APP BAR (With dynamic role registration subtitle)
            const ShopkeeperHeaderBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildShopTypeCard(ShopTypeOption option, bool isSelected) {
    return GestureDetector(
      onTap: () {
        _controller.selectShopType(option.type);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14.0),
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected ? AppColors.brandGreenDark : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected ? const Color(0x121B5E39) : const Color(0x06000000),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon in circular light mint-green background
            Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  option.icon,
                  color: AppColors.brandGreenDark,
                  size: 22,
                ),
              ),
            ),

            AppSpacing.w12,

            // Title & Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${option.titleLine1}\n${option.titleLine2}',
                    style: const TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                      letterSpacing: 0.2,
                    ),
                  ),
                  AppSpacing.h4,
                  Text(
                    option.subtitle,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            AppSpacing.w8,

            // "Register Now" Button (Solid if selected, outlined if unselected)
            GestureDetector(
              onTap: () {
                _controller.selectShopType(option.type);
                Get.toNamed(AppRoutes.shopkeeperProfileLocation);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.brandGreenDark : Colors.transparent,
                  borderRadius: BorderRadius.circular(22.0),
                  border: Border.all(
                    color: AppColors.brandGreenDark,
                    width: 1.4,
                  ),
                ),
                child: Text(
                  'Register Now',
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.brandGreenDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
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
