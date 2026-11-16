import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

class MechanicServiceMenuScreen extends StatefulWidget {
  const MechanicServiceMenuScreen({super.key});

  @override
  State<MechanicServiceMenuScreen> createState() =>
      _MechanicServiceMenuScreenState();
}

class _MechanicServiceMenuScreenState
    extends State<MechanicServiceMenuScreen> {
  final ScrollController _scrollController = ScrollController();

  // Selected Services Set
  final Set<String> _selectedServices = {
    'Periodic General Servicing (Oil Change, Filter Cleaning)',
    'AC & Electrical Repairs',
    'Wheel Alignment & Tyres',
    'Vehicle Washing & Detailing (Bike, Car, Mini-Truck & Commercial)',
    'Two-wheelers (Bikes/Scooters)',
    'Cars & SUVs',
    'Mini-Truck & Commercial Vehicles',
  };

  // Timings
  String _openTime = '09:00 AM';
  String _closeTime = '08:00 PM';

  final List<String> _openTimeOptions = [
    '07:00 AM',
    '08:00 AM',
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
  ];

  final List<String> _closeTimeOptions = [
    '06:00 PM',
    '07:00 PM',
    '08:00 PM',
    '09:00 PM',
    '10:00 PM',
  ];

  // Open Days (0 = Mon, 6 = Sun)
  final Set<int> _selectedDays = {0, 1, 2, 3, 4, 5}; // Mon to Sat

  // Device type
  int _selectedDeviceType = 0; // 0 = App, 1 = Dashboard, 2 = POS

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
            // 1. SCROLLABLE CONTENT (Layer 1: Scrolls under the green header)
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 4 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 4,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  // 1. Card 1: SELECT SPECIFIC SERVICES OFFERED
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText: 'SELECT SPECIFIC SERVICES OFFERED',
                      children: [
                        _buildCheckboxRow(
                          'Periodic General Servicing (Oil Change, Filter Cleaning)',
                        ),
                        _buildCheckboxRow(
                          'Major Engine Repair & Overhauling',
                        ),
                        _buildCheckboxRow(
                          'EV Battery & Wiring Diagnostics',
                        ),
                        _buildCheckboxRow(
                          'AC & Electrical Repairs',
                        ),
                        _buildCheckboxRow(
                          'Denting, Painting & Bodywork',
                        ),
                        _buildCheckboxRow(
                          'Wheel Alignment & Tyres',
                        ),
                        _buildCheckboxRow(
                          'Vehicle Washing & Detailing (Bike, Car, Mini-Truck & Commercial)',
                        ),

                        // Indented vehicle washing sub-options
                        Padding(
                          padding: const EdgeInsets.only(left: 28.0),
                          child: Column(
                            children: [
                              _buildCheckboxRow(
                                'Two-wheelers (Bikes/Scooters)',
                                isSubOption: true,
                              ),
                              _buildCheckboxRow(
                                'Cars & SUVs',
                                isSubOption: true,
                              ),
                              _buildCheckboxRow(
                                'Mini-Truck & Commercial Vehicles',
                                isSubOption: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 2. Card 2: SERVICE MENU & WORKSHOP PHOTOS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText: 'SERVICE MENU & WORKSHOP PHOTOS',
                      children: [
                        // Upload Box 1: Menu Image
                        _buildUploadItem(
                          icon: Icons.image_outlined,
                          title: 'Menu_Image_v1.jpg',
                          subtitle: 'JPEG, PNG, 2MB - 5MB',
                          buttonText: 'Re-upload',
                          onButtonTap: () {
                            Get.snackbar(
                              'Re-upload',
                              'Select a replacement service menu image.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),

                        AppSpacing.h10,

                        // Upload Box 2: Spreadsheet
                        GestureDetector(
                          onTap: () {
                            Get.snackbar(
                              'File Upload',
                              'Upload spreadsheet (.csv / .xlsx) for bulk menu.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 18.0, horizontal: 16.0),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                                width: 1.2,
                              ),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.table_chart_outlined,
                                  size: 26,
                                  color: AppColors.brandGreenDark,
                                ),
                                AppSpacing.h6,
                                Text(
                                  'Upload Spreadsheet (CSV or Excel)',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                AppSpacing.h2,
                                Text(
                                  'For bulk menu upload',
                                  style: TextStyle(
                                    color: Color(0xFF94A3B8),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        AppSpacing.h10,

                        // Upload Box 3: Workshop Front
                        _buildUploadItem(
                          icon: Icons.camera_alt_outlined,
                          title: 'Workshop_Front.jpg',
                          subtitle:
                              'Upload Mechanic Facility Workshop image* (Max 5MB)',
                          buttonText: 'Re-upload',
                          onButtonTap: () {
                            Get.snackbar(
                              'Re-upload',
                              'Select a replacement workshop facility photo.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 3. Card 3: MECHANIC SERVICES TIMING
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText: 'MECHANIC SERVICES TIMING',
                      children: [
                        // Timing Dropdowns
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFieldLabel('Open Time'),
                                  AppSpacing.h6,
                                  _buildTimeDropdown(
                                    value: _openTime,
                                    options: _openTimeOptions,
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _openTime = val);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            AppSpacing.w14,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFieldLabel('Close Time'),
                                  AppSpacing.h6,
                                  _buildTimeDropdown(
                                    value: _closeTime,
                                    options: _closeTimeOptions,
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _closeTime = val);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        AppSpacing.h16,

                        _buildFieldLabel('Week Open Days*'),
                        AppSpacing.h8,

                        // Days circular pills & All Days chip
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            ...List.generate(7, (index) {
                              const dayLabels = [
                                'M',
                                'T',
                                'W',
                                'T',
                                'F',
                                'S',
                                'Su'
                              ];
                              final isSelected =
                                  _selectedDays.contains(index);
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (isSelected) {
                                      _selectedDays.remove(index);
                                    } else {
                                      _selectedDays.add(index);
                                    }
                                  });
                                },
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? AppColors.brandGreenDark
                                        : Colors.white,
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.brandGreenDark
                                          : const Color(0xFFCBD5E1),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      dayLabels[index],
                                      style: TextStyle(
                                        color: isSelected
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
                              onTap: () {
                                setState(() {
                                  if (_selectedDays.length == 7) {
                                    _selectedDays.clear();
                                  } else {
                                    _selectedDays
                                        .addAll([0, 1, 2, 3, 4, 5, 6]);
                                  }
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14.0, vertical: 7.0),
                                decoration: BoxDecoration(
                                  color: _selectedDays.length == 7
                                      ? AppColors.brandGreenDark
                                      : const Color(0xFFE8F5E9),
                                  borderRadius:
                                      BorderRadius.circular(16.0),
                                  border: Border.all(
                                    color: _selectedDays.length == 7
                                        ? AppColors.brandGreenDark
                                        : const Color(0xFFC8E6C9),
                                  ),
                                ),
                                child: Text(
                                  'All Days',
                                  style: TextStyle(
                                    color: _selectedDays.length == 7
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
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 4. Card 4: DEVICE TYPE FOR ONLINE ORDERS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCardContainer(
                      titleText: 'DEVICE TYPE FOR ONLINE ORDERS',
                      children: [
                        _buildRadioRow(
                          index: 0,
                          title: 'MetKart Mechanic Partner App',
                        ),
                        AppSpacing.h8,
                        _buildRadioRow(
                          index: 1,
                          title:
                              'MetKart Mechanic Partner Dashboard (Coming Soon)',
                        ),
                        AppSpacing.h8,
                        _buildRadioRow(
                          index: 2,
                          title: 'Point of Sale System (POS) (Coming Soon)',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h24,

                  // 5. Action Button: PROCEED TO DOCUMENTS →
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.mechanicDocuments);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'PROCEED TO DOCUMENTS',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            AppSpacing.w8,
                            Icon(Icons.arrow_forward_rounded, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 4 of 5)
            const RegistrationHeaderBar(
              title: 'Service Menu & Operations',
              currentStep: 4,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContainer({
    required String titleText,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titleText,
            style: const TextStyle(
              color: Color(0xFF334155),
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
            ),
          ),
          AppSpacing.h14,
          ...children,
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF334155),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildCheckboxRow(String title, {bool isSubOption = false}) {
    final isChecked = _selectedServices.contains(title);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (isChecked) {
              _selectedServices.remove(title);
            } else {
              _selectedServices.add(title);
            }
          });
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.only(top: 2.0),
              decoration: BoxDecoration(
                color: isChecked
                    ? AppColors.brandGreenDark
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: isChecked
                      ? AppColors.brandGreenDark
                      : const Color(0xFFCBD5E1),
                  width: 1.5,
                ),
              ),
              child: isChecked
                  ? const Icon(Icons.check, size: 13, color: Colors.white)
                  : null,
            ),
            AppSpacing.w10,
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isChecked
                      ? (isSubOption
                          ? const Color(0xFF334155)
                          : AppColors.authTitleGold)
                      : const Color(0xFF475569),
                  fontSize: isSubOption ? 11.5 : 12.5,
                  fontWeight:
                      isChecked ? FontWeight.w600 : FontWeight.w400,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String buttonText,
    required VoidCallback onButtonTap,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(icon, color: AppColors.brandGreenDark, size: 20),
          ),
          AppSpacing.w12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                AppSpacing.h2,
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onButtonTap,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10.0, vertical: 4.0),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              buttonText,
              style: const TextStyle(
                color: AppColors.brandGreenDark,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeDropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down,
              color: Color(0xFF64748B), size: 20),
          items: options.map((opt) {
            return DropdownMenuItem<String>(
              value: opt,
              child: Text(
                opt,
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildRadioRow({
    required int index,
    required String title,
  }) {
    final isSelected = _selectedDeviceType == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDeviceType = index;
        });
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 18,
            height: 18,
            margin: const EdgeInsets.only(top: 2.0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.brandGreenDark
                    : const Color(0xFFCBD5E1),
                width: 1.5,
              ),
            ),
            child: isSelected
                ? const Center(
                    child: Icon(
                      Icons.circle,
                      size: 8,
                      color: AppColors.brandGreenDark,
                    ),
                  )
                : null,
          ),
          AppSpacing.w10,
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? (title.contains('Coming Soon')
                        ? const Color(0xFF64748B)
                        : AppColors.authTitleGold)
                    : const Color(0xFF64748B),
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
