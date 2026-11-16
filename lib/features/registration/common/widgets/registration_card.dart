import 'package:flutter/material.dart';

/// Reusable card container used across all 4 registration entity flows
/// (Shopkeeper, Restaurant, Mechanic, Scrap Vendor).
class RegistrationCard extends StatelessWidget {
  final String? titleText;
  final String? subtitleText;
  final IconData? titleIcon;
  final Widget? trailing;
  final List<Widget> children;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;

  const RegistrationCard({
    super.key,
    this.titleText,
    this.subtitleText,
    this.titleIcon,
    this.trailing,
    required this.children,
    this.padding = const EdgeInsets.all(16.0),
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16.0),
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
          if (titleText != null || titleIcon != null || trailing != null) ...[
            Row(
              children: [
                if (titleIcon != null) ...[
                  Icon(
                    titleIcon,
                    size: 18,
                    color: const Color(0xFF475569),
                  ),
                  const SizedBox(width: 8),
                ],
                if (titleText != null)
                  Expanded(
                    child: Text(
                      titleText!,
                      style: const TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 12.0,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ?trailing,
              ],
            ),
            if (subtitleText != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitleText!,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
            const SizedBox(height: 14),
          ],
          ...children,
        ],
      ),
    );
  }
}
