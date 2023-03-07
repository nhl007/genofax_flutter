import 'package:http/http.dart' as http;

import '../model/faq_item.dart';
import '../utils/constants.dart';
import '../utils/variables.dart';

class FaqRepository {
  Future<FaqListResponse> getFaqList({required String type}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/faqs?type=$type");
    final response = await http.get(url, headers: authHeaders);
    return faqListResponseFromJson(response.body);
  }
}
