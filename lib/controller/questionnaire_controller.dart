import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/repository/questionnaire_repository.dart';
import 'package:get/get.dart';

class QuestionnaireController extends GetxController {
  var mainModuleList = <QuestionModuleItem>[].obs;
  var followupModuleList = <QuestionModuleItem>[].obs;
  var questionnaireList = <QuestionItem>[].obs;
  var questionCount = 0.obs;
  var answerCount = 0.obs;

  void fetchQuestionModuleList({required int kitId}) async {
    mainModuleList.value = [];
    var questionModuleListResponse =
        await QuestionnaireRepository().getQuestionModuleList(kitId);
    mainModuleList.value = questionModuleListResponse.data.modules;
    followupModuleList.value = questionModuleListResponse.data.followupModules;

    questionCount.value = 0;
    answerCount.value = 0;

    for (var element in mainModuleList.value) {
      questionCount.value += element.questionsCount;
      if (element.is_answered) {
        answerCount.value += element.questionsCount;
      }
    }

    if (followupModuleList.value.isNotEmpty) {
      for (var element in followupModuleList.value) {
        questionCount.value += element.questionsCount;
        if (element.is_answered) {
          answerCount.value += element.questionsCount;
        }
      }
    }
  }

  void fetchQuestionnaireList(
      {required int moduleId, required int kitId}) async {
    questionnaireList.value = [];
    var questionnaireListResponse = await QuestionnaireRepository()
        .getQuestionnaireList(moduleId: moduleId, kitId: kitId);
    questionnaireList.value = questionnaireListResponse.data;
  }
}
