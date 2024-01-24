import 'package:http/http.dart' as http;

import '../model/faq_item.dart';
import '../model/version_info.dart';
import '../utils/constants.dart';
import '../utils/variables.dart';

class FaqRepository {
  Future<FaqListResponse> getFaqList({required String type, required String locale}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/faqs?type=$type&locale=$locale");
    final response = await http.get(url, headers: authHeaders);
    return faqListResponseFromJson(response.body);
  }

  Future<VersionInfoResponse> getVersionInfo() async {
    Uri url = Uri.parse("${Constants.BASE_URL}/app/version/genofax/ios");
    final response = await http.get(url);
    return versionInfoResponseFromJson(response.body);
  }
}
