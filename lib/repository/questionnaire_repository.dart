import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:http/http.dart' as http;

import '../utils/constants.dart';

class QuestionnaireRepository {
  Future<QuestionModuleResponse> getQuestionModuleList(int kitId) async {
    final http.Response response = await ApiClient.send(
      () => http.get(
        Uri.parse("${Constants.BASE_URL}/modules/$kitId"),
        headers: ApiClient.authHeaders,
      ),
    );
    return questionModuleResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<QuestionListResponse> getQuestionnaireList({
    required int moduleId,
    required int kitId,
  }) async {
    final http.Response response = await ApiClient.send(
      () => http.get(
        Uri.parse("${Constants.BASE_URL}/questions/$moduleId/$kitId"),
        headers: ApiClient.authHeaders,
      ),
    );
    return questionListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<http.Response> submitAnswers({required String answers}) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/answers/store"),
        headers: ApiClient.authHeaders,
        body: answers,
      ),
    );
  }
}
