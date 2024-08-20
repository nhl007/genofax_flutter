import 'package:flutter/material.dart';
import 'package:get/get.dart';

extension Capitalize on String {
  String get capitalized {
    if (isEmpty) return '';
    return replaceFirst(this[0], this[0].toUpperCase());
  }
}

extension StringExtensions on String {
  String removeNewlinesAndExtraSpaces() {
    return replaceAll('\n', ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}

extension SnackBarExtension on BuildContext {
  void showSnackBar({
    required String title,
    required String message,
    bool isSuccess = false,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: isSuccess ? Colors.green : Colors.red,
      icon: isSuccess
          ? const Icon(
              Icons.check_circle,
              color: Colors.green,
            )
          : const Icon(
              Icons.error_rounded,
              color: Colors.red,
            ),
    );
  }
}
