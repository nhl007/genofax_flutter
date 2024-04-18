import 'dart:collection';
import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/answer_item.dart';
import 'package:genofax_flutter/model/question_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/repository/questionnaire_repository.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/custom_stack.dart';
import 'package:genofax_flutter/views/questions/answer_submitted_page.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../controller/questionnaire_controller.dart';
import '../../widgets/input_field_with_title.dart';

class QuestionnairePage extends StatefulWidget {
  final int moduleId;
  final String moduleName;
  final int kitId;
  final String kitCode;

  const QuestionnairePage({
    Key? key,
    required this.moduleId,
    required this.moduleName,
    required this.kitId,
    required this.kitCode,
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
      moduleId: widget.moduleId,
      kitId: widget.kitId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/images/image_page_background.png",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: SizedBox(
          height: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 0,
                ),
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: Card(
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: MyTheme.marginRegular,
                            right: MyTheme.marginRegular,
                            top: 70,
                            bottom: MyTheme.marginMedium,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/icons/ic_tips.png",
                                height: 40,
                                width: 40,
                              ),
                              SizedBox(
                                width: MyTheme.marginSmall,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Questionnaire".toUpperCase(),
                                      style: textStyleExtraSmall.copyWith(
                                        color: MyTheme.colorTextLight,
                                      ),
                                    ),
                                    SizedBox(
                                      height: MyTheme.marginExtraSmall,
                                    ),
                                    Text(
                                      widget.moduleName.toUpperCase(),
                                      style: textStyleExtraLarge.copyWith(
                                        color: MyTheme.colorTextDark,
                                      ),
                                    ),
                                    SizedBox(
                                      height: MyTheme.marginSmall,
                                    ),
                                    Container(
                                      color: MyTheme.colorSecondary,
                                      width: 80,
                                      height: 1,
                                    ),
                                    SizedBox(
                                      height: MyTheme.marginExtraSmall,
                                    ),
                                    Container(
                                      color: MyTheme.colorSecondary,
                                      width: 50,
                                      height: 1,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 15,
                      bottom: 15,
                      child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: MyTheme.colorAccent,
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(
                                MyTheme.marginExtraSmall,
                              ),
                              child: const Icon(
                                Icons.arrow_back,
                                size: 25,
                                color: Colors.white,
                              ),
                            ),
                          )),
                    ),
                  ],
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(
                      MyTheme.marginSmall,
                    ),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: GetX<QuestionnaireController>(
                        builder: (controller) {
                          var questionList = questionnaireController.questionnaireList;
                          totalQuestions = questionList.length;
                          if (totalQuestions == 0) {
                            return SizedBox(
                              height: MediaQuery.of(context).size.height * 0.8,
                              width: MediaQuery.of(context).size.width,
                              child: Center(
                                child: CircularProgressIndicator(
                                  backgroundColor: MyTheme.colorPrimary,
                                  strokeWidth: 5,
                                  color: MyTheme.colorItemBackground,
                                ),
                              ),
                            );
                          } else {
                            if (!isQuestionsEnd) {
                              isFinished = !_hasNextQuestionById(questionList[currentQuestionPos].nextQuestionId);
                              isQuestionsEnd = isFinished;
                            }
                            return Card(
                              color: MyTheme.white,
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(
                                  MyTheme.marginRegular,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Visibility(
                                          visible: questionList[currentQuestionPos].isOptional ? false : true,
                                          child: Text(
                                            questionList.isNotEmpty ? "* " : "",
                                            style: textStyleTitle.copyWith(
                                              color: MyTheme.colorDanger,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            questionList.isNotEmpty ? questionList[currentQuestionPos].title : "",
                                            style: textStyleTitle.copyWith(
                                              color: MyTheme.colorTextDark,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MyTheme.marginExtraSmall,
                                        ),
                                        Text(
                                          "${currentQuestionPos + 1}/$totalQuestions",
                                          style: textStyleRegular.copyWith(
                                            color: MyTheme.colorLightGray,
                                          ),
                                        )
                                      ],
                                    ),
                                    Visibility(
                                      visible: questionList[currentQuestionPos].optionalSubtitle != null,
                                      child: SizedBox(
                                        height: MyTheme.marginExtraSmall,
                                      ),
                                    ),
                                    Visibility(
                                      visible: questionList[currentQuestionPos].optionalSubtitle != null,
                                      child: Text(
                                        questionList.isNotEmpty
                                            ? questionList[currentQuestionPos].optionalSubtitle.toString()
                                            : "",
                                        textAlign: TextAlign.start,
                                        style: textStyleRegular.copyWith(
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: MyTheme.marginRegular,
                                    ),
                                    _showOptionsOrInput(
                                      questionList[currentQuestionPos],
                                    ),
                                    SizedBox(
                                      height: MyTheme.marginRegular,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Visibility(
                                          visible: !questionStack.isEmpty,
                                          child: OutlinedButton.icon(
                                            onPressed: () {
                                              setState(() {
                                                var questionId = questionStack.pop();
                                                var question = questionnaireController.questionnaireList
                                                    .where((e) => e.id == questionId);
                                                currentQuestionPos =
                                                    questionnaireController.questionnaireList.indexOf(question.first);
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
                                            icon: Icon(
                                              Icons.arrow_back_ios,
                                              color: MyTheme.colorPrimary,
                                              size: 14,
                                            ),
                                            label: Text(
                                              "Previous",
                                              textAlign: TextAlign.center,
                                              style: textStyleSmall.copyWith(
                                                color: MyTheme.colorPrimary,
                                              ),
                                            ),
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Visibility(
                                          visible: false,
                                          child: OutlinedButton.icon(
                                            onPressed: () {
                                              setState(() {
                                                _verifyNextQuestion(nextQuestionId);
                                                nextQuestionId = null;
                                                selectedItem = null;
                                                countrySelectedItem = null;
                                                answer = "";
                                                answerType = "";
                                                answerItemList.clear();
                                                answerEditingController.clear();
                                              });
                                            },
                                            icon: Text(
                                              "Skip",
                                              textAlign: TextAlign.center,
                                              style: textStyleSmall.copyWith(
                                                color: MyTheme.colorPrimary,
                                              ),
                                            ),
                                            label: Icon(
                                              Icons.fast_forward_rounded,
                                              color: MyTheme.colorPrimary,
                                              size: 14,
                                            ),
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MyTheme.marginSmall,
                                        ),
                                        OutlinedButton.icon(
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
                                                  _showSnackBar(
                                                    title: "Answer Required",
                                                    message: "Please select any of the options from each row.",
                                                  );
                                                } else if (currentQuestion?.type == "multiple" &&
                                                    (currentQuestion?.maxSelect ?? answerItemList.length) >
                                                        answerItemList.length) {
                                                  _showSnackBar(
                                                    title: "Answer Required",
                                                    message:
                                                        "Please select at least ${currentQuestion?.maxSelect} options",
                                                  );
                                                } else {
                                                  _collectAndSaveAnswer(true);
                                                }
                                              } else if (currentQuestionPos < totalQuestions - 1) {
                                                if (answer.isEmpty) {
                                                  answer = answerEditingController.text.toString();
                                                }
                                                if (questionList[currentQuestionPos].isOptional) {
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
                                                    _showSnackBar(
                                                      title: "First name required",
                                                      message: "Please enter first name",
                                                    );
                                                  } else if (lastName.isEmpty) {
                                                    _showSnackBar(
                                                      title: "Last name required",
                                                      message: "Please enter last name",
                                                    );
                                                  } else {
                                                    questionStack.push(currentQuestionId);

                                                    answer =
                                                        "Firstname->$firstName;Middlename->$middleName;Lastname->$lastName";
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
                                                    _showSnackBar(
                                                      title: "Answer Required",
                                                      message: "Please type your answer",
                                                    );
                                                  } else if (int.parse(feet) < 1 || int.parse(feet) > 10) {
                                                    _showSnackBar(
                                                      title: "Error",
                                                      message: "Feet value must be less then or equal to 10",
                                                    );
                                                  } else if (int.parse(inch) < 0 || int.parse(inch) > 11) {
                                                    _showSnackBar(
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
                                                    _showSnackBar(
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
                                                } else if (currentQuestion?.type == "select" &&
                                                    selectedItem?.extraInfo == "text box") {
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
                                                    _showSnackBar(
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
                                                  _showSnackBar(
                                                    title: "Answer Required",
                                                    message: "Please specify in the text box",
                                                  );
                                                } */
                                                else if (currentQuestion?.type == "multiple" &&
                                                    (currentQuestion?.maxSelect ?? answerItemList.length) >
                                                        answerItemList.length) {
                                                  _showSnackBar(
                                                    title: "Answer Required",
                                                    message:
                                                        "Please select at least ${currentQuestion?.maxSelect} options",
                                                  );
                                                } else if (currentQuestion?.type == "table" &&
                                                    currentQuestion?.maxSelect != null &&
                                                    !isAtLeastOneCheckedInAllRows(tableAnswer)) {
                                                  _showSnackBar(
                                                    title: "Answer Required",
                                                    message: "Please select any of the options from each row.",
                                                  );
                                                } else if (currentQuestion?.type == "multiple-line") {
                                                  if (_isRowTextValueEmpty()) {
                                                    _showSnackBar(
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
                                                  _showSnackBar(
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
                                                    _showSnackBar(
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
                                                  _showSnackBar(
                                                    title: "Answer Required",
                                                    message: "Please select any of the options from each row.",
                                                  );
                                                } else if (answer.isEmpty && answerItemList.isEmpty) {
                                                  isQuestionsEnd = true;
                                                  _showSnackBar(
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
                                          icon: Text(
                                            isQuestionsEnd ? "Submit" : "Next",
                                            textAlign: TextAlign.center,
                                            style: textStyleSmall.copyWith(
                                              color: MyTheme.colorPrimary,
                                            ),
                                          ),
                                          label: Icon(
                                            Icons.arrow_forward_ios,
                                            color: MyTheme.colorPrimary,
                                            size: 14,
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: questionnaireController.questionnaireList.isNotEmpty
                      ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright &&
                          questionnaireController.questionnaireList[currentQuestionPos].type == "image"
                      : false,
                  child: SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                ),
                Visibility(
                  visible: questionnaireController.questionnaireList.isNotEmpty
                      ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright &&
                          questionnaireController.questionnaireList[currentQuestionPos].type == "image"
                      : false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MyTheme.marginRegular,
                    ),
                    child: Text(
                      "Reprinted with permission from the Rome Foundation; all rights reserved.",
                      style: textStyleSmall.copyWith(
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
                  child: SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                ),
                Visibility(
                  visible: questionnaireController.questionnaireList.isNotEmpty
                      ? questionnaireController.questionnaireList[currentQuestionPos].hasCopyright
                      : false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MyTheme.marginRegular,
                    ),
                    child: Text(
                      "Copyright (or ©) 2016 Rome Foundation, Inc. All Rights Reserved.",
                      style: textStyleSmall.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _getNameInputField(QuestionItem questionItem) {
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
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginSmall),
            child: TextField(
              keyboardType: TextInputType.text,
              obscureText: false,
              maxLines: 1,
              style: textStyleRegular.copyWith(
                color: MyTheme.colorTextDark,
              ),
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
        ),
        SizedBox(
          height: MyTheme.marginExtraSmall,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginSmall),
            child: TextField(
              keyboardType: TextInputType.text,
              obscureText: false,
              maxLines: 1,
              style: textStyleRegular.copyWith(color: MyTheme.colorTextDark),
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
        ),
        SizedBox(
          height: MyTheme.marginExtraSmall,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginSmall),
            child: TextField(
              keyboardType: TextInputType.text,
              obscureText: false,
              maxLines: 1,
              style: textStyleRegular.copyWith(color: MyTheme.colorTextDark),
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
        ),
      ],
    );
  }

  _getInputField(QuestionItem questionItem) {
    if (questionItem.answer != null) {
      answerEditingController.text = questionItem.answer!.answer;
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: MyTheme.colorItemBackground,
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(MyTheme.marginMedium),
        child: TextField(
          keyboardType: TextInputType.text,
          obscureText: false,
          maxLines: 4,
          style: textStyleRegular,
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

  _getNumberTypeInputField(QuestionItem questionItem) {
    if (questionItem.answer != null) {
      answerEditingController.text = questionItem.answer!.answer;
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: MyTheme.colorItemBackground,
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: TextField(
          keyboardType: TextInputType.number,
          obscureText: false,
          maxLines: 1,
          style: textStyleRegular,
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
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginMedium,
            ),
            child: DropdownButton(
              underline: const SizedBox(),
              isExpanded: true,
              value: selectedItem,
              hint: Text(
                "Please select an option",
                style: textStyleRegular,
              ),
              items: questionItem.options.map((optionItem) {
                return DropdownMenuItem(
                  value: optionItem,
                  child: Text(
                    optionItem.title!,
                    style: textStyleRegular.copyWith(
                      color: MyTheme.colorTextDark,
                    ),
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
        ),
        SizedBox(
          height: MyTheme.marginExtraSmall,
        ),
        Visibility(
          visible: selectedItem?.extraInfo == "text box",
          child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: MyTheme.colorItemBackground,
              borderRadius: const BorderRadius.all(
                Radius.circular(8.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(MyTheme.marginSmall),
              child: TextField(
                keyboardType: TextInputType.text,
                obscureText: false,
                maxLines: 1,
                style: textStyleRegular.copyWith(color: MyTheme.colorTextDark),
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
        SizedBox(
          height: MyTheme.marginSmall,
        ),
        Text(
          questionItem.document?.note ?? "",
          style: textStyleSmall,
        ),
        SizedBox(
          height: MyTheme.marginSmall,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginMedium,
            ),
            child: DropdownButton(
              value: selectedItem,
              underline: const SizedBox(),
              isExpanded: true,
              hint: Text(
                "Please select an option",
                style: textStyleRegular,
              ),
              items: questionItem.options.map((optionItem) {
                return DropdownMenuItem(
                  value: optionItem,
                  child: Text(
                    optionItem.title!,
                    style: textStyleRegular.copyWith(
                      color: MyTheme.colorTextDark,
                    ),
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
        ),
      ],
    );
  }

  _getCountryDropDown(QuestionItem questionItem) {
    if (questionItem.answer != null && countrySelectedItem == null) {
      answer = answer.isEmpty ? questionItem.answer!.answer : answer;
      countrySelectedItem = questionItem.answer!.answer;
    } else {
      countrySelectedItem.isBlank ?? Constants.countryList[0];
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: MyTheme.colorItemBackground,
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginMedium,
        ),
        child: DropdownButton(
          value: countrySelectedItem,
          underline: const SizedBox(),
          isExpanded: true,
          hint: Text(
            "Please select an option",
            style: textStyleRegular,
          ),
          items: Constants.countryList.map((optionItem) {
            return DropdownMenuItem(
              value: optionItem,
              child: Text(
                optionItem,
                style: textStyleRegular,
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
      ),
    );
  }

  _getHeightLayout(QuestionItem questionItem) {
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
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginSmall),
            child: TextField(
              keyboardType: TextInputType.number,
              obscureText: false,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: textStyleRegular.copyWith(
                color: MyTheme.colorTextDark,
              ),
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
        SizedBox(
          width: MyTheme.marginExtraSmall,
        ),
        Text(
          "Feet",
          style: textStyleRegular,
        ),
        SizedBox(
          width: MyTheme.marginMedium,
        ),
        Container(
          width: 70,
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(
              MyTheme.marginSmall,
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              obscureText: false,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: textStyleRegular.copyWith(
                color: MyTheme.colorTextDark,
              ),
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
        ),
        SizedBox(
          width: MyTheme.marginExtraSmall,
        ),
        Text(
          "Inches",
          style: textStyleRegular,
        ),
      ],
    );
  }

  _getToggleLayout(QuestionItem questionItem, List<String> labels) {
    answerType = labels[0].toLowerCase();
    if (questionItem.answer != null) {
      answerEditingController.text = questionItem.answer!.answer;

      answerEditingController.text = questionItem.answer!.answer.replaceAll(RegExp("[^.0-9]"), "");

      answerType = questionItem.answer!.answer.replaceAll(RegExp("[^A-Za-z]"), "");
    }

    return Column(
      children: [
        SizedBox(
          height: MyTheme.marginSmall,
        ),
        ToggleSwitch(
          minWidth: MediaQuery.of(context).size.width * 0.25,
          initialLabelIndex: labels.indexOf(answerType.toUpperCase()),
          totalSwitches: labels.length,
          cornerRadius: 8,
          labels: labels,
          onToggle: (index) {
            if (index != null) {
              answerType = labels[index].toLowerCase();
            }
          },
        ),
        SizedBox(
          height: MyTheme.marginRegular,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginMedium),
            child: TextField(
              keyboardType: TextInputType.number,
              obscureText: false,
              maxLines: 1,
              style: textStyleRegular,
              controller: answerEditingController,
              onTap: () => answerEditingController.selection =
                  TextSelection(baseOffset: 0, extentOffset: answerEditingController.value.text.length),
              decoration: const InputDecoration.collapsed(
                hintText: "Please type your ans...",
              ),
            ),
          ),
        )
      ],
    );
  }

  _showDatePickerLayout(QuestionItem questionItem) {
    if (questionItem.answer != null) {
      answer = answer.isEmpty ? questionItem.answer!.answer : answer;
      _selectedDate = _selectedDate == null ? DateFormat("yyyy-MM-dd").parse(answer) : DateTime.now();
    } else {
      _selectedDate = DateTime.now();
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: MyTheme.colorItemBackground,
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: MyTheme.marginMedium,
          right: MyTheme.marginMedium,
          bottom: MyTheme.marginSmall,
          top: MyTheme.marginSmall,
        ),
        child: GestureDetector(
          onTap: _getDateFromUser,
          child: Text(
            answer.isEmpty ? "Select a date" : answer,
            style: textStyleRegular,
          ),
        ),
      ),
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
          controlAffinity: ListTileControlAffinity.leading,
          value: optionMap[option.title!.trim()] ?? false,
          activeColor: MyTheme.colorPrimary,
          dense: true,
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
            style: textStyleRegular.copyWith(
              color: selectedItem?.extraInfo == "deselector" ? MyTheme.colorTextLight : MyTheme.colorTextDark,
            ),
          ),
          subtitle: (option.extraInfo == "text box" && optionMap.containsKey(option.title!.trim())
                  ? optionMap[option.title!.trim()]!
                  : false)
              ? InputFieldWithTitle(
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
            return Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Container(
                      decoration: BoxDecoration(
                        color: MyTheme.colorItemBackground,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8.0),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(
                          MyTheme.marginSmall,
                        ),
                        child: TextField(
                          obscureText: false,
                          maxLines: 1,
                          style: textStyleRegular,
                          controller: controller,
                          decoration: const InputDecoration.collapsed(
                            hintText: "Type here",
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (index == _multipleLineControllers.length - 1 && _showPlusButton)
                  IconButton(
                    icon: Icon(
                      Icons.add_circle_outline,
                      color: MyTheme.colorPrimary,
                    ),
                    onPressed: () {
                      setState(() {
                        if (_multipleLineControllers.length < 10) {
                          _multipleLineControllers.add(TextEditingController());
                          _showPlusButton = _multipleLineControllers.length < 10;
                        }
                      });
                    },
                  ),
                if (index != 0)
                  IconButton(
                    icon: Icon(
                      Icons.close,
                      color: MyTheme.colorDanger,
                    ),
                    onPressed: () {
                      setState(() {
                        _multipleLineControllers.removeAt(index);
                        _showPlusButton = _multipleLineControllers.length < 10;
                      });
                    },
                  ),
              ],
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
        if (!element.contains("->")) return;
        var rowText = element.split("->")[0];
        var columnText = element.split("->")[1];
        if (!rowHeadingList.contains(rowText) || !colHeadingList.contains(columnText)) return;
        tableAnswer[rowHeadingList.indexOf(rowText)][colHeadingList.indexOf(columnText)] = true;
        answerItemList.add(element);
      }
    } else if (tableAnswer.isEmpty) {
      tableAnswer = List.generate(rowHeadingList.length, (index) => List<bool>.filled(colHeadingList.length, false));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        horizontalMargin: 0,
        columnSpacing: 0,
        headingRowColor: MaterialStateProperty.all<Color>(
          MyTheme.colorItemBackground,
        ),
        border: TableBorder.all(
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusLarge,
          ),
          color: MyTheme.colorItemBackground,
        ),
        columns: [
          for (var header in colHeadingList)
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginMedium,
                ),
                child: Text(
                  header,
                  style: textStyleRegular,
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
                  padding: EdgeInsets.symmetric(
                    horizontal: MyTheme.marginMedium,
                  ),
                  width: double.infinity,
                  height: double.infinity,
                  color: MyTheme.colorCardBackground,
                  child: Text(
                    rowHeadingList[rowIndex],
                    style: textStyleRegular,
                    maxLines: null,
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              for (var colIndex = 1; colIndex < colHeadingList.length; colIndex++)
                DataCell(
                  Center(
                    child: Checkbox(
                      activeColor: MyTheme.colorPrimary,
                      value: tableAnswer[rowIndex][colIndex],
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

    questionnaireController.questionnaireList[currentQuestionPos].answer =
        Answer(questionId: currentQuestionId, answer: answer);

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
    var answerResponse = AnswerListResponse(module: widget.moduleId, kit_code: widget.kitCode, answers: answerList);
    var answersJson = jsonEncode(answerResponse.toJson());
    var response = await QuestionnaireRepository().submitAnswers(answers: answersJson);
    if (response.statusCode == 200) {
      //_showSnackBar(title: "Success", message: "Answers submitted successfully", isSuccess: true);
      if (context.mounted) {
        Navigator.of(context).pop({'isSubmitted': true});
        Get.to(() => AnswerSubmittedPage(
              moduleId: widget.moduleId,
              kitId: widget.kitId,
              kitCode: widget.kitCode,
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
      _showSnackBar(title: "Error", message: message);
    }
  }

  void _showSnackBar({required String title, required String message, bool isSuccess = false}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: isSuccess ? Colors.green : Colors.red,
      icon: isSuccess
          ? const Icon(
              Icons.check_box_outlined,
              color: Colors.green,
            )
          : const Icon(
              Icons.warning_amber,
              color: Colors.red,
            ),
    );
  }
}
