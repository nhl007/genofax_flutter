import 'dart:convert';

import 'package:genofax_flutter/model/user.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  static var client = http.Client();

  static var headers = {
    "Accept": "*/*",
    "Content-Type": "application/json",
    "Authorization": "Bearer ${Variables.authToken}"
  };

  Future<http.Response> loginUser({required String email, required String password}) async {
    var postBody = jsonEncode({
      "email": email,
      "password": password,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/login");
    final response = await http.post(url, headers: headers, body: postBody);

    return response;
    //return authResponseFromJson(response.body);
  }

  Future<http.Response> registerUser(
      {required String name,
      required String email,
      required String password,
      required String passwordConfirmation,
      required String phone}) async {
    var postBody = jsonEncode({
      "name": name,
      "email": email,
      "password": password,
      "password_confirmation": passwordConfirmation,
      "phone": phone
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/register");
    final response = await http.post(url, headers: headers, body: postBody);

    return response;
    //return authResponseFromJson(response.body);
  }

  Future<http.Response> sendPasswordResetEmail({required String email}) async {
    var postBody = jsonEncode({"email": email});

    Uri url = Uri.parse("${Constants.BASE_URL}/send/reset/password/email");
    final response = await http.post(url, headers: headers, body: postBody);

    return response;
  }

  Future<http.Response> updatePassword({
    required String currentPassword,
    required String newPassword,
    required String passwordConfirmation,
  }) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };

    var postBody = jsonEncode({
      "current_password": currentPassword,
      "password": newPassword,
      "password_confirmation": passwordConfirmation,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/user/update/password");
    final response = await http.post(url, headers: authHeaders, body: postBody);

    return response;
  }

  Future<http.Response> getUserProfile() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/user");
    final response = await http.post(url, headers: authHeaders);

    return response;
  }

  Future<AuthResponse> getUserProfileRes() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/user");
    final response = await http.post(url, headers: authHeaders);

    return authResponseFromJson(response.body);
  }

  Future<http.Response> updateUserProfile({required String name, required String phone}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };

    var postBody = jsonEncode({
      "name": name,
      "phone": phone,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/user/update");
    final response = await http.post(url, headers: authHeaders, body: postBody);

    return response;
  }

  Future<http.Response> deleteUserAccount({required String password}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    var postBody = jsonEncode({
      "password": password,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/user/delete");
    final response = await http.post(url, headers: authHeaders, body: postBody);

    return response;
  }

  Future<http.Response> saveFcmToken({required String token}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };

    var postBody = jsonEncode({
      "fcm_token": token,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/user/store/token");
    final response = await http.post(url, headers: authHeaders, body: postBody);

    return response;
  }

  Future<http.Response> requestOTP() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/request/otp");
    final response = await http.post(url, headers: authHeaders);

    return response;
  }

  Future<http.Response> verifyOTP({required String otp}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };

    var postBody = jsonEncode({
      "otp": otp,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/verify/otp");
    final response = await http.post(url, headers: authHeaders, body: postBody);

    return response;
  }
}
