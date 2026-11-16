import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Reusable document upload box used across Shopkeeper, Restaurant, Mechanic, and Scrap Vendor.
class RegistrationDocumentBox extends StatelessWidget {
  final String label;
  final String? helperText;
  final String? fileName;
  final String? fileSize;
  final VoidCallback? onUpload;
  final VoidCallback? onView;
  final VoidCallback? onDelete;

  const RegistrationDocumentBox({
    super.key,
    required this.label,
    this.helperText,
    this.fileName,
    this.fileSize,
    this.onUpload,
    this.onView,
    this.onDelete,
  });

  bool get isUploaded => fileName != null && fileName!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        if (helperText != null) ...[
          const SizedBox(height: 2),
          Text(
            helperText!,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11.5,
            ),
          ),
        ],
        const SizedBox(height: 8),
        if (!isUploaded)
          // Empty State: Click to Upload
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onUpload,
              borderRadius: BorderRadius.circular(12.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 18.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: const Color(0xFFCBD5E1),
                    style: BorderStyle.solid,
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 20,
                      color: AppColors.brandGreenDark,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Upload Document (PDF, JPG, PNG)',
                      style: TextStyle(
                        color: AppColors.brandGreenDark,
                        fontSize: 13.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          // Uploaded State: File preview card with View & Delete actions
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 12.0,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.brandGreenLight,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: const Icon(
                    Icons.insert_drive_file_rounded,
                    size: 20,
                    color: AppColors.brandGreenDark,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fileName!,
                        style: const TextStyle(
                          color: Color(0xFF1E293B),
                          fontSize: 13.0,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (fileSize != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          fileSize!,
                          style: const TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 11.0,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (onView != null)
                  IconButton(
                    onPressed: onView,
                    icon: const Icon(
                      Icons.visibility_outlined,
                      size: 20,
                      color: Color(0xFF64748B),
                    ),
                    splashRadius: 20,
                  ),
                if (onDelete != null)
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 20,
                      color: Color(0xFFEF4444),
                    ),
                    splashRadius: 20,
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    if (!text.contains('*')) {
      return Text(
        text,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    final parts = text.split('*');
    return RichText(
      text: TextSpan(
        text: parts[0],
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        children: const [
          TextSpan(
            text: '*',
            style: TextStyle(
              color: AppColors.error,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
