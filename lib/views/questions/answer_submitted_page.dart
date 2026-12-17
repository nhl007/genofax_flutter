import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/questions/questionnaire_page.dart';
import 'package:get/get.dart';

import '../../controller/questionnaire_controller.dart';

class AnswerSubmittedPage extends StatefulWidget {
  final int moduleId;
  final int kitId;
  final String kitCode;
  final String finishedModule;
  final bool isLastModule;

  const AnswerSubmittedPage({
    super.key,
    required this.moduleId,
    required this.kitId,
    required this.kitCode,
    required this.finishedModule,
    required this.isLastModule,
  });

  @override
  State<AnswerSubmittedPage> createState() => _AnswerSubmittedPageState();
}

class _AnswerSubmittedPageState extends State<AnswerSubmittedPage> {
  var questionnaireController = Get.put(QuestionnaireController());

  String? nextModuleName;
  int? nextModuleId;
  QuestionModuleItem? questionModule;
  bool isLastModule = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      questionnaireController.fetchQuestionModuleList(kitId: widget.kitId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: GetX<QuestionnaireController>(
        builder: (controller) {
          _findNextQuestionModule(questionnaireController.mainModuleList,
              questionnaireController.followupModuleList);
          return SafeArea(
            child: Padding(
            padding: const EdgeInsets.all(
              Dimens.marginRegular,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle,
                  size: 120,
                  color: theme.colorScheme.colorSuccess,
                ),
                const SizedBox(
                  height: 50,
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: "Thank you for completing ",
                      ),
                      TextSpan(
                        text: widget.finishedModule,
                        style: CommonTextStyle.bodyMedium.copyWith(
                          color: theme.colorScheme.colorTextBody,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const TextSpan(
                        text:
                            ". Please proceed to answering the remaining modules.",
                      )
                    ],
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(
                  height: 50,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: MaterialButton(
                        elevation: Dimens.cardElevationRegular,
                        hoverElevation: 0,
                        focusElevation: 0,
                        highlightElevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            Dimens.cornerRadiusRegular,
                          ),
                        ),
                        color: theme.colorScheme.colorBackgroundButton,
                        onPressed: () {
                          Navigator.of(context).pop({'isSubmitted': true});
                        },
                        child: Text(
                          "Back to Modules",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                    ),
                    Visibility(
                      visible: !widget.isLastModule,
                      child: const SizedBox(
                        width: Dimens.marginRegular,
                      ),
                    ),
                    Visibility(
                      visible: !widget.isLastModule,
                      child: Expanded(
                        child: MaterialButton(
                          elevation: Dimens.cardElevationRegular,
                          hoverElevation: 0,
                          focusElevation: 0,
                          highlightElevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              Dimens.cornerRadiusRegular,
                            ),
                          ),
                          onPressed: () {
                            if (nextModuleId == null &&
                                nextModuleName == null) {
                              Navigator.of(context).pop({'isSubmitted': true});
                            } else {
                              Navigator.of(context).pop({'isSubmitted': true});
                              Get.to(() => QuestionnairePage(
                                    questionModule: questionModule!,
                                    kitId: widget.kitId,
                                    kitCode: widget.kitCode,
                                    isLastModule: isLastModule,
                                  ));
                            }
                          },
                          color: theme.colorScheme.colorPrimary,
                          child: Text(
                            "Go to Next Module",
                            textAlign: TextAlign.center,
                            style: CommonTextStyle.titleSmall.copyWith(
                              color: theme.colorScheme.colorTextInverse,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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
        isLastModule = index == mergedModules.length - 1;
        break;
      }
    }
  }
}
