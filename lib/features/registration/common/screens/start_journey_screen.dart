import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/registration_controller.dart';

import '../widgets/registration_header_bar.dart';
import '../widgets/registration_progress_bar.dart';

/// Step 1 of 5: Start Your Journey
/// Shows the active business categories returned by the API
/// (GET /api/vendor/businesstype?isActive=true) and lets the vendor pick one.
class StartJourneyScreen extends StatefulWidget {
  const StartJourneyScreen({super.key});

  @override
  State<StartJourneyScreen> createState() => _StartJourneyScreenState();
}

class _StartJourneyScreenState extends State<StartJourneyScreen> {
  final ScrollController _scrollController = ScrollController();
  late final RegistrationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.isRegistered<RegistrationController>()
        ? Get.find<RegistrationController>()
        : Get.put(RegistrationController());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (Navigator.of(context).canPop()) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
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
            // 1. SCROLLABLE CONTENT BODY (pull down to refresh)
            RefreshIndicator(
              color: AppColors.brandGreenDark,
              edgeOffset: headerHeight,
              onRefresh: _controller.fetchBusinessTypes,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(
                  parent: ClampingScrollPhysics(),
                ),
                child: Column(
                  children: [
                    SizedBox(height: headerHeight + 14.0),

                    // Progress Bar on top of page (Step 1 of 5)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Obx(() {
                        final isSelected =
                            _controller.selectedType.value != null;
                        return RegistrationProgressBar(
                          currentStep: isSelected ? 1 : 0,
                          totalSteps: _controller.totalSteps,
                          height: 4.5,
                        );
                      }),
                    ),

                    AppSpacing.h16,

                    // Main Selection Body
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Select Business Category',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.authTitleGold,
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.2,
                            ),
                          ),

                          AppSpacing.h8,

                          const Text(
                            'Select your business type to proceed with your vendor registration.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 13,
                              height: 1.45,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          AppSpacing.h20,

                          // Business types from API (loading / error / empty / list)
                          Obx(() {
                            final loading = _controller.isLoading.value;
                            final error = _controller.errorMessage.value;
                            final types = _controller.businessTypes;
                            final selectedId =
                                _controller.selectedType.value?.id;

                            if (loading && types.isEmpty) {
                              return _buildLoadingState();
                            }
                            if (error.isNotEmpty && types.isEmpty) {
                              return _buildErrorState(error);
                            }
                            if (types.isEmpty) {
                              return _buildEmptyState();
                            }

                            return Column(
                              children: types.map((type) {
                                return _BusinessTypeTile(
                                  type: type,
                                  isSelected:
                                      selectedId != null &&
                                      selectedId == type.id,
                                  onTap: () => _controller.selectType(type),
                                );
                              }).toList(),
                            );
                          }),

                          AppSpacing.h16,

                          // Register Your Business Action Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _controller.continueToNextStep,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.authButtonGreen,
                                foregroundColor: AppColors.textLight,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Register Your Business',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  AppSpacing.w8,
                                  Icon(Icons.arrow_forward_rounded, size: 18),
                                ],
                              ),
                            ),
                          ),

                          AppSpacing.h32,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. GREEN APP BAR (consistent with all steps)
            RegistrationHeaderBar(
              title: 'Start Your Journey',
              currentStep: 1,
              totalSteps: 5,
              onBack: _handleBack,
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // States
  // ---------------------------------------------------------------------------
  Widget _buildLoadingState() {
    return const SizedBox(
      width: double.infinity,
      height: 200,
      child: Center(
        child: CircularProgressIndicator(color: AppColors.brandGreenDark),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28.0),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 46,
            color: Color(0xFF94A3B8),
          ),
          AppSpacing.h12,
          const Text(
            'Could not load business types',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.0,
              color: AppColors.textSecondary,
            ),
          ),
          AppSpacing.h12,
          ElevatedButton.icon(
            onPressed: _controller.fetchBusinessTypes,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.brandGreenDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28.0),
      child: Column(
        children: [
          const Icon(
            Icons.storefront_outlined,
            size: 46,
            color: Color(0xFF94A3B8),
          ),
          AppSpacing.h12,
          const Text(
            'No business types available',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Please check back later or pull down to refresh.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.0, color: AppColors.textSecondary),
          ),
          AppSpacing.h12,
          TextButton(
            onPressed: _controller.fetchBusinessTypes,
            child: const Text('Refresh'),
          ),
        ],
      ),
    );
  }
}

/// Selectable card for one business type returned by the API.
class _BusinessTypeTile extends StatelessWidget {
  final BusinessTypeItem type;
  final bool isSelected;
  final VoidCallback onTap;

  const _BusinessTypeTile({
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconUrl = type.iconFullUrl(RegistrationController.baseUrl);
    final desc = type.displayDesc;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.brandGreenLight : Colors.white,
            borderRadius: BorderRadius.circular(18.0),
            border: Border.all(
              color: isSelected ? AppColors.brandGreenDark : AppColors.border,
              width: isSelected ? 1.8 : 1.0,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              // Icon (network image with fallback)
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14.0),
                ),
                clipBehavior: Clip.antiAlias,
                child: iconUrl.isEmpty
                    ? _fallbackIcon()
                    : Image.network(
                        iconUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(
                            child: SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.brandGreenDark,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            _fallbackIcon(),
                      ),
              ),

              const SizedBox(width: 14),

              // Name + description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      type.displayName,
                      style: const TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (desc.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        desc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Selection indicator
              Icon(
                isSelected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isSelected
                    ? AppColors.brandGreenDark
                    : const Color(0xFFCBD5E1),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fallbackIcon() {
    return const Center(
      child: Icon(
        Icons.storefront_rounded,
        size: 28,
        color: AppColors.brandGreenDark,
      ),
    );
  }
}
