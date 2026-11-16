import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';

enum RestaurantServiceType {
  bothDeliveryAndDining,
  foodDeliveryOnly,
  streetFoodOrLocalCafe,
}

class RestaurantServiceOption {
  final RestaurantServiceType type;
  final String title;
  final IconData icon;

  const RestaurantServiceOption({
    required this.type,
    required this.title,
    required this.icon,
  });
}

class RestaurantRegistrationScreen extends StatefulWidget {
  const RestaurantRegistrationScreen({super.key});

  @override
  State<RestaurantRegistrationScreen> createState() =>
      _RestaurantRegistrationScreenState();
}

class _RestaurantRegistrationScreenState
    extends State<RestaurantRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  RestaurantServiceType _selectedServiceType =
      RestaurantServiceType.bothDeliveryAndDining;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  static const List<RestaurantServiceOption> _serviceOptions = [
    RestaurantServiceOption(
      type: RestaurantServiceType.bothDeliveryAndDining,
      title: 'BOTH FOOD DELIVERY &\nDINING',
      icon: Icons.restaurant,
    ),
    RestaurantServiceOption(
      type: RestaurantServiceType.foodDeliveryOnly,
      title: 'FOOD DELIVERY ONLY\n(CLOUD KITCHEN)',
      icon: Icons.two_wheeler_rounded,
    ),
    RestaurantServiceOption(
      type: RestaurantServiceType.streetFoodOrLocalCafe,
      title: 'STREET FOOD / LOCAL CAFE\nONLY',
      icon: Icons.storefront_rounded,
    ),
  ];

  static const List<String> _requiredDocuments = [
    'FSSAI License / Registration*',
    'PAN Card (Owner/Business)*',
    'GST / Local Trade License',
    'Restaurant Menu Card & Outlet Photos',
    'Bank Account Details & Cancelled Cheque',
  ];

  void _onRegisterNow(RestaurantServiceOption option) {
    setState(() {
      _selectedServiceType = option.type;
    });

    Get.toNamed(AppRoutes.restaurantInformation);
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
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: headerHeight + 14.0),



                  // White Content Body
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Title: Required Documents for Restaurant
                        const Text(
                          'Required Documents for\nRestaurant',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.authTitleGold,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                            letterSpacing: 0.2,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Subtitle
                        const Text(
                          'Please keep these handy before starting',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Checklist Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 18.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 1.0,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: _requiredDocuments.map((item) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6.0),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                        color: AppColors.brandGreenDark,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.check,
                                          size: 13,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                          color: AppColors.authTitleGold,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Section Title: SELECT THE SERVICE YOU WANT TO REGISTER FOR
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'SELECT THE SERVICE YOU WANT TO REGISTER FOR',
                            style: TextStyle(
                              color: Color(0xFF475569),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Service Cards
                        ..._serviceOptions.map((option) {
                          final isSelected =
                              _selectedServiceType == option.type;
                          return _buildServiceCard(option, isSelected);
                        }),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top without step badge)
            const RegistrationHeaderBar(
              title: 'Restaurant Registration',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(RestaurantServiceOption option, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: isSelected ? AppColors.brandGreenDark : const Color(0xFFE2E8F0),
          width: isSelected ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? const Color(0x141B5E39)
                : const Color(0x08000000),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Icon and Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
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
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  option.title,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Action Button: REGISTER NOW
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _onRegisterNow(option),
              borderRadius: BorderRadius.circular(10.0),
              child: Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandGreenDark.withValues(alpha: 0.04)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(
                    color: AppColors.brandGreenDark,
                    width: 1.4,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'REGISTER NOW',
                    style: TextStyle(
                      color: AppColors.brandGreenDark,
                      fontSize: 13.0,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
