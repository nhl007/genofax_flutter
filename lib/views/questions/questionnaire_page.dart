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
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../controller/questionnaire_controller.dart';

class QuestionnairePage extends StatefulWidget {
  int moduleId;
  String moduleName;
  int kitId;
  String kitCode;

  QuestionnairePage({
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
  final TextEditingController firstNameEditingController =
      TextEditingController();
  final TextEditingController middleNameEditingController =
      TextEditingController();
  final TextEditingController lastNameEditingController =
      TextEditingController();
  final TextEditingController otherTextEditingController =
      TextEditingController();
  DateTime? _selectedDate;
  var currentQuestionPos = 0;
  var totalQuestions = 0;
  var isQuestionsEnd = false;
  var isOtherChecked = false;
  int? selectedOptionPos;
  Option? selectedItem;
  String? countrySelectedItem;
  String otherValue = "";
  QuestionItem? currentQuestion;
  var optionList = <Option>[];
  var optionTextList = <String>[];
  var optionMap = HashMap<String, bool>();

  //for answers
  var currentQuestionId = 0;
  var answer = "";
  var answerType = "";
  var answerItemList = <String>[];

  var answerList = <AnswerItem>[];

  var questionStack = CustomStack<int>();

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
            image: AssetImage("assets/images/image_page_background.png"),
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
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Questionnaire".toUpperCase(),
                                    style: textStyleSmall.copyWith(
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
                                shape: BoxShape.circle),
                            child: Padding(
                              padding: EdgeInsets.all(MyTheme.marginExtraSmall),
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
                    padding: EdgeInsets.all(MyTheme.marginSmall),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: GetX<QuestionnaireController>(
                        builder: (controller) {
                          var questionList =
                              questionnaireController.questionnaireList;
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
                            return Card(
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(MyTheme.marginRegular),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            questionList.isNotEmpty
                                                ? questionList[
                                                        currentQuestionPos]
                                                    .title
                                                : "",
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
                                          style: textStyleTitle.copyWith(
                                            color: MyTheme.colorLightGray,
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: MyTheme.marginRegular,
                                    ),
                                    _showOptionsOrInput(
                                      questionList[currentQuestionPos],
                                    ),
                                    Visibility(
                                      visible: isOtherChecked,
                                      child: SizedBox(
                                        height: MyTheme.marginExtraSmall,
                                      ),
                                    ),
                                    Visibility(
                                      visible: isOtherChecked,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          left: MyTheme.marginRegular,
                                        ),
                                        child: Container(
                                          width:
                                              MediaQuery.of(context).size.width,
                                          decoration: BoxDecoration(
                                            color: MyTheme.colorViewBackground,
                                            borderRadius:
                                                const BorderRadius.all(
                                              Radius.circular(8.0),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(
                                                MyTheme.marginSmall),
                                            child: TextField(
                                              keyboardType: TextInputType.text,
                                              obscureText: false,
                                              maxLines: 1,
                                              style: textStyleNormal.copyWith(
                                                  color: MyTheme.colorTextDark),
                                              controller:
                                                  otherTextEditingController,
                                              decoration: const InputDecoration
                                                  .collapsed(
                                                hintText: "Specify Other",
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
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
                                                var questionId =
                                                    questionStack.pop();
                                                var question =
                                                    questionnaireController
                                                        .questionnaireList
                                                        .where((e) =>
                                                            e.id == questionId);
                                                currentQuestionPos =
                                                    questionnaireController
                                                        .questionnaireList
                                                        .indexOf(
                                                            question.first);
                                                selectedOptionPos = null;
                                                selectedItem = null;
                                                countrySelectedItem = null;
                                                answer = "";
                                                answerType = "";
                                                answerItemList.clear();
                                                answerEditingController.clear();
                                              });
                                            },
                                            icon: Icon(
                                              Icons.arrow_back_ios,
                                              color: MyTheme.colorPrimary,
                                              size: 16,
                                            ),
                                            label: Text(
                                              "Previous",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: MyTheme.colorPrimary),
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Visibility(
                                          visible:
                                              currentQuestion?.isOptional ??
                                                  false,
                                          child: OutlinedButton.icon(
                                            onPressed: () {
                                              setState(() {
                                                _verifyNextQuestion(
                                                    selectedOptionPos);
                                                selectedOptionPos = null;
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
                                              style: TextStyle(
                                                  color: MyTheme.colorPrimary),
                                            ),
                                            label: Icon(
                                              Icons.fast_forward_rounded,
                                              color: MyTheme.colorPrimary,
                                              size: 16,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MyTheme.marginSmall,
                                        ),
                                        OutlinedButton.icon(
                                          onPressed: () {
                                            setState(() {
                                              otherValue =
                                                  otherTextEditingController
                                                      .text
                                                      .toString();
                                              isQuestionsEnd =
                                                  currentQuestionPos ==
                                                      totalQuestions - 2;
                                              if (currentQuestionPos <
                                                  totalQuestions - 1) {
                                                if (answer.isEmpty) {
                                                  answer =
                                                      answerEditingController
                                                          .text
                                                          .toString();
                                                }
                                                if (answer.isEmpty &&
                                                    currentQuestion?.type ==
                                                        "name") {
                                                  var firstName =
                                                      firstNameEditingController
                                                          .text
                                                          .toString()
                                                          .trim();
                                                  var middleName =
                                                      middleNameEditingController
                                                          .text
                                                          .toString()
                                                          .trim();
                                                  var lastName =
                                                      lastNameEditingController
                                                          .text
                                                          .toString()
                                                          .trim();

                                                  if (firstName.isEmpty) {
                                                    _showSnackBar(
                                                        title:
                                                            "First name required",
                                                        message:
                                                            "Please enter first name");
                                                  } else if (lastName.isEmpty) {
                                                    _showSnackBar(
                                                        title:
                                                            "Last name required",
                                                        message:
                                                            "Please enter last name");
                                                  } else {
                                                    questionStack.push(
                                                        currentQuestionId);

                                                    answer =
                                                        "Firstname->$firstName;Middlename->$middleName;Lastname->$lastName";
                                                    _collectAndSaveAnswer(
                                                        false);
                                                    _verifyNextQuestion(
                                                        selectedOptionPos);
                                                    selectedOptionPos = null;
                                                    selectedItem = null;
                                                    countrySelectedItem = null;
                                                  }
                                                } else if (currentQuestion
                                                            ?.type ==
                                                        "length" ||
                                                    currentQuestion?.type ==
                                                        "mass" ||
                                                    currentQuestion?.type ==
                                                        "duration") {
                                                  answer =
                                                      answerEditingController
                                                          .text
                                                          .toString();
                                                  if (answer.isEmpty) {
                                                    _showSnackBar(
                                                        title:
                                                            "Answer Required",
                                                        message:
                                                            "Please type / or select your answer");
                                                  } else {
                                                    questionStack.push(
                                                        currentQuestionId);
                                                    answer =
                                                        "$answer ${answerType.toLowerCase()}";
                                                    _collectAndSaveAnswer(
                                                        false);
                                                    _verifyNextQuestion(
                                                        selectedOptionPos);
                                                    selectedOptionPos = null;
                                                    selectedItem = null;
                                                    countrySelectedItem = null;
                                                  }
                                                } else if (currentQuestion
                                                            ?.type ==
                                                        "multiple" &&
                                                    isOtherChecked &&
                                                    otherValue.isEmpty) {
                                                  _showSnackBar(
                                                      title: "Answer Required",
                                                      message:
                                                          "Please specify other");
                                                } else if (answer.isEmpty &&
                                                    answerItemList.isEmpty) {
                                                  _showSnackBar(
                                                      title: "Answer Required",
                                                      message:
                                                          "Please type / or select your answer");
                                                } else {
                                                  questionStack
                                                      .push(currentQuestionId);
                                                  _collectAndSaveAnswer(false);
                                                  _verifyNextQuestion(
                                                      selectedOptionPos);
                                                  selectedOptionPos = null;
                                                  selectedItem = null;
                                                  countrySelectedItem = null;
                                                }
                                              } else {
                                                if (answer.isEmpty) {
                                                  answer =
                                                      answerEditingController
                                                          .text
                                                          .toString();
                                                }
                                                if (answer.isEmpty &&
                                                    answerItemList.isEmpty) {
                                                  isQuestionsEnd = true;
                                                  _showSnackBar(
                                                      title: "Answer Required",
                                                      message:
                                                          "Please type / or select your answer");
                                                } else {
                                                  questionStack
                                                      .push(currentQuestionId);
                                                  _collectAndSaveAnswer(true);
                                                }
                                              }
                                            });
                                          },
                                          icon: Text(
                                            isQuestionsEnd ? "Submit" : "Next",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: MyTheme.colorPrimary),
                                          ),
                                          label: Icon(
                                            Icons.arrow_forward_ios,
                                            color: MyTheme.colorPrimary,
                                            size: 16,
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
                      ? questionnaireController
                              .questionnaireList[currentQuestionPos]
                              .hasCopyright &&
                          questionnaireController
                                  .questionnaireList[currentQuestionPos].type ==
                              "image"
                      : false,
                  child: SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                ),
                Visibility(
                  visible: questionnaireController.questionnaireList.isNotEmpty
                      ? questionnaireController
                              .questionnaireList[currentQuestionPos]
                              .hasCopyright &&
                          questionnaireController
                                  .questionnaireList[currentQuestionPos].type ==
                              "image"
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
                      ? questionnaireController
                          .questionnaireList[currentQuestionPos].hasCopyright
                      : false,
                  child: SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                ),
                Visibility(
                  visible: questionnaireController.questionnaireList.isNotEmpty
                      ? questionnaireController
                          .questionnaireList[currentQuestionPos].hasCopyright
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
        answerMap[element.split("->")[0]] =
            element.split("->").length < 2 ? "" : element.split("->")[1];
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
            color: MyTheme.colorViewBackground,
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
              style: textStyleNormal.copyWith(color: MyTheme.colorTextDark),
              controller: firstNameEditingController,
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
            color: MyTheme.colorViewBackground,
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
              style: textStyleNormal.copyWith(color: MyTheme.colorTextDark),
              controller: middleNameEditingController,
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
            color: MyTheme.colorViewBackground,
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
              style: textStyleNormal.copyWith(color: MyTheme.colorTextDark),
              controller: lastNameEditingController,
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
        color: MyTheme.colorViewBackground,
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
          style: textStyleNormal,
          controller: answerEditingController,
          decoration: const InputDecoration.collapsed(
            hintText: "Please type your ans...",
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
        color: MyTheme.colorViewBackground,
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(MyTheme.marginMedium),
        child: TextField(
          keyboardType: TextInputType.number,
          obscureText: false,
          maxLines: 4,
          style: textStyleNormal,
          controller: answerEditingController,
          decoration: const InputDecoration.collapsed(
            hintText: "Please type your ans...",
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
      var answerPos = optionTextList.indexOf(answer);
      selectedItem = optionList[answerPos];
      selectedOptionPos = optionList.indexOf(selectedItem!);
    } else {
      selectedItem.isBlank ?? questionItem.options[0];
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: MyTheme.colorViewBackground,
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
            "Select an Option",
            style: textStyleNormal,
          ),
          items: questionItem.options.map((optionItem) {
            return DropdownMenuItem(
              value: optionItem,
              child: Text(
                optionItem.title!,
                style: textStyleNormal,
              ),
            );
          }).toList(),
          onChanged: (optionItem) {
            setState(() {
              selectedItem = optionItem!;
              selectedOptionPos = optionList.indexOf(optionItem);
              answer = selectedItem!.title!;
              isQuestionsEnd =
                  !_hasNextQuestion(optionList.indexOf(selectedItem!));
            });
          },
        ),
      ),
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
      selectedItem = optionList[answerPos];
      selectedOptionPos = optionList.indexOf(selectedItem!);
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
            placeholder: (context, url) =>
                Image.asset("assets/images/image_placeholder.png"),
            errorWidget: (context, url, error) =>
                Image.asset("assets/images/image_placeholder.png"),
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
            color: MyTheme.colorViewBackground,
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
                "Select an Option",
                style: textStyleNormal,
              ),
              items: questionItem.options.map((optionItem) {
                return DropdownMenuItem(
                  value: optionItem,
                  child: Text(
                    optionItem.title!,
                    style: textStyleNormal,
                  ),
                );
              }).toList(),
              onChanged: (optionItem) {
                setState(() {
                  selectedItem = optionItem!;
                  selectedOptionPos = optionList.indexOf(optionItem);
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
        color: MyTheme.colorViewBackground,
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
            "Select an Option",
            style: textStyleNormal,
          ),
          items: Constants.countryList.map((optionItem) {
            return DropdownMenuItem(
              value: optionItem,
              child: Text(
                optionItem,
                style: textStyleNormal,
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

  _getToggleLayout(QuestionItem questionItem, List<String> labels) {
    answerType = labels[0].toLowerCase();
    if (questionItem.answer != null) {
      answerEditingController.text = questionItem.answer!.answer;

      answerEditingController.text =
          questionItem.answer!.answer.replaceAll(RegExp("[^.0-9]"), "");

      answerType =
          questionItem.answer!.answer.replaceAll(RegExp("[^A-Za-z]"), "");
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
            color: MyTheme.colorViewBackground,
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginMedium),
            child: TextField(
              keyboardType: TextInputType.number,
              obscureText: false,
              maxLines: 2,
              style: textStyleNormal,
              controller: answerEditingController,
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
      _selectedDate = _selectedDate == null
          ? DateFormat("yyyy-MM-dd").parse(answer)
          : DateTime.now();
    } else {
      _selectedDate = DateTime.now();
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: MyTheme.colorViewBackground,
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(MyTheme.marginMedium),
        child: GestureDetector(
          onTap: _getDateFromUser,
          child: Text(
            answer.isEmpty ? "Select a date" : answer,
            style: textStyleNormal,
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
          answer =
              "${_selectedDate!.year}-${_selectedDate!.month}-${_selectedDate!.day}";
        });
      });
    }
  }

  _getMultipleSelectableList(QuestionItem questionItem) {
    if (questionItem.answer != null && optionMap.isEmpty) {
      var answerList = questionItem.answer!.answer.toString().split(";");
      for (var element in answerList) {
        optionMap[element.split("->")[0].trim()] = true;
        answerItemList.add(element);
        if (element.split("->")[0] == "Other") {
          isOtherChecked = true;
          otherTextEditingController.text = element.split("->")[1];
        }
      }
    }

    return ListView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        ...questionItem.options
            .map(
              (option) => CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                value: optionMap[option.title!.trim()] ?? false,
                activeColor: MyTheme.colorPrimary,
                dense: true,
                onChanged: (bool? isChecked) {
                  setState(() {
                    if (questionItem.maxSelect != null) {
                      if (questionItem.maxSelect! > answerItemList.length) {
                        optionMap[option.title!.trim()] = isChecked!;
                        if (option.title?.trim() == "Other") {
                          isOtherChecked = isChecked;
                        }
                        if (isChecked) {
                          if (option.title?.trim() != "Other") {
                            answerItemList.add(option.title!.trim());
                          }
                        } else {
                          answerItemList.remove(option.title!.trim());
                        }
                      } else if (!isChecked!) {
                        if (option.title?.trim() == "Other") {
                          isOtherChecked = isChecked;
                        }
                        optionMap[option.title!.trim()] = false;
                        answerItemList.remove(option.title!.trim());
                      }
                    } else {
                      optionMap[option.title!] = isChecked!;
                      if (option.title?.trim() == "Other") {
                        isOtherChecked = isChecked;
                      }
                      if (isChecked) {
                        if (option.title?.trim() != "Other") {
                          answerItemList.add(option.title!.trim());
                        }
                      } else {
                        answerItemList.remove(option.title!.trim());
                      }
                    }
                  });
                },
                title: Text(
                  option.title!,
                  style: textStyleNormal,
                ),
              ),
            )
            .toList()
      ],
    );
  }

  _showOptionsOrInput(QuestionItem questionItem) {
    currentQuestion = questionItem;
    currentQuestionId = questionItem.id;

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
    } else {
      return _getInputField(questionItem);
    }
  }

  _verifyNextQuestion(int? position) {
    if (position != null) {
      var optionItem = optionList[position];
      if (optionItem.nextQuestionId != null) {
        for (var element in questionnaireController.questionnaireList) {
          if (element.id == optionItem.nextQuestionId) {
            currentQuestionPos =
                questionnaireController.questionnaireList.indexOf(element);
            break;
          }
        }
      } else {
        currentQuestionPos++;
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

  void _collectAndSaveAnswer(bool isEnd) {
    if (answer.isEmpty && answerItemList.isNotEmpty) {
      if (isOtherChecked && otherValue.isNotEmpty) {
        answerItemList.add("Other->$otherValue");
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

    answerList.removeWhere((item) => item.questionId == currentQuestionId);
    answerList.add(AnswerItem(questionId: currentQuestionId, answer: answer));

    answer = "";
    answerType = "";
    answerItemList.clear();
    answerEditingController.clear();
    otherTextEditingController.clear();
    optionMap.clear();

    if (isEnd) {
      questionnaireController.questionnaireList.value = [];
      _submitAnswers();
    }
  }

  _submitAnswers() async {
    var answerResponse = AnswerListResponse(
        module: widget.moduleId, kit_code: widget.kitCode, answers: answerList);
    var answersJson = jsonEncode(answerResponse.toJson());
    var response =
        await QuestionnaireRepository().submitAnswers(answers: answersJson);
    if (response.statusCode == 200) {
      _showSnackBar(
          title: "Success",
          message: "Answers submitted successfully",
          isSuccess: true);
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
    Navigator.pop(context);
  }

  void _showSnackBar(
      {required String title,
      required String message,
      bool isSuccess = false}) {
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
