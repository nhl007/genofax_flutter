import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/questions/questionnaire_page.dart';
import 'package:get/get.dart';

import '../../controller/questionnaire_controller.dart';

class AnswerSubmittedPage extends StatefulWidget {
  final int moduleId;
  final int kitId;
  final String kitCode;

  const AnswerSubmittedPage({
    super.key,
    required this.moduleId,
    required this.kitId,
    required this.kitCode,
  });

  @override
  State<AnswerSubmittedPage> createState() => _AnswerSubmittedPageState();
}

class _AnswerSubmittedPageState extends State<AnswerSubmittedPage> {
  var questionnaireController = Get.put(QuestionnaireController());

  String? nextModuleName;
  int? nextModuleId;
  QuestionModuleItem? questionModule;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      questionnaireController.fetchQuestionModuleList(kitId: widget.kitId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: GetX<QuestionnaireController>(
        builder: (controller) {
          _findNextQuestionModule(questionnaireController.mainModuleList,
              questionnaireController.followupModuleList);
          return Padding(
            padding: EdgeInsets.all(
              MyTheme.marginExtraLarge,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/icons/ic_check_badge.png",
                  color: MyTheme.colorPrimary,
                  height: 200,
                  width: 200,
                ),
                SizedBox(
                  height: MyTheme.marginLarge,
                ),
                Text(
                  "Thank you for submitting your answers. We appreciate your completion of all the modules.",
                  style: textStyleRegular.copyWith(
                    color: MyTheme.colorTextDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: MyTheme.marginExtraLarge,
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: MyTheme.marginSmall),
                  child: Column(
                    children: [
                      OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).pop({'isSubmitted': true});
                        },
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          side: BorderSide(
                            width: 1.0,
                            color: MyTheme.colorTextDark,
                          ),
                          minimumSize: const Size.fromHeight(45),
                        ),
                        child: Text(
                          "Back to Modules",
                          style: TextStyle(
                            color: MyTheme.colorTextDark,
                            fontSize: MyTheme.textSizeSmall,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                      MaterialButton(
                        onPressed: () {
                          if (nextModuleId == null && nextModuleName == null) {
                            Navigator.of(context).pop({'isSubmitted': true});
                          } else {
                            Navigator.of(context).pop({'isSubmitted': true});
                            Get.to(
                              () => QuestionnairePage(
                                questionModule: questionModule!,
                                kitId: widget.kitId,
                                kitCode: widget.kitCode,
                              ),
                            );
                          }
                        },
                        elevation: 0,
                        hoverElevation: 0,
                        focusElevation: 0,
                        highlightElevation: 0,
                        color: MyTheme.colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minWidth: double.infinity,
                        height: 45,
                        child: Text(
                          "Goto Next Module",
                          style: TextStyle(
                            color: MyTheme.white,
                            fontSize: MyTheme.textSizeSmall,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  void _findNextQuestionModule(List<QuestionModuleItem> mainModuleList,
      List<QuestionModuleItem> followupModuleList) {
    // merge two module into an array list
    var mergedModules = <QuestionModuleItem>[];
    mergedModules.addAll(mainModuleList);
    mergedModules.addAll(followupModuleList);

    // get current module index from mergedModules
    var currentModuleIndex =
        mergedModules.indexWhere((module) => module.id == widget.moduleId);

    // find unanswered next module
    for (int index = 0; index < mergedModules.length; index++) {
      if (index > currentModuleIndex && !mergedModules[index].is_answered) {
        questionModule = mergedModules[index];
        nextModuleId = mergedModules[index].id;
        nextModuleName = mergedModules[index].name;
        break;
      }
    }
  }
}
