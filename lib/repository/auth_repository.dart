import 'dart:convert';

import 'package:genofax_flutter/model/user.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  Future<http.Response> loginUser({
    required String email,
    required String password,
  }) {
    // No Authorization header: the previous static map captured an empty token
    // at class-load time and sent "Bearer " on every unauthenticated call.
    return _post(
      "/login",
      headers: ApiClient.jsonHeaders,
      body: {"email": email, "password": password},
    );
  }

  Future<http.Response> registerUser({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
  }) {
    return _post(
      "/register",
      headers: ApiClient.jsonHeaders,
      body: {
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": passwordConfirmation,
        "phone": phone,
      },
    );
  }

  Future<http.Response> sendPasswordResetEmail({required String email}) {
    return _post(
      "/send/reset/password/email",
      headers: ApiClient.jsonHeaders,
      body: {"email": email},
    );
  }

  Future<http.Response> updatePassword({
    required String currentPassword,
    required String newPassword,
    required String passwordConfirmation,
  }) {
    return _post(
      "/user/update/password",
      body: {
        "current_password": currentPassword,
        "password": newPassword,
        "password_confirmation": passwordConfirmation,
      },
    );
  }

  Future<http.Response> getUserProfile() => _post("/user");

  Future<AuthResponse> getUserProfileRes() async {
    final http.Response response = await _post("/user");
    if (response.statusCode == 200) {
      return authResponseFromJson(response.body);
    }
    return AuthResponse(
      user: User(),
      access_token: "",
      success: false,
      message: "Unauthorized",
    );
  }

  Future<http.Response> updateUserProfile({
    required String name,
    required String phone,
  }) {
    return _post("/user/update", body: {"name": name, "phone": phone});
  }

  Future<http.Response> deleteUserAccount({required String password}) {
    return _post("/user/delete", body: {"password": password});
  }

  Future<http.Response> saveFcmToken({required String token}) {
    return _post("/user/store/token", body: {"fcm_token": token});
  }

  Future<http.Response> requestOTP() => _post("/request/otp");

  Future<http.Response> verifyOTP({required String otp}) {
    return _post("/verify/otp", body: {"otp": otp});
  }

  Future<http.Response> _post(
    String path, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}$path"),
        headers: headers ?? ApiClient.authHeaders,
        body: body == null ? null : jsonEncode(body),
      ),
    );
  }
}
