import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';

enum AppButtonVariant {
  primary,
  secondary,
  outline,
  text,
  danger,
}

enum AppButtonSize {
  small,
  medium,
  large,
}

/// A highly reusable button component supporting multiple styles, sizes, loading states, and icons.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final BorderRadius? borderRadius;
  final Color? customBackgroundColor;
  final Color? customTextColor;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.large,
    this.isLoading = false,
    this.isFullWidth = true,
    this.prefixIcon,
    this.suffixIcon,
    this.borderRadius,
    this.customBackgroundColor,
    this.customTextColor,
  });

  // Convenience named constructors
  const AppButton.outline({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = AppButtonSize.large,
    this.isLoading = false,
    this.isFullWidth = true,
    this.prefixIcon,
    this.suffixIcon,
    this.borderRadius,
    this.customBackgroundColor,
    this.customTextColor,
  }) : variant = AppButtonVariant.outline;

  const AppButton.secondary({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = AppButtonSize.large,
    this.isLoading = false,
    this.isFullWidth = true,
    this.prefixIcon,
    this.suffixIcon,
    this.borderRadius,
    this.customBackgroundColor,
    this.customTextColor,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.text({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.prefixIcon,
    this.suffixIcon,
    this.borderRadius,
    this.customBackgroundColor,
    this.customTextColor,
  }) : variant = AppButtonVariant.text;

  double get _height {
    switch (size) {
      case AppButtonSize.small:
        return 36.0;
      case AppButtonSize.medium:
        return 44.0;
      case AppButtonSize.large:
        return 52.0;
    }
  }

  TextStyle get _textStyle {
    switch (size) {
      case AppButtonSize.small:
        return AppTypography.labelMedium.copyWith(fontWeight: FontWeight.w600);
      case AppButtonSize.medium:
        return AppTypography.buttonMedium;
      case AppButtonSize.large:
        return AppTypography.buttonLarge;
    }
  }

  Color _getBackgroundColor(BuildContext context) {
    if (customBackgroundColor != null) return customBackgroundColor!;
    switch (variant) {
      case AppButtonVariant.primary:
        return AppColors.primary;
      case AppButtonVariant.secondary:
        return AppColors.secondary;
      case AppButtonVariant.outline:
      case AppButtonVariant.text:
        return Colors.transparent;
      case AppButtonVariant.danger:
        return AppColors.error;
    }
  }

  Color _getTextColor(BuildContext context) {
    if (customTextColor != null) return customTextColor!;
    switch (variant) {
      case AppButtonVariant.primary:
      case AppButtonVariant.secondary:
      case AppButtonVariant.danger:
        return AppColors.textLight;
      case AppButtonVariant.outline:
        return AppColors.primary;
      case AppButtonVariant.text:
        return AppColors.primary;
    }
  }

  BorderSide? _getBorderSide(BuildContext context) {
    if (variant == AppButtonVariant.outline) {
      return const BorderSide(color: AppColors.border, width: 1.5);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null || isLoading;
    final Color bgColor = _getBackgroundColor(context);
    final Color textColor = _getTextColor(context);
    final BorderSide? borderSide = _getBorderSide(context);
    final effectiveRadius = borderRadius ?? AppSpacing.roundedMd;

    Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: size == AppButtonSize.small ? 16 : 20,
            height: size == AppButtonSize.small ? 16 : 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation<Color>(
                variant == AppButtonVariant.outline || variant == AppButtonVariant.text
                    ? AppColors.primary
                    : AppColors.textLight,
              ),
            ),
          ),
          AppSpacing.w12,
        ] else if (prefixIcon != null) ...[
          prefixIcon!,
          AppSpacing.w8,
        ],
        Text(
          text,
          style: _textStyle.copyWith(
            color: isDisabled && !isLoading ? textColor.withValues(alpha: 0.5) : textColor,
          ),
        ),
        if (!isLoading && suffixIcon != null) ...[
          AppSpacing.w8,
          suffixIcon!,
        ],
      ],
    );

    return SizedBox(
      height: _height,
      width: isFullWidth ? double.infinity : null,
      child: Material(
        color: isDisabled && variant != AppButtonVariant.text && variant != AppButtonVariant.outline
            ? bgColor.withValues(alpha: 0.5)
            : bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: effectiveRadius,
          side: borderSide ?? BorderSide.none,
        ),
        child: InkWell(
          onTap: isDisabled ? null : onPressed,
          borderRadius: effectiveRadius,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size == AppButtonSize.small ? 12 : 20,
            ),
            child: Center(child: content),
          ),
        ),
      ),
    );
  }
}
