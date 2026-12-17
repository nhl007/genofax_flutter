import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:genofax_flutter/utils/variables.dart';
import 'package:http/http.dart' as http;

/// A request that failed in a way the UI can report. [message] is safe to show
/// to a user; [statusCode] is null when the request never reached the server.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.cause});

  final String message;
  final int? statusCode;
  final Object? cause;

  bool get isUnauthorized => statusCode == 401 || statusCode == 403;

  /// The backend signals "nothing here yet" with a 404 and a human-readable
  /// body, so callers can render an empty state rather than an error.
  bool get isNotFound => statusCode == 404;

  @override
  String toString() => 'ApiException(${statusCode ?? "no response"}): $message';
}

/// The single place where transport failures, timeouts and non-2xx responses
/// become [ApiException]s.
///
/// Dart's HTTP client has no default request timeout, so before this existed an
/// unreachable host left every screen on a permanent spinner.
class ApiClient {
  static const Duration requestTimeout = Duration(seconds: 30);

  static Map<String, String> get jsonHeaders => <String, String>{
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

  static Map<String, String> get authHeaders => <String, String>{
        ...jsonHeaders,
        'Authorization': 'Bearer ${Variables.authToken}',
      };

  /// Runs [request] with a timeout and maps every transport failure onto
  /// [ApiException]. Non-2xx responses are returned as-is so callers that
  /// inspect `statusCode` to render server-side validation errors still can.
  static Future<http.Response> send(
    Future<http.Response> Function() request,
  ) async {
    try {
      return await request().timeout(requestTimeout);
    } on TimeoutException catch (error) {
      throw ApiException(
        'The server took too long to respond. Please try again.',
        cause: error,
      );
    } on SocketException catch (error) {
      throw ApiException(
        'No internet connection. Please check your network and try again.',
        cause: error,
      );
    } on http.ClientException catch (error) {
      throw ApiException(
        'Could not reach Genofax. Please try again.',
        cause: error,
      );
    } on HandshakeException catch (error) {
      throw ApiException(
        'Could not establish a secure connection.',
        cause: error,
      );
    }
  }

  /// Returns the body of a successful JSON response, or throws [ApiException].
  ///
  /// Model factories in this project cast required fields without null checks,
  /// so handing them an error payload throws an opaque `TypeError` instead of
  /// something the UI can report. This gate runs before any of them.
  static String jsonBody(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        _serverMessage(response) ?? 'Request failed (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }
    if (response.body.isEmpty) {
      throw ApiException(
        'The server returned an empty response.',
        statusCode: response.statusCode,
      );
    }
    return response.body;
  }

  static String? _serverMessage(http.Response response) {
    try {
      final dynamic decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        final dynamic message = decoded['message'];
        if (message is String && message.isNotEmpty) return message;
        // Some endpoints put the explanation in `data` instead of `message`.
        final dynamic data = decoded['data'];
        if (data is String && data.isNotEmpty) return data;
      }
    } catch (_) {
      // Not JSON — fall back to the generic status message.
    }
    return null;
  }
}
