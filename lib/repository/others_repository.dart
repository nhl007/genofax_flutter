import 'dart:convert';

import 'package:genofax_flutter/model/blog.dart';
import 'package:http/http.dart' as http;

import '../model/faq_item.dart';
import '../model/version_info.dart';
import '../utils/constants.dart';
import '../utils/variables.dart';

class OthersRepository {
  Future<FaqListResponse> getFaqList({required String type, required String locale}) async {
    var authHeaders = {"Accept": "*/*", "Content-Type": "application/json", "Authorization": "Bearer ${Variables.authToken}"};
    Uri url = Uri.parse("${Constants.BASE_URL}/faqs?type=$type&locale=$locale");
    final response = await http.get(url, headers: authHeaders);
    return faqListResponseFromJson(response.body);
  }

  Future<VersionInfoResponse> getVersionInfo() async {
    Uri url = Uri.parse("${Constants.BASE_URL}/app/version/genofax/ios");
    final response = await http.get(url);
    return versionInfoResponseFromJson(response.body);
  }

  Future<http.Response> sendMessage({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}",
    };

    var postBody = jsonEncode({
      "name": name,
      "email": email,
      "subject": subject,
      "message": message,
    });

    Uri url = Uri.parse("${Constants.BASE_URL}/contact");
    final response = await http.post(url, headers: authHeaders, body: postBody);

    return response;
  }

  Future<BlogListResponse> getBolgList() async {
    Uri url = Uri.parse("${Constants.BASE_URL}/blogs");
    final response = await http.get(url);
    return blogListResponseFromJson(response.body);
  }
}
