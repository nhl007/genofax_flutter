import 'package:genofax_flutter/controller/api_state_mixin.dart';
import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/repository/questionnaire_repository.dart';
import 'package:get/get.dart';

class QuestionnaireController extends GetxController with ApiStateMixin {
  var mainModuleList = <QuestionModuleItem>[].obs;
  var followupModuleList = <QuestionModuleItem>[].obs;
  var questionnaireList = <QuestionItem>[].obs;
  var questionCount = 0.obs;
  var answerCount = 0.obs;

  Future<void> fetchQuestionModuleList({required int kitId}) {
    mainModuleList.value = <QuestionModuleItem>[];
    return guard(() async {
      final QuestionModuleResponse response =
          await QuestionnaireRepository().getQuestionModuleList(kitId);
      mainModuleList.value = response.data.modules;
      followupModuleList.value = response.data.followupModules;
      _recountQuestions();
    }, reason: 'GET /modules');
  }

  Future<void> fetchQuestionnaireList({
    required int moduleId,
    required int kitId,
  }) {
    questionnaireList.value = <QuestionItem>[];
    return guard(() async {
      final QuestionListResponse response = await QuestionnaireRepository()
          .getQuestionnaireList(moduleId: moduleId, kitId: kitId);
      questionnaireList.value = response.data;
    }, reason: 'GET /questions');
  }

  void _recountQuestions() {
    questionCount.value = 0;
    answerCount.value = 0;
    for (final QuestionModuleItem module in <QuestionModuleItem>[
      ...mainModuleList,
      ...followupModuleList,
    ]) {
      questionCount.value += module.questionsCount;
      if (module.is_answered) {
        answerCount.value += module.questionsCount;
      }
    }
  }
}
