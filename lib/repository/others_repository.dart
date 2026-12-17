import 'dart:convert';
import 'dart:io';

import 'package:genofax_flutter/model/blog.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:http/http.dart' as http;

import '../model/faq_item.dart';
import '../model/version_info.dart';
import '../utils/constants.dart';

class OthersRepository {
  Future<FaqListResponse> getFaqList({
    required String type,
    required String locale,
  }) async {
    final Uri url = Uri.parse("${Constants.BASE_URL}/faqs").replace(
      queryParameters: <String, String>{'type': type, 'locale': locale},
    );
    final http.Response response = await ApiClient.send(
      () => http.get(url, headers: ApiClient.authHeaders),
    );
    return faqListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<VersionInfoResponse> getVersionInfo() async {
    // The platform segment was hardcoded to "ios", so Android builds were
    // version-gated against the iOS release record.
    final String platform = Platform.isAndroid ? 'android' : 'ios';
    final http.Response response = await ApiClient.send(
      () => http.get(
        Uri.parse("${Constants.BASE_URL}/app/version/genofax/$platform"),
        headers: ApiClient.jsonHeaders,
      ),
    );
    return versionInfoResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<http.Response> sendMessage({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/contact"),
        headers: ApiClient.authHeaders,
        body: jsonEncode({
          "name": name,
          "email": email,
          "subject": subject,
          "message": message,
        }),
      ),
    );
  }

  Future<BlogListResponse> getBlogList() async {
    final http.Response response = await ApiClient.send(
      () => http.get(
        Uri.parse("${Constants.BASE_URL}/blogs"),
        headers: ApiClient.jsonHeaders,
      ),
    );
    return blogListResponseFromJson(ApiClient.jsonBody(response));
  }
}
