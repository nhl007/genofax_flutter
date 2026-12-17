import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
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
  /// Reports a thrown error to the user. [ApiException] already carries a
  /// user-facing message; anything else is reported generically so internal
  /// details never reach the UI.
  void showError(Object error, {String title = "Something went wrong"}) {
    showSnackBar(
      title: title,
      message: error is ApiException
          ? error.message
          : "Please try again in a moment.",
    );
  }

  void showSnackBar({
    required String title,
    required String message,
    bool isSuccess = false,
  }) {
    final ThemeData theme = Theme.of(this);
    final Color accent = isSuccess
        ? theme.colorScheme.colorTextSuccess
        : theme.colorScheme.colorTextWarning;

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: theme.cardColor,
      colorText: theme.colorScheme.colorTextBody,
      titleText: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(color: accent),
      ),
      messageText: Text(message, style: theme.textTheme.bodyMedium),
      borderRadius: Dimens.cornerRadiusLarge,
      margin: const EdgeInsets.all(Dimens.marginMedium),
      icon: Icon(
        isSuccess ? Icons.check_circle : Icons.error_rounded,
        color: accent,
      ),
    );
  }
}

extension HttpResponseErrorHandling on http.Response {
  String getErrorMessage() {
    // Error responses are not always JSON — a gateway can return HTML, and the
    // bare jsonDecode this replaced threw on top of the error it was reporting.
    final dynamic responseBody;
    try {
      responseBody = jsonDecode(body);
    } catch (_) {
      return "Request failed ($statusCode).";
    }
    if (responseBody is! Map<String, dynamic>) {
      return "Request failed ($statusCode).";
    }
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
