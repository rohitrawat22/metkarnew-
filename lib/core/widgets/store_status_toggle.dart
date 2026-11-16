import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

/// Store Online/Offline availability toggle matching MetKart Shopkeeper Step 4 style.
/// Features:
/// - Soft mint container (`#F1F8F4`) with smooth rounded corners (borderless)
/// - Bold text label (`ONLINE` / `OFFLINE`) in brand dark green (`#165330`)
/// - Material Switch with `AppColors.brandGreenDark` thumb and `#A3D9B5` mint track
class StoreStatusToggle extends StatelessWidget {
  final bool isOnline;
  final ValueChanged<bool> onChanged;
  final String activeLabel;
  final String inactiveLabel;

  const StoreStatusToggle({
    super.key,
    required this.isOnline,
    required this.onChanged,
    this.activeLabel = 'ONLINE',
    this.inactiveLabel = 'OFFLINE',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: AppColors.softMint,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => onChanged(!isOnline),
            child: Text(
              isOnline ? activeLabel : inactiveLabel,
              style: const TextStyle(
                color: AppColors.forestGreenText,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ),
          AppSpacing.w6,
          Switch(
            value: isOnline,
            activeThumbColor: AppColors.brandGreenDark,
            activeTrackColor: AppColors.softMintTrack,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
