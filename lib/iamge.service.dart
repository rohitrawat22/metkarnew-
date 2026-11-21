import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:metkart_vendor/features/api/toast.dart';

class ImagePickerService {
  static final ImagePicker _picker = ImagePicker();

  /// Single image pick (NO CROP)
  static Future<File?> pickImage({required ImageSource source}) async {
    final XFile? picked = await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );

    if (picked == null) return null;

    return File(picked.path);
  }

  /// Multiple image pick (NO CROP)
  static Future<List<File>?> selectMultipleImage() async {
    final List<XFile> pickedFiles = await _picker.pickMultiImage(
      imageQuality: 85,
    );

    if (pickedFiles.isEmpty) return null;

    List<File> finalImages = [];

    int limit = pickedFiles.length > 8 ? 8 : pickedFiles.length;

    if (pickedFiles.length > 8) {
      AppToast.failed("Only 8 images allowed");
    }

    for (int i = 0; i < limit; i++) {
      finalImages.add(File(pickedFiles[i].path));
    }

    return finalImages.isEmpty ? null : finalImages;
  }
}
