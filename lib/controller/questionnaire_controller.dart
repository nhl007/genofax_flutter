import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/repository/questionnaire_repository.dart';
import 'package:get/get.dart';

class QuestionnaireController extends GetxController {
  var questionModuleList = <QuestionModuleItem>[].obs;
  var questionnaireList = <QuestionItem>[].obs;

  void fetchQuestionModuleList() async {
    var questionModuleListResponse =
        await QuestionnaireRepository().getQuestionModuleList();
    questionModuleList.value = questionModuleListResponse.data;
  }

  void fetchQuestionnaireList({required int moduleId}) async {
    questionnaireList.value = [];
    var questionnaireListResponse = await QuestionnaireRepository()
        .getQuestionnaireList(moduleId: moduleId);
    questionnaireList.value = questionnaireListResponse.data;
  }
}
