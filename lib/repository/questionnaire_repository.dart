import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:http/http.dart' as http;

import '../utils/constants.dart';
import '../utils/variables.dart';

class QuestionnaireRepository {
  static var client = http.Client();

  Future<QuestionModuleResponse> getQuestionModuleList(kitId) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/modules/$kitId");
    final response = await http.get(url, headers: authHeaders);
    return questionModuleResponseFromJson(response.body);
  }

  Future<QuestionListResponse> getQuestionnaireList(
      {required int moduleId, required int kitId}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/questions/$moduleId/$kitId");
    final response = await http.get(url, headers: authHeaders);
    return questionListResponseFromJson(response.body);
  }

  Future<http.Response> submitAnswers(
      {required String answers}) async {
    var authHeaders = {
      "Accept": "application/json",
      "Authorization": "Bearer ${Variables.authToken}",
      "Content-Type": "application/json"
    };
    print(answers);
    Uri url = Uri.parse("${Constants.BASE_URL}/answers/store");
    final response = await http.post(url, headers: authHeaders, body: answers);
    return response;
  }
}
