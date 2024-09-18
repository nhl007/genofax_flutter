import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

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

extension HttpResponseErrorHandling on http.Response {
  String getErrorMessage() {
    var responseBody = jsonDecode(body);
    if (responseBody['message'] != null) {
      return responseBody['message'].toString();
    } else if (responseBody['data'] != null) {
      return _parseErrorMessage(responseBody['data']);
    } else {
      return "An unknown error occurred.";
    }
  }

  String _parseErrorMessage(dynamic data) {
    String message = "";
    try {
      var errorMap = data as Map<String, dynamic>;
      errorMap.forEach((key, value) {
        if (value is Iterable) {
          for (var error in value) {
            message += "$error\n";
          }
        } else {
          message += "$value\n";
        }
      });
      return message.trim();
    } catch (e) {
      return data.toString();
    }
  }
}
