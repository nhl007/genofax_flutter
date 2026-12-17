import 'dart:collection';
import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/answer_item.dart';
import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/model/question_module_item.dart';
import 'package:genofax_flutter/repository/questionnaire_repository.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/custom_stack.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/views/questions/answer_submitted_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/progressbar_with_text.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/questionnaire_controller.dart';
import '../../theme/text_theme.dart';
import '../../widgets/input_field.dart';

class QuestionnairePage extends StatefulWidget {
  final QuestionModuleItem questionModule;
  final int kitId;
  final String kitCode;
  final bool isLastModule;

  const QuestionnairePage({
    Key? key,
    required this.questionModule,
    required this.kitId,
    required this.kitCode,
    required this.isLastModule,
  }) : super(key: key);

  @override
  State<QuestionnairePage> createState() => _QuestionnairePageState();
}

class _QuestionnairePageState extends State<QuestionnairePage> {
  var questionnaireController = Get.put(QuestionnaireController());
  final TextEditingController answerEditingController = TextEditingController();
  final TextEditingController firstNameEditingController = TextEditingController();
  final TextEditingController middleNameEditingController = TextEditingController();
  final TextEditingController lastNameEditingController = TextEditingController();
  final TextEditingController feetEditingController = TextEditingController();
  final TextEditingController inchEditingController = TextEditingController();
  final TextEditingController otherEditingController = TextEditingController();
  final List<TextEditingController> _multipleLineControllers = [];
  bool _showPlusButton = true;
  DateTime? _selectedDate;
  var currentQuestionPos = 0;
  int? nextQuestionId;
  int? jumpToQuestionId;
  var totalQuestions = 0;
  var isQuestionsEnd = false;
  var isFinished = false;
  var isOtherChecked = false;
  Option? selectedItem;
  String? countrySelectedItem;
  String otherValue = "Please specify";
  QuestionItem? currentQuestion;
  var optionList = <Option>[];
  var optionTextList = <String>[];
  var optionMap = HashMap<String, bool>();
  int selectedItemIndex = -1;

  //for table type question
  List<List<bool>> tableAnswer = [];

  //for answers
  var currentQuestionId = 0;
  var answer = "";
  var answerType = "";
  var answerItemList = <String>[];

  var answerList = <AnswerItem>[];

  var questionStack = CustomStack<int>();
  final Map<String, TextEditingController> _controllers = HashMap();
  HashMap<String, String?> othersMap = HashMap();

  @override
  void initState() {
    super.initState();
    questionnaireController.fetchQuestionnaireList(
      moduleId: widget.questionModule.id,
      kitId: widget.kitId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Questionnaires",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GetX<QuestionnaireController>(
                builder: (controller) {
                  var questionList = questionnaireController.questionnaireList;
                  totalQuestions = questionList.length;
                  if (totalQuestions == 0) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.8,
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: theme.colorScheme.colorPrimary,
                        ),
                      ),
                    );
                  } else {
                    if (!isQuestionsEnd) {
                      isFinished = !_hasNextQuestionById(questionList[currentQuestionPos].nextQuestionId);
                      isQuestionsEnd = isFinished;
                    }
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: Dimens.marginRegular,
                        ),
                        CustomCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.questionModule.name,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(
                                height: Dimens.marginExtraSmall,
                              ),
                              Text(
                                widget.questionModule.shortDetails,
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(
                                height: Dimens.marginExtraSmall,
                              ),
                              Text(
                                widget.questionModule.details,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: Dimens.marginRegular,
                        ),
                        ProgressbarWithText(
                          percentage: (currentQuestionPos / totalQuestions) * 100,
                        ),
                        const SizedBox(
                          height: Dimens.marginRegular,
                        ),
                        CustomCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Dimens.marginSmall,
                            vertical: Dimens.marginExtraSmall,
                          ),
                          backgroundColor: theme.colorScheme.colorBackgroundTertiary,
                          child: Text(
                            "Question ${currentQuestionPos + 1}",
                            textAlign: TextAlign.center,
                            style: CommonTextStyle.titleSmall.copyWith(
                              color: theme.colorScheme.colorTextBody,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: Dimens.marginRegular,
                        ),
                        CustomCard(
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Visibility(
                                    visible: questionList[currentQuestionPos].isOptional ? false : true,
                                    child: Text(
                                      questionList.isNotEmpty ? "*" : "",
                                      style: CommonTextStyle.bodyMedium.copyWith(
                                        color: theme.colorScheme.colorWarning,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      questionList.isNotEmpty ? questionList[currentQuestionPos].title : "",
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ),
                                ],
                              ),
                              Visibility(
                                visible: questionList[currentQuestionPos].optionalSubtitle != null,
                                child: const SizedBox(
                                  height: Dimens.marginExtraSmall,
                                ),
                              ),
                              Visibility(
                                visible: questionList[currentQuestionPos].optionalSubtitle != null,
                                child: Text(
                                  questionList.isNotEmpty ? questionList[currentQuestionPos].optionalSubtitle.toString() : "",
                                  textAlign: TextAlign.start,
                                  style: CommonTextStyle.bodySmall.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: Dimens.marginRegular,
                              ),
                              _showOptionsOrInput(
                                questionList[currentQuestionPos],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: Dimens.marginRegular,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: MaterialButton(
                                elevation: questionStack.isEmpty ? 0 : Dimens.cardElevationRegular,
                                hoverElevation: 0,
                                focusElevation: 0,
                                highlightElevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    Dimens.cornerRadiusRegular,
                                  ),
                                ),
                                color: questionStack.isEmpty
                                    ? theme.colorScheme.colorBackgroundDisabled
                                    : theme.colorScheme.colorBackgroundButton,
                                onPressed: () {
                                  if (questionStack.isEmpty) return;
                                  setState(() {
                                    var questionId = questionStack.pop();
                                    var question = questionnaireController.questionnaireList.where((e) => e.id == questionId);
                                    currentQuestionPos = questionnaireController.questionnaireList.indexOf(question.first);
                                    nextQuestionId = null;
                                    selectedItem = null;
                                    countrySelectedItem = null;
                                    answer = "";
                                    answerType = "";
                                    answerItemList.clear();
                                    answerEditingController.clear();
                                    tableAnswer.clear();
                                    optionTextList.clear();
                                    isQuestionsEnd = false;
                                  });
                                },
                                child: Text(
                                  "Previous",
                                  textAlign: TextAlign.center,
                                  style: CommonTextStyle.bodyMedium.copyWith(
                                    color: questionStack.isEmpty
                                        ? theme.colorScheme.colorTextDisabled
                                        : theme.colorScheme.colorPrimary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: Dimens.marginSmall,
                            ),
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
                                onPressed: () {
                                  setState(() {
                                    isOtherChecked = othersMap.isNotEmpty;
                                    otherValue = "Please specify";
                                    othersMap.forEach((key, value) {
                                      TextEditingController? controller = _controllers[key];
                                      var text = controller?.text ?? "";
                                      othersMap[key] = text;
                                      if (text.isEmpty) {
                                        otherValue = "";
                                      }
                                    });

                                    isQuestionsEnd = currentQuestionPos == totalQuestions - 1;
                                    if (isFinished) {
                                      if (currentQuestion?.type == "table" &&
                                          currentQuestion?.maxSelect != null &&
                                          !isAtLeastOneCheckedInAllRows(tableAnswer)) {
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please select any of the options from each row.",
                                        );
                                      } else if (currentQuestion?.type == "multiple" &&
                                          (currentQuestion?.maxSelect ?? answerItemList.length) > answerItemList.length) {
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please select at least ${currentQuestion?.maxSelect} options",
                                        );
                                      } else if (currentQuestion?.type == "multiple-line") {
                                        if (_isRowTextValueEmpty()) {
                                          context.showSnackBar(
                                            title: "Answer Required",
                                            message: "All fields are required",
                                          );
                                        } else {
                                          answerItemList.addAll(_getTextFieldValues());
                                          _collectAndSaveAnswer(true);
                                        }
                                      } else {
                                        _collectAndSaveAnswer(true);
                                      }
                                    } else if (currentQuestionPos < totalQuestions - 1) {
                                      if (answer.isEmpty) {
                                        answer = answerEditingController.text.toString();
                                      }
                                      if (questionList[currentQuestionPos].isOptional) {
                                        if (currentQuestion?.type == "multiple-line") {
                                          answerItemList.addAll(_getTextFieldValues());
                                        }
                                        questionStack.push(currentQuestionId);
                                        _collectAndSaveAnswer(false);
                                        _verifyNextQuestion(nextQuestionId);
                                        nextQuestionId = null;
                                        selectedItem = null;
                                        countrySelectedItem = null;
                                        tableAnswer.clear();
                                        optionTextList.clear();
                                      } else if (answer.isEmpty && currentQuestion?.type == "name") {
                                        var firstName = firstNameEditingController.text.toString().trim();
                                        var middleName = middleNameEditingController.text.toString().trim();
                                        var lastName = lastNameEditingController.text.toString().trim();

                                        if (firstName.isEmpty) {
                                          context.showSnackBar(
                                            title: "First name required",
                                            message: "Please enter first name",
                                          );
                                        } else if (lastName.isEmpty) {
                                          context.showSnackBar(
                                            title: "Last name required",
                                            message: "Please enter last name",
                                          );
                                        } else {
                                          questionStack.push(currentQuestionId);

                                          answer = "Firstname->$firstName;Middlename->$middleName;Lastname->$lastName";
                                          _collectAndSaveAnswer(false);
                                          _verifyNextQuestion(nextQuestionId);
                                          nextQuestionId = null;
                                          selectedItem = null;
                                          countrySelectedItem = null;
                                          tableAnswer.clear();
                                          optionTextList.clear();
                                        }
                                      } else if (currentQuestion?.type == "height") {
                                        var feet = feetEditingController.text.toString();
                                        var inch = inchEditingController.text.toString();
                                        if (feet.isEmpty || inch.isEmpty) {
                                          context.showSnackBar(
                                            title: "Answer Required",
                                            message: "Please type your answer",
                                          );
                                        } else if (int.parse(feet) < 1 || int.parse(feet) > 10) {
                                          context.showSnackBar(
                                            title: "Error",
                                            message: "Feet value must be less then or equal to 10",
                                          );
                                        } else if (int.parse(inch) < 0 || int.parse(inch) > 11) {
                                          context.showSnackBar(
                                            title: "Error",
                                            message: "Inch value must be less then or equal to 11",
                                          );
                                        } else {
                                          questionStack.push(currentQuestionId);

                                          answer = "Feet->$feet;Inch->$inch";
                                          _collectAndSaveAnswer(false);
                                          _verifyNextQuestion(nextQuestionId);
                                          nextQuestionId = null;
                                          selectedItem = null;
                                          countrySelectedItem = null;
                                          tableAnswer.clear();
                                          optionTextList.clear();
                                        }
                                      } else if (currentQuestion?.type == "length" ||
                                          currentQuestion?.type == "mass" ||
                                          currentQuestion?.type == "duration") {
                                        answer = answerEditingController.text.toString();
                                        if (answer.isEmpty) {
                                          context.showSnackBar(
                                            title: "Answer Required",
                                            message: "Please type / or select your answer",
                                          );
                                        } else {
                                          questionStack.push(currentQuestionId);
                                          answer = "$answer ${answerType.toLowerCase()}";
                                          _collectAndSaveAnswer(false);
                                          _verifyNextQuestion(nextQuestionId);
                                          nextQuestionId = null;
                                          selectedItem = null;
                                          countrySelectedItem = null;
                                          tableAnswer.clear();
                                          optionTextList.clear();
                                        }
                                      } else if (currentQuestion?.type == "select" && selectedItem?.extraInfo == "text box") {
                                        answer = "$answer->${otherEditingController.text.toString()}";
                                        questionStack.push(currentQuestionId);
                                        _collectAndSaveAnswer(false);
                                        _verifyNextQuestion(nextQuestionId);
                                        nextQuestionId = null;
                                        selectedItem = null;
                                        countrySelectedItem = null;
                                        tableAnswer.clear();
                                        optionTextList.clear();
                                        /*if (otherEditingController.text.toString().isEmpty) {
                                              context.showSnackBar(
                                                title: "Answer Required",
                                                message: "Please specify in the text box",
                                              );
                                            } else {
                                              answer = "$answer->${otherEditingController.text.toString()}";
                                              questionStack.push(currentQuestionId);
                                              _collectAndSaveAnswer(false);
                                              _verifyNextQuestion(selectedOptionPos);
                                              selectedOptionPos = null;
                                              selectedItem = null;
                                              countrySelectedItem = null;
                                              tableAnswer.clear();
                                            }*/
                                      }
                                      /*else if (currentQuestion?.type == "multiple" &&
                                              isOtherChecked &&
                                              otherValue.isEmpty) {
                                            context.showSnackBar(
                                              title: "Answer Required",
                                              message: "Please specify in the text box",
                                            );
                                          } */
                                      else if (currentQuestion?.type == "multiple" &&
                                          (currentQuestion?.maxSelect ?? answerItemList.length) > answerItemList.length) {
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please select at least ${currentQuestion?.maxSelect} options",
                                        );
                                      } else if (currentQuestion?.type == "table" &&
                                          currentQuestion?.maxSelect != null &&
                                          !isAtLeastOneCheckedInAllRows(tableAnswer)) {
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please select any of the options from each row.",
                                        );
                                      } else if (currentQuestion?.type == "multiple-line") {
                                        if (_isRowTextValueEmpty()) {
                                          context.showSnackBar(
                                            title: "Answer Required",
                                            message: "All fields are required",
                                          );
                                        } else {
                                          answerItemList.addAll(_getTextFieldValues());
                                          questionStack.push(currentQuestionId);
                                          _collectAndSaveAnswer(false);
                                          _verifyNextQuestion(nextQuestionId);
                                          nextQuestionId = null;
                                          selectedItem = null;
                                          countrySelectedItem = null;
                                          tableAnswer.clear();
                                          optionTextList.clear();
                                          _multipleLineControllers.clear();
                                        }
                                      } else if (answer.isEmpty && answerItemList.isEmpty) {
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please type / or select your answer",
                                        );
                                      } else {
                                        questionStack.push(currentQuestionId);
                                        _collectAndSaveAnswer(false);
                                        _verifyNextQuestion(nextQuestionId);
                                        nextQuestionId = null;
                                        selectedItem = null;
                                        countrySelectedItem = null;
                                        tableAnswer.clear();
                                        optionTextList.clear();
                                      }
                                    } else {
                                      if (answer.isEmpty) {
                                        answer = answerEditingController.text.toString();
                                      }

                                      if (questionList[currentQuestionPos].isOptional) {
                                        _collectAndSaveAnswer(true);
                                        nextQuestionId = null;
                                        selectedItem = null;
                                        countrySelectedItem = null;
                                        tableAnswer.clear();
                                        optionTextList.clear();
                                        _multipleLineControllers.clear();
                                      } else if (currentQuestion?.type == "multiple-line") {
                                        if (_isRowTextValueEmpty()) {
                                          context.showSnackBar(
                                            title: "Answer Required",
                                            message: "All fields are required",
                                          );
                                        } else {
                                          answerItemList.addAll(_getTextFieldValues());
                                          _collectAndSaveAnswer(true);
                                          nextQuestionId = null;
                                          selectedItem = null;
                                          countrySelectedItem = null;
                                          tableAnswer.clear();
                                          optionTextList.clear();
                                          _multipleLineControllers.clear();
                                        }
                                      } else if (currentQuestion?.type == "table" &&
                                          currentQuestion?.maxSelect != null &&
                                          !isAtLeastOneCheckedInAllRows(tableAnswer)) {
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please select any of the options from each row.",
                                        );
                                      } else if (answer.isEmpty && answerItemList.isEmpty) {
                                        isQuestionsEnd = true;
                                        context.showSnackBar(
                                          title: "Answer Required",
                                          message: "Please type / or select your answer",
                                        );
                                      } else if (currentQuestion?.type == "length" ||
                                          currentQuestion?.type == "mass" ||
                                          currentQuestion?.type == "duration") {
                                        questionStack.push(currentQuestionId);
                                        answer = "$answer ${answerType.toLowerCase()}";
                                        _collectAndSaveAnswer(true);
                                      } else {
                                        questionStack.push(currentQuestionId);
                                        _collectAndSaveAnswer(true);
                                      }
                                    }
                                  });
                                },
                                color: theme.colorScheme.colorPrimary,
                                child: Text(
                                  isQuestionsEnd ? "Submit" : "Next",
                                  textAlign: TextAlign.center,
                                  style: CommonTextStyle.bodyMedium.copyWith(
                                    color: theme.colorScheme.colorTextInverse,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  }
                },
              ),
              Visibility(
                visible: questionnaireController.questionnaireList.isNotEmpty
                    ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright &&
                        questionnaireController.questionnaireList[currentQuestionPos].type == "image"
                    : false,
                child: const SizedBox(
                  height: Dimens.marginRegular,
                ),
              ),
              Visibility(
                visible: questionnaireController.questionnaireList.isNotEmpty
                    ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright &&
                        questionnaireController.questionnaireList[currentQuestionPos].type == "image"
                    : false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimens.marginRegular,
                  ),
                  child: Text(
                    "Reprinted with permission from the Rome Foundation; all rights reserved.",
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Visibility(
                visible: questionnaireController.questionnaireList.isNotEmpty
                    ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright
                    : false,
                child: const SizedBox(
                  height: Dimens.marginSmall,
                ),
              ),
              Visibility(
                visible: questionnaireController.questionnaireList.isNotEmpty
                    ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright
                    : false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimens.marginRegular,
                  ),
                  child: Text(
                    "Copyright (or ©) 2016 Rome Foundation, Inc. All Rights Reserved.",
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
            ],
          ),
        ),
      ),
    );
  }

  _getNameInputField(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null) {
      var answerMap = HashMap<String, String>();
      var nameList = questionItem.answer!.answer.toString().split(";");
      for (var element in nameList) {
        answerMap[element.split("->")[0]] = element.split("->").length < 2 ? "" : element.split("->")[1];
      }

      firstNameEditingController.text = answerMap["Firstname"] ?? "";
      middleNameEditingController.text = answerMap["Middlename"] ?? "";
      lastNameEditingController.text = answerMap["Lastname"] ?? "";
    }

    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(
            Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: TextField(
            keyboardType: TextInputType.text,
            obscureText: false,
            maxLines: 1,
            style: theme.textTheme.bodyMedium,
            controller: firstNameEditingController,
            onTap: () => firstNameEditingController.selection = TextSelection(
              baseOffset: 0,
              extentOffset: firstNameEditingController.value.text.length,
            ),
            decoration: const InputDecoration.collapsed(
              hintText: "First name",
            ),
          ),
        ),
        const SizedBox(
          height: Dimens.marginExtraSmall,
        ),
        Container(
          padding: const EdgeInsets.all(
            Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: TextField(
            keyboardType: TextInputType.text,
            obscureText: false,
            maxLines: 1,
            style: theme.textTheme.bodyMedium,
            controller: middleNameEditingController,
            onTap: () => middleNameEditingController.selection = TextSelection(
              baseOffset: 0,
              extentOffset: middleNameEditingController.value.text.length,
            ),
            decoration: const InputDecoration.collapsed(
              hintText: "Middle name",
            ),
          ),
        ),
        const SizedBox(
          height: Dimens.marginExtraSmall,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(
            Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: TextField(
            keyboardType: TextInputType.text,
            obscureText: false,
            maxLines: 1,
            style: theme.textTheme.bodyMedium,
            controller: lastNameEditingController,
            onTap: () => lastNameEditingController.selection = TextSelection(
              baseOffset: 0,
              extentOffset: lastNameEditingController.value.text.length,
            ),
            decoration: const InputDecoration.collapsed(
              hintText: "Last name",
            ),
          ),
        ),
      ],
    );
  }

  _getInputField(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null) {
      answerEditingController.text = questionItem.answer!.answer;
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.marginMedium,
        vertical: Dimens.marginSmall,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.colorTextInverse,
        border: Border.all(
          color: theme.colorScheme.colorTertiary,
          width: 0.1,
        ),
      ),
      child: TextField(
        keyboardType: TextInputType.text,
        obscureText: false,
        maxLines: 4,
        style: theme.textTheme.bodyMedium,
        controller: answerEditingController,
        onTap: () => answerEditingController.selection = TextSelection(
          baseOffset: 0,
          extentOffset: answerEditingController.value.text.length,
        ),
        decoration: const InputDecoration.collapsed(
          hintText: "Please type your answer",
        ),
      ),
    );
  }

  _getNumberTypeInputField(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null) {
      answerEditingController.text = questionItem.answer!.answer;
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: theme.colorScheme.colorTextInverse,
          border: Border.all(
            color: theme.colorScheme.colorTertiary,
            width: 0.1,
          )),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginMedium,
          vertical: Dimens.marginSmall,
        ),
        child: TextField(
          keyboardType: TextInputType.number,
          obscureText: false,
          maxLines: 1,
          style: theme.textTheme.bodyMedium,
          controller: answerEditingController,
          onTap: () => answerEditingController.selection = TextSelection(
            baseOffset: 0,
            extentOffset: answerEditingController.value.text.length,
          ),
          decoration: const InputDecoration.collapsed(
            hintText: "Please type your answer",
          ),
        ),
      ),
    );
  }

  _getDropDown(QuestionItem questionItem) {
    final theme = Theme.of(context);
    optionList = questionItem.options;
    if (optionTextList.isEmpty) {
      for (var element in optionList) {
        optionTextList.add(element.title ?? "");
      }
    }

    if (questionItem.answer != null && selectedItem == null) {
      answer = answer.isEmpty ? questionItem.answer!.answer : answer;
      if (answer.contains("->")) {
        otherEditingController.text = answer.split("->")[1];
        answer = answer.split("->")[0];
      }
      var answerPos = optionTextList.indexOf(answer);
      if (!answerPos.isNegative) {
        selectedItem = optionList[answerPos];
        nextQuestionId = selectedItem?.nextQuestionId;
        isFinished = !_hasNextQuestion(optionList.indexOf(selectedItem!));
      }
    } else {
      selectedItem.isBlank ?? questionItem.options[0];
    }

    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginMedium,
            vertical: Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: DropdownButton(
            padding: EdgeInsets.zero,
            underline: const SizedBox(),
            isExpanded: true,
            isDense: true,
            iconSize: 25,
            icon: Icon(
              Icons.keyboard_arrow_down_outlined,
              color: theme.colorScheme.colorPrimary,
            ),
            value: selectedItem,
            hint: Text(
              "Please select an option",
              style: CommonTextStyle.bodyMedium.copyWith(
                color: theme.colorScheme.colorTextDisabled,
              ),
            ),
            items: questionItem.options.map((optionItem) {
              return DropdownMenuItem(
                value: optionItem,
                child: Text(
                  optionItem.title!,
                  style: theme.textTheme.bodyMedium,
                ),
              );
            }).toList(),
            onChanged: (optionItem) {
              setState(() {
                selectedItem = optionItem!;
                nextQuestionId = optionItem.nextQuestionId;
                answer = selectedItem!.title!;
                isFinished = !_hasNextQuestion(optionList.indexOf(selectedItem!));
                isQuestionsEnd = isFinished;
              });
            },
          ),
        ),
        const SizedBox(
          height: Dimens.marginSmall,
        ),
        Visibility(
          visible: selectedItem?.extraInfo == "text box",
          child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: theme.colorScheme.colorTextInverse,
              borderRadius: const BorderRadius.all(
                Radius.circular(
                  Dimens.cornerRadiusRegular,
                ),
              ),
              border: Border.all(
                color: theme.colorScheme.colorTertiary,
                width: 0.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(
                Dimens.marginSmall,
              ),
              child: TextField(
                keyboardType: TextInputType.text,
                obscureText: false,
                maxLines: 1,
                style: theme.textTheme.bodyMedium,
                controller: otherEditingController,
                onTap: () => otherEditingController.selection = TextSelection(
                  baseOffset: 0,
                  extentOffset: otherEditingController.value.text.length,
                ),
                decoration: const InputDecoration.collapsed(
                  hintText: "Please specify",
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  _getDropDownWithImage(QuestionItem questionItem) {
    final theme = Theme.of(context);
    optionList = questionItem.options;
    if (optionTextList.isEmpty) {
      for (var element in optionList) {
        optionTextList.add(element.title ?? "");
      }
    }

    if (questionItem.answer != null && selectedItem == null) {
      answer = answer.isEmpty ? questionItem.answer!.answer : answer;
      var answerPos = optionTextList.indexOf(answer);
      if (!answerPos.isNegative) {
        selectedItem = optionList[answerPos];
        nextQuestionId = selectedItem?.nextQuestionId;
      }
    } else {
      selectedItem.isBlank ?? questionItem.options[0];
    }

    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.45,
          child: CachedNetworkImage(
            imageUrl: questionItem.document?.source_path ?? "",
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            placeholder: (context, url) => Image.asset("assets/images/image_placeholder.png"),
            errorWidget: (context, url, error) => Image.asset("assets/images/image_placeholder.png"),
          ),
        ),
        const SizedBox(
          height: Dimens.marginSmall,
        ),
        Text(
          questionItem.document?.note ?? "",
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(
          height: Dimens.marginSmall,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginMedium,
            vertical: Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: DropdownButton(
            value: selectedItem,
            underline: const SizedBox(),
            isExpanded: true,
            isDense: true,
            iconSize: 25,
            icon: Icon(
              Icons.keyboard_arrow_down_outlined,
              color: theme.colorScheme.primary,
            ),
            hint: Text(
              "Please select an option",
              style: CommonTextStyle.bodyMedium.copyWith(
                color: theme.colorScheme.colorTextDisabled,
              ),
            ),
            items: questionItem.options.map((optionItem) {
              return DropdownMenuItem(
                value: optionItem,
                child: Text(
                  optionItem.title!,
                  style: theme.textTheme.bodyMedium,
                ),
              );
            }).toList(),
            onChanged: (optionItem) {
              setState(() {
                selectedItem = optionItem!;
                nextQuestionId = optionItem.nextQuestionId;
                answer = selectedItem!.title!;
              });
            },
          ),
        ),
      ],
    );
  }

  _getCountryDropDown(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null && countrySelectedItem == null) {
      answer = answer.isEmpty ? questionItem.answer!.answer : answer;
      var answerPos = Constants.countryList.indexOf(answer);
      if (!answerPos.isNegative) {
        countrySelectedItem = Constants.countryList[answerPos];
      }
    } else {
      countrySelectedItem.isBlank ?? Constants.countryList[0];
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.marginMedium,
        vertical: Dimens.marginSmall,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.colorTextInverse,
        border: Border.all(
          color: theme.colorScheme.colorTertiary,
          width: 0.1,
        ),
      ),
      child: DropdownButton(
        value: countrySelectedItem,
        underline: const SizedBox(),
        isExpanded: true,
        isDense: true,
        iconSize: 25,
        icon: Icon(
          Icons.keyboard_arrow_down_outlined,
          color: theme.colorScheme.colorPrimary,
        ),
        hint: Text(
          "Please select an option",
          style: CommonTextStyle.bodyMedium.copyWith(
            color: theme.colorScheme.colorTextDisabled,
          ),
        ),
        items: Constants.countryList.map((optionItem) {
          return DropdownMenuItem(
            value: optionItem,
            child: Text(
              optionItem,
              style: theme.textTheme.bodyMedium,
            ),
          );
        }).toList(),
        onChanged: (optionItem) {
          setState(() {
            countrySelectedItem = optionItem;
            answer = optionItem.toString();
          });
        },
      ),
    );
  }

  _getHeightLayout(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null) {
      var answerMap = HashMap<String, String>();
      var height = questionItem.answer!.answer.toString().split(";");
      for (var element in height) {
        answerMap[element.split("->")[0]] = element.split("->").length < 2 ? "" : element.split("->")[1];
      }

      feetEditingController.text = answerMap["Feet"] ?? "";
      inchEditingController.text = answerMap["Inch"] ?? "";
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: 70,
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(
              Dimens.marginSmall,
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              obscureText: false,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
              controller: feetEditingController,
              onTap: () => feetEditingController.selection = TextSelection(
                baseOffset: 0,
                extentOffset: feetEditingController.value.text.length,
              ),
              decoration: const InputDecoration.collapsed(
                hintText: "1 to 10",
              ),
            ),
          ),
        ),
        const SizedBox(
          width: Dimens.marginExtraSmall,
        ),
        Text(
          "Feet",
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(
          width: Dimens.marginMedium,
        ),
        Container(
          width: 70,
          padding: const EdgeInsets.all(
            Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: TextField(
            keyboardType: TextInputType.number,
            obscureText: false,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
            controller: inchEditingController,
            onTap: () => inchEditingController.selection = TextSelection(
              baseOffset: 0,
              extentOffset: inchEditingController.value.text.length,
            ),
            decoration: const InputDecoration.collapsed(
              hintText: "0 to 11",
            ),
          ),
        ),
        const SizedBox(
          width: Dimens.marginExtraSmall,
        ),
        Text(
          "Inches",
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }

  _getToggleLayout(QuestionItem questionItem, List<String> labels) {
    final theme = Theme.of(context);
    if (questionItem.answer != null && answerType.isEmpty) {
      answerEditingController.text = questionItem.answer!.answer;

      answerEditingController.text = questionItem.answer!.answer.replaceAll(RegExp("[^.0-9]"), "");

      answerType = questionItem.answer!.answer.replaceAll(RegExp("[^A-Za-z]"), "").toLowerCase();
      if (!labels.contains(answerType.toUpperCase())) {
        answerType = labels.first.toLowerCase();
      }
    } else if (answerType.isEmpty) {
      answerType = labels.first.toLowerCase();
    }

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Dimens.marginMedium,
              vertical: Dimens.marginSmall,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.colorTextInverse,
              border: Border.all(
                color: theme.colorScheme.colorTertiary,
                width: 0.1,
              ),
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              obscureText: false,
              maxLines: 1,
              style: theme.textTheme.bodyMedium,
              controller: answerEditingController,
              onTap: () => answerEditingController.selection =
                  TextSelection(baseOffset: 0, extentOffset: answerEditingController.value.text.length),
              decoration: const InputDecoration.collapsed(
                hintText: "Please type your ans...",
              ),
            ),
          ),
        ),
        const SizedBox(
          width: Dimens.marginExtraSmall,
        ),
        Container(
          height: 41,
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginMedium,
            vertical: Dimens.marginSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorTextInverse,
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.1,
            ),
          ),
          child: DropdownButton(
            isDense: true,
            padding: EdgeInsets.zero,
            underline: const SizedBox(),
            iconSize: 25,
            icon: Icon(
              Icons.keyboard_arrow_down_outlined,
              color: theme.colorScheme.colorPrimary,
            ),
            value: answerType,
            items: labels.map((optionItem) {
              return DropdownMenuItem(
                value: optionItem.toLowerCase(),
                child: Text(
                  optionItem.toLowerCase(),
                  style: theme.textTheme.bodyMedium,
                ),
              );
            }).toList(),
            onChanged: (optionItem) {
              setState(() {
                answerType = optionItem!.toLowerCase();
              });
            },
          ),
        ),
      ],
    );
  }

  _showDatePickerLayout(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null) {
      answer = answer.isEmpty ? questionItem.answer!.answer : answer;
      _selectedDate = _selectedDate == null && answer.contains("-") ? DateFormat("yyyy-MM-dd").parse(answer) : DateTime.now();
    } else {
      _selectedDate = DateTime.now();
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: theme.colorScheme.colorTextInverse,
        border: Border.all(
          color: theme.colorScheme.colorTertiary,
          width: 0.1,
        ),
      ),
      child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginMedium,
            vertical: Dimens.marginSmall,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  answer.isEmpty ? "Select a date" : answer,
                  style: CommonTextStyle.bodyMedium.copyWith(
                    color: answer.isEmpty ? theme.colorScheme.colorTextDisabled : theme.colorScheme.colorTextBody,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _getDateFromUser,
                child: Icon(
                  Icons.calendar_month_outlined,
                  color: theme.colorScheme.colorTertiary,
                  size: 20,
                ),
              ),
            ],
          )),
    );
  }

  _getDateFromUser() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate!,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        setState(() {
          answer = "${_selectedDate!.year}-${_selectedDate!.month}-${_selectedDate!.day}";
        });
      });
    }
  }

  _getMultipleSelectableList(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null && optionMap.isEmpty) {
      var answerList = questionItem.answer!.answer.toString().split(";");
      for (var element in answerList) {
        if (element.trim().isNotEmpty && element.trim() != "_") {
          if (element.contains("->")) {
            answerItemList.add(element.split("->")[0].trim());
            optionMap[element.split("->")[0].trim()] = true;
            othersMap[element.split("->")[0].trim()] = element.split("->")[1].trim();
          } else {
            optionMap[element.trim()] = true;
            answerItemList.add(element);

            // For next followup question
            var optionItem = questionnaireController.questionnaireList[currentQuestionPos].options
                .firstWhere((optionElement) => optionElement.title == element);
            if (optionItem.extraInfo == "deselector") {
              selectedItem = optionItem;
            }
            if (optionItem.nextQuestionId != null) {
              if (nextQuestionId == null) {
                nextQuestionId = optionItem.nextQuestionId;
                jumpToQuestionId = optionItem.nextQuestionId;
              } else if (nextQuestionId! > optionItem.nextQuestionId!) {
                nextQuestionId = optionItem.nextQuestionId;
              } else {
                jumpToQuestionId = optionItem.nextQuestionId;
              }
            }
            _updateButtonText(nextQuestionId);
          }
        }
      }
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: questionItem.options.length,
      itemBuilder: (context, index) {
        var option = questionItem.options[index];

        TextEditingController controller;

        if (!_controllers.containsKey(option.title!.trim())) {
          controller = TextEditingController();
          _controllers[option.title!.trim()] = controller;
          controller.text = othersMap[option.title!.trim()] ?? "";
        } else {
          controller = _controllers[option.title!.trim()]!;
          controller.text = othersMap[option.title!.trim()] ?? "";
        }

        return CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: optionMap[option.title!.trim()] ?? false,
          activeColor: theme.colorScheme.colorSecondary,
          dense: true,
          side: BorderSide(
            color: selectedItem?.extraInfo == "deselector" && selectedItem?.title != option.title
                ? theme.colorScheme.colorTextDisabled
                : theme.colorScheme.colorTextBody,
            width: 1.0,
          ),
          onChanged: (bool? isChecked) {
            setState(() {
              if (isChecked! && option.extraInfo == "deselector") {
                answerItemList.clear();
                answerItemList.add(option.title!);
                optionMap.clear();
                optionMap[option.title!] = isChecked;
                selectedItem = option;
                selectedItemIndex = -1;
                nextQuestionId = option.nextQuestionId;
                _updateButtonText(nextQuestionId);
                return;
              } else if (!isChecked && option.extraInfo == "deselector") {
                selectedItem = null;
                othersMap.remove(option.title!.trim());
                answerItemList.remove(option.title!.trim());
              }
              if (selectedItem?.extraInfo == "deselector") {
                return;
              }
              selectedItemIndex = index;
              if (othersMap.isNotEmpty) {
                othersMap.forEach((key, value) {
                  othersMap[key] = _controllers[key]?.text;
                });
              }
              /*if (questionItem.maxSelect != null) {
                if (questionItem.maxSelect! > answerItemList.length) {
                  optionMap[option.title!.trim()] = isChecked;
                  if (isChecked) {
                    if (option.extraInfo == "text box") {
                      othersMap[option.title!.trim()] = null;
                    }
                    answerItemList.add(option.title!.trim());
                    selectedItem = option;
                  } else {
                    othersMap.remove(option.title!.trim());
                    answerItemList.remove(option.title!.trim());
                    selectedItem = null;
                  }
                  // For next followup question
                  if (option.nextQuestionId != null) {
                    if (nextQuestionId == null) {
                      nextQuestionId = option.nextQuestionId;
                      jumpToQuestionId = option.nextQuestionId;
                    } else if (nextQuestionId! > option.nextQuestionId!) {
                      nextQuestionId = option.nextQuestionId;
                    } else {
                      jumpToQuestionId = option.nextQuestionId;
                    }
                  }
                } else if (!isChecked) {
                  optionMap[option.title!.trim()] = false;
                  othersMap.remove(option.title!.trim());
                  answerItemList.remove(option.title!.trim());
                  selectedItem = null;
                  // For next followup question
                  if (nextQuestionId == option.nextQuestionId) {
                    nextQuestionId = jumpToQuestionId;
                  }
                }
              } else {}*/
              optionMap[option.title!.trim()] = isChecked;
              if (isChecked) {
                if (option.extraInfo == "text box") {
                  othersMap[option.title!.trim()] = null;
                }
                answerItemList.add(option.title!.trim());
                selectedItem = option;
                // For next followup question
                if (option.nextQuestionId != null) {
                  if (nextQuestionId == null) {
                    nextQuestionId = option.nextQuestionId;
                    jumpToQuestionId = option.nextQuestionId;
                  } else if (nextQuestionId! > option.nextQuestionId!) {
                    nextQuestionId = option.nextQuestionId;
                  } else {
                    jumpToQuestionId = option.nextQuestionId;
                  }
                }
              } else {
                othersMap.remove(option.title!.trim());
                answerItemList.remove(option.title!.trim());
                selectedItem = null;
                // For next followup question
                if (nextQuestionId == option.nextQuestionId) {
                  nextQuestionId = jumpToQuestionId;
                }
                if (answerItemList.isEmpty) {
                  nextQuestionId = null;
                }
              }

              _updateButtonText(nextQuestionId ?? currentQuestion?.nextQuestionId);
            });
          },
          title: Text(
            option.title!,
            style: CommonTextStyle.bodyMedium.copyWith(
                color: selectedItem?.extraInfo == "deselector" && selectedItem?.title != option.title
                    ? theme.colorScheme.colorTextDisabled
                    : theme.colorScheme.colorTextBody),
          ),
          subtitle: (option.extraInfo == "text box" && optionMap.containsKey(option.title!.trim())
                  ? optionMap[option.title!.trim()]!
                  : false)
              ? InputField(
                  hint: "Please specify",
                  isPassword: false,
                  isEnabled: true,
                  textEditingController: _controllers[option.title!.trim()],
                )
              : null,
        );
      },
    );
  }

  _updateButtonText(questionId) {
    isFinished = !_hasNextQuestionById(questionId);
    isQuestionsEnd = isFinished;
  }

  _getMultipleLineQuestion(QuestionItem questionItem) {
    final theme = Theme.of(context);
    if (questionItem.answer != null && _multipleLineControllers.isEmpty) {
      var answerList = questionItem.answer!.answer.toString().split(";");
      for (var element in answerList) {
        if (element.trim().isNotEmpty) {
          var textEditingCon = TextEditingController();
          textEditingCon.text = element.trim();
          _multipleLineControllers.add(textEditingCon);
        }
      }
    }
    if (_multipleLineControllers.isEmpty) {
      _multipleLineControllers.add(TextEditingController());
    }

    return Column(
      children: [
        Column(
          children: _multipleLineControllers.asMap().entries.map((entry) {
            final index = entry.key;
            final controller = entry.value;
            return Padding(
              padding: const EdgeInsets.only(
                bottom: Dimens.marginSmall,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.colorTextInverse,
                        border: Border.all(
                          color: theme.colorScheme.colorTertiary,
                          width: 0.1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(
                          Dimens.marginSmall,
                        ),
                        child: TextField(
                          obscureText: false,
                          maxLines: 1,
                          style: theme.textTheme.bodyMedium,
                          controller: controller,
                          decoration: const InputDecoration.collapsed(
                            hintText: "Type here",
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (index != 0)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _multipleLineControllers.removeAt(index);
                          _showPlusButton = _multipleLineControllers.length < 10;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(
                          Dimens.marginExtraSmall,
                        ),
                        child: Image.asset(
                          "assets/icons/ic_remove_rounded.png",
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ),
                  if (index == _multipleLineControllers.length - 1 && _showPlusButton)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (_multipleLineControllers.length < 10) {
                            _multipleLineControllers.add(TextEditingController());
                            _showPlusButton = _multipleLineControllers.length < 10;
                          }
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(
                          Dimens.marginExtraSmall,
                        ),
                        child: Image.asset(
                          "assets/icons/ic_faq_expand.png",
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  List<String> _getTextFieldValues() {
    List<String> values = [];
    for (var controller in _multipleLineControllers) {
      values.add(controller.text);
    }
    return values;
  }

  bool _isRowTextValueEmpty() {
    for (var controller in _multipleLineControllers) {
      if (controller.text.isEmpty) {
        return true;
      }
    }
    return false;
  }

  _getTableTypeInput(QuestionItem questionItem) {
    final theme = Theme.of(context);
    final colHeadingList = <String>[];
    final rowHeadingList = <String>[];

    colHeadingList.add("");

    for (var element in questionItem.options) {
      if (element.extraInfo == "col") {
        colHeadingList.add(element.title.toString());
      } else if (element.extraInfo == "row") {
        rowHeadingList.add(element.title.toString());
      }
    }

    if (questionItem.answer != null && questionItem.answer!.answer.isEmpty) {
      questionItem.answer = null;
    }

    if (currentQuestionId != questionItem.id) {
      tableAnswer = [];
    }

    if (questionItem.answer != null && tableAnswer.isEmpty) {
      tableAnswer = List.generate(rowHeadingList.length, (index) => List<bool>.filled(colHeadingList.length, false));

      var answerList = questionItem.answer!.answer.toString().split(";");
      for (var element in answerList) {
        if (element.contains("->")) {
          var rowText = element.split("->")[0];
          var columnText = element.split("->")[1];
          if (!rowHeadingList.contains(rowText) || !colHeadingList.contains(columnText)) return;
          tableAnswer[rowHeadingList.indexOf(rowText)][colHeadingList.indexOf(columnText)] = true;
          answerItemList.add(element);
        }
      }
    } else if (tableAnswer.isEmpty) {
      tableAnswer = List.generate(rowHeadingList.length, (index) => List<bool>.filled(colHeadingList.length, false));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        horizontalMargin: 0,
        columnSpacing: 0,
        headingRowColor: WidgetStateProperty.all<Color>(
          theme.colorScheme.colorBackgroundTertiary,
        ),
        border: TableBorder.all(
          borderRadius: BorderRadius.circular(
            Dimens.cornerRadiusLarge,
          ),
          color: theme.colorScheme.colorBackgroundDisabled,
        ),
        columns: [
          for (var header in colHeadingList)
            DataColumn(
              label: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimens.marginMedium,
                ),
                child: Text(
                  header,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
        ],
        rows: List.generate(
          rowHeadingList.length,
          (rowIndex) => DataRow(
            cells: [
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimens.marginMedium,
                  ),
                  width: double.infinity,
                  height: double.infinity,
                  color: theme.colorScheme.colorBackgroundTertiary,
                  child: Text(
                    rowHeadingList[rowIndex],
                    style: theme.textTheme.bodyMedium,
                    maxLines: null,
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              for (var colIndex = 1; colIndex < colHeadingList.length; colIndex++)
                DataCell(
                  Center(
                    child: Checkbox(
                      activeColor: theme.colorScheme.colorTertiary,
                      value: tableAnswer[rowIndex][colIndex],
                      side: BorderSide(
                        color: theme.colorScheme.colorTextDisabled,
                        width: 1.0,
                      ),
                      shape: questionItem.maxSelect == null
                          ? RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                3,
                              ),
                            )
                          : const CircleBorder(),
                      onChanged: (value) {
                        var selectedNum = 0;
                        for (var element in tableAnswer[rowIndex]) {
                          if (element) selectedNum++;
                        }
                        setState(() {
                          if (value == true) {
                            if (selectedNum < (questionItem.maxSelect ?? 99)) {
                              answerItemList.add("${rowHeadingList[rowIndex]}->${colHeadingList[colIndex]}");
                              tableAnswer[rowIndex][colIndex] = true;
                            }
                          } else {
                            tableAnswer[rowIndex][colIndex] = false;
                            answerItemList.remove("${rowHeadingList[rowIndex]}->${colHeadingList[colIndex]}");
                          }
                        });
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  bool isRowChecked(List<bool> row) {
    bool isTruePresent = false;
    for (var value in row) {
      if (value == true) {
        isTruePresent = true;
        break;
      }
    }
    return isTruePresent;
  }

  bool isAtLeastOneCheckedInAllRows(List<List<bool>> matrix) {
    for (var row in matrix) {
      bool rowHasChecked = false;
      for (var isChecked in row) {
        if (isChecked) {
          rowHasChecked = true;
          break;
        }
      }
      if (!rowHasChecked) {
        return false;
      }
    }
    return true;
  }

  _showOptionsOrInput(QuestionItem questionItem) {
    currentQuestion = questionItem;
    currentQuestionId = questionItem.id;
    nextQuestionId ??= questionItem.nextQuestionId;
    jumpToQuestionId ??= questionItem.nextQuestionId;

    if (isOtherChecked) {
      isOtherChecked = questionItem.type == "multiple";
    }

    if (questionItem.type == "name") {
      return _getNameInputField(questionItem);
    } else if (questionItem.type == "text") {
      return _getInputField(questionItem);
    } else if (questionItem.type == "select") {
      optionTextList.clear();
      return _getDropDown(questionItem);
    } else if (questionItem.type == "mass") {
      return _getToggleLayout(questionItem, ["KG", "POUND"]);
    } else if (questionItem.type == "length") {
      return _getToggleLayout(questionItem, ["INCH", "CM"]);
    } else if (questionItem.type == "height") {
      return _getHeightLayout(questionItem);
    } else if (questionItem.type == "duration") {
      return _getToggleLayout(questionItem, ["DAYS", "MONTHS", "YEARS"]);
    } else if (questionItem.type == "date") {
      return _showDatePickerLayout(questionItem);
    } else if (questionItem.type == "multiple") {
      return _getMultipleSelectableList(questionItem);
    } else if (questionItem.type == "country") {
      return _getCountryDropDown(questionItem);
    } else if (questionItem.type == "image") {
      return _getDropDownWithImage(questionItem);
    } else if (questionItem.type == "number") {
      return _getNumberTypeInputField(questionItem);
    } else if (questionItem.type == "table") {
      return _getTableTypeInput(questionItem);
    } else if (questionItem.type == "multiple-line") {
      return _getMultipleLineQuestion(questionItem);
    } else {
      return _getInputField(questionItem);
    }
  }

  _verifyNextQuestion(int? nextQuestionId) {
    if (nextQuestionId != null) {
      for (var element in questionnaireController.questionnaireList) {
        if (element.id == nextQuestionId) {
          currentQuestionPos = questionnaireController.questionnaireList.indexOf(element);
          break;
        }
      }
    } else {
      currentQuestionPos++;
    }
  }

  _hasNextQuestion(int? position) {
    var hasNext = false;
    if (position != null) {
      var optionItem = optionList[position];
      if (optionItem.nextQuestionId != null) {
        for (var element in questionnaireController.questionnaireList) {
          if (element.id == optionItem.nextQuestionId) {
            hasNext = true;
            break;
          }
        }
        return hasNext;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  _hasNextQuestionById(int? questionId) {
    var hasNext = false;
    if (questionId != null) {
      for (var element in questionnaireController.questionnaireList) {
        if (element.id == questionId) {
          hasNext = true;
          break;
        }
      }
      return hasNext;
    } else {
      return hasNext;
    }
  }

  void _collectAndSaveAnswer(bool isEnd) {
    if (answer.isEmpty && answerItemList.isNotEmpty) {
      if (isOtherChecked && othersMap.isNotEmpty) {
        othersMap.forEach((key, value) {
          if (value != null) {
            answerItemList.removeWhere((item) => item.startsWith(key));
            answerItemList.add("$key->$value");
          } else {
            answerItemList.removeWhere((item) => item.startsWith(key));
          }
        });
      }
      for (String answerItem in answerItemList) {
        answer += "$answerItem;";
      }
      if (answer.isNotEmpty) {
        answer = answer.substring(0, answer.length - 1);
      }
    }

    questionnaireController.questionnaireList[currentQuestionPos].answer = Answer(questionId: currentQuestionId, answer: answer);

    if (answer.isNotEmpty) {
      answerList.removeWhere((item) => item.questionId == currentQuestionId);
      answerList.add(AnswerItem(questionId: currentQuestionId, answer: answer));
    }

    answer = "";
    answerType = "";
    answerItemList.clear();
    answerEditingController.clear();
    optionMap.clear();
    othersMap.clear();

    //dispose all controller & clear list
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();

    for (var controller in _multipleLineControllers) {
      controller.dispose();
    }
    _multipleLineControllers.clear();

    if (isEnd) {
      questionnaireController.questionnaireList.value = [];
      _submitAnswers();
    }
  }

  _submitAnswers() async {
    var answerResponse = AnswerListResponse(module: widget.questionModule.id, kit_code: widget.kitCode, answers: answerList);
    var answersJson = jsonEncode(answerResponse.toJson());
    var response = await QuestionnaireRepository().submitAnswers(answers: answersJson);
    if (response.statusCode == 200) {
      //context.showSnackBar(title: "Success", message: "Answers submitted successfully", isSuccess: true);
      if (context.mounted) {
        Navigator.of(context).pop({'isSubmitted': true});
        Get.to(() => AnswerSubmittedPage(
              moduleId: widget.questionModule.id,
              kitId: widget.kitId,
              kitCode: widget.kitCode,
              finishedModule: widget.questionModule.name,
              isLastModule: widget.isLastModule,
            ));
      }
    } else {
      var responseBody = jsonDecode(response.body);
      var message = "";
      if (responseBody['message'] != null) {
        message = responseBody['message'].toString();
      } else {
        message = responseBody['data'].toString();
      }
      context.showSnackBar(title: "Error", message: message);
    }
  }
}
