// ignore_for_file: deprecated_member_use, unnecessary_underscores
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

const kHPad = EdgeInsets.symmetric(horizontal: 20.0);

/// Common page shell: status bar + scroll content + green header + progress bar
class MechStepScaffold extends StatelessWidget {
  final String title;
  final int step;
  final Color background;
  final List<Widget> children;

  const MechStepScaffold({
    super.key,
    required this.title,
    required this.step,
    required this.children,
    this.background = const Color(0xFFF8F9FA),
  });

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
        backgroundColor: background,
        body: Stack(
          children: [
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),
                  Padding(
                    padding: kHPad,
                    child: RegistrationProgressBar(
                      currentStep: step,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),
                  AppSpacing.h14,
                  ...children.map((w) => Padding(padding: kHPad, child: w)),
                  AppSpacing.h32,
                ],
              ),
            ),
            RegistrationHeaderBar(
              title: title,
              currentStep: step,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }
}

class MechCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool iconInCircle;
  final String? trailingText;
  final Color titleColor;
  final List<Widget> children;

  const MechCard({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.icon,
    this.iconInCircle = false,
    this.trailingText,
    this.titleColor = AppColors.authTitleGold,
  });

  @override
  Widget build(BuildContext context) {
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
          Row(
            children: [
              if (icon != null && iconInCircle) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5E9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 18, color: AppColors.brandGreenDark),
                ),
                const SizedBox(width: 10),
              ] else if (icon != null) ...[
                Icon(icon, size: 19, color: titleColor),
                AppSpacing.w8,
              ],
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              if (trailingText != null)
                Text(
                  trailingText!,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                  ),
                ),
            ],
          ),
          if (subtitle != null) ...[
            AppSpacing.h6,
            Text(
              subtitle!,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 12,
                height: 1.35,
              ),
            ),
          ],
          AppSpacing.h14,
          ...children,
        ],
      ),
    );
  }
}

class MechLabel extends StatelessWidget {
  final String text;
  const MechLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: Color(0xFF334155),
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
  );
}

class MechTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;
  final TextCapitalization capitalization;
  final bool obscure;
  final int maxLines;
  final Widget? suffix;
  final Color? borderColor;
  final List<TextInputFormatter>? formatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  const MechTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.capitalization = TextCapitalization.none,
    this.obscure = false,
    this.maxLines = 1,
    this.suffix,
    this.borderColor,
    this.formatters,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: borderColor ?? const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: capitalization,
        obscureText: obscure,
        maxLines: obscure ? 1 : maxLines,
        inputFormatters: formatters,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
          suffixIcon: suffix,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 13.0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class MechDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String? hint;
  final Color fill;

  const MechDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.hint,
    this.fill = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: hint == null
              ? null
              : Text(
                  hint!,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 13.5,
                  ),
                ),
          icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF64748B)),
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(
                    e,
                    style: const TextStyle(
                      color: Color(0xFF1E293B),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class MechCheckRow extends StatelessWidget {
  final String title;
  final bool checked;
  final VoidCallback onTap;
  final bool isSub;

  const MechCheckRow({
    super.key,
    required this.title,
    required this.checked,
    required this.onTap,
    this.isSub = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.only(top: 2.0),
              decoration: BoxDecoration(
                color: checked ? AppColors.brandGreenDark : Colors.transparent,
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: checked
                      ? AppColors.brandGreenDark
                      : const Color(0xFFCBD5E1),
                  width: 1.5,
                ),
              ),
              child: checked
                  ? const Icon(Icons.check, size: 13, color: Colors.white)
                  : null,
            ),
            AppSpacing.w10,
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: checked
                      ? (isSub
                            ? const Color(0xFF334155)
                            : AppColors.authTitleGold)
                      : const Color(0xFF475569),
                  fontSize: isSub ? 12 : 12.5,
                  fontWeight: checked ? FontWeight.w600 : FontWeight.w400,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MechRadio extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;
  final bool disabledLook;

  const MechRadio({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.disabledLook = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 18,
            height: 18,
            margin: const EdgeInsets.only(top: 1.0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected
                    ? AppColors.brandGreenDark
                    : const Color(0xFFCBD5E1),
                width: 1.5,
              ),
            ),
            child: selected
                ? const Center(
                    child: Icon(
                      Icons.circle,
                      size: 8,
                      color: AppColors.brandGreenDark,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              title,
              style: TextStyle(
                color: disabledLook
                    ? const Color(0xFF94A3B8)
                    : (selected
                          ? AppColors.authTitleGold
                          : const Color(0xFF475569)),
                fontSize: 12.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MechUploadBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String emptyHint;
  final String? fileName;
  final String? filePath;
  final VoidCallback onPick;
  final VoidCallback? onClear;

  const MechUploadBox({
    super.key,
    required this.title,
    required this.emptyHint,
    required this.fileName,
    required this.onPick,
    this.filePath,
    this.onClear,
    this.icon = Icons.cloud_upload_outlined,
  });

  bool get _isImage {
    if (filePath == null) {
      if (fileName != null) {
        final ext = fileName!.toLowerCase();
        return ext.endsWith('.jpg') ||
            ext.endsWith('.jpeg') ||
            ext.endsWith('.png') ||
            ext.endsWith('.webp');
      }
      return false;
    }
    final ext = filePath!.toLowerCase();
    return ext.endsWith('.jpg') ||
        ext.endsWith('.jpeg') ||
        ext.endsWith('.png') ||
        ext.endsWith('.webp');
  }

  @override
  Widget build(BuildContext context) {
    final uploaded = fileName != null && fileName!.isNotEmpty;
    final hasLocalImage =
        uploaded && _isImage && filePath != null && File(filePath!).existsSync();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: uploaded ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: uploaded ? const Color(0xFF86EFAC) : const Color(0xFFCBD5E1),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: uploaded
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: hasLocalImage
                  ? Image.file(
                      File(filePath!),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(
                        icon,
                        color: AppColors.brandGreenDark,
                        size: 22,
                      ),
                    )
                  : Icon(
                      uploaded
                          ? (fileName!.toLowerCase().endsWith('.pdf')
                              ? Icons.picture_as_pdf_outlined
                              : Icons.check_circle_rounded)
                          : icon,
                      color: AppColors.brandGreenDark,
                      size: 22,
                    ),
            ),
          ),
          const SizedBox(width: 12),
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
                const SizedBox(height: 2),
                Text(
                  uploaded ? fileName! : emptyHint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: uploaded
                        ? AppColors.brandGreenDark
                        : const Color(0xFF94A3B8),
                    fontSize: 11,
                    fontWeight: uploaded ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
                if (uploaded) ...[
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: onPick,
                        child: const Text(
                          'CHANGE',
                          style: TextStyle(
                            color: AppColors.brandGreenDark,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                      if (onClear != null) ...[
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: onClear,
                          child: const Text(
                            'REMOVE',
                            style: TextStyle(
                              color: Color(0xFFDC2626),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: onPick,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.brandGreenDark,
              side: const BorderSide(
                color: AppColors.brandGreenDark,
                width: 1.2,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 6.0,
              ),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: Text(
              uploaded ? 'Replace' : 'Upload',
              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class MechPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  const MechPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brandGreenDark,
          disabledBackgroundColor: AppColors.brandGreenDark.withOpacity(0.6),
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  AppSpacing.w8,
                  const Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
      ),
    );
  }
}

/// Fake street-map preview (jab tak real Google Map widget na lage)
class MapPreviewPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFFE8EEF5),
    );

    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 9.0
      ..style = PaintingStyle.stroke;
    final border = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 11.0
      ..style = PaintingStyle.stroke;

    final paths = [
      Path()
        ..moveTo(0, size.height * 0.35)
        ..cubicTo(
          size.width * 0.3,
          size.height * 0.45,
          size.width * 0.6,
          size.height * 0.2,
          size.width,
          size.height * 0.3,
        ),
      Path()
        ..moveTo(size.width * 0.25, 0)
        ..lineTo(size.width * 0.35, size.height),
      Path()
        ..moveTo(size.width * 0.7, 0)
        ..cubicTo(
          size.width * 0.65,
          size.height * 0.5,
          size.width * 0.8,
          size.height * 0.7,
          size.width * 0.75,
          size.height,
        ),
      Path()
        ..moveTo(0, size.height * 0.8)
        ..lineTo(size.width, size.height * 0.65),
    ];
    for (final p in paths) {
      canvas.drawPath(p, border);
      canvas.drawPath(p, road);
    }

    final block = Paint()..color = const Color(0xFFD6E2EE);
    final rects = [
      Rect.fromLTWH(12, 12, size.width * 0.18, size.height * 0.25),
      Rect.fromLTWH(
        size.width * 0.4,
        15,
        size.width * 0.22,
        size.height * 0.18,
      ),
      Rect.fromLTWH(
        size.width * 0.08,
        size.height * 0.5,
        size.width * 0.15,
        size.height * 0.22,
      ),
      Rect.fromLTWH(
        size.width * 0.42,
        size.height * 0.45,
        size.width * 0.2,
        size.height * 0.26,
      ),
    ];
    for (final r in rects) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(6)),
        block,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
