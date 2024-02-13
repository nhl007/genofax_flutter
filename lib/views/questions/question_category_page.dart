import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/questionnaire_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/views/questions/questionnaire_page.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';
import '../../widgets/question_category_item_widget.dart';

class QuestionCategoryPage extends StatefulWidget {
  KitInfo? kitInfo;

  QuestionCategoryPage({Key? key, this.kitInfo}) : super(key: key);

  @override
  State<QuestionCategoryPage> createState() => _QuestionCategoryPageState();
}

class _QuestionCategoryPageState extends State<QuestionCategoryPage> {
  var questionnaireController = Get.put(QuestionnaireController());

  var kitList = <KitInfo>[];
  var selectedKitId = 0;
  var selectedKitCode = "";
  KitInfo? selectedKit;
  var dropDownHint = "";
  bool isQuestionnaireCompleted = false;
  var completingMessage = "";

  @override
  void initState() {
    super.initState();
    _loadKitList();
    selectedKit = widget.kitInfo;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: 30,
                          ),
                          child: Card(
                            color: MyTheme.white,
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(
                                left: MyTheme.marginRegular,
                                right: MyTheme.marginRegular,
                                top: 10,
                                bottom: 40,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 60,
                                  ),
                                  SizedBox(
                                    height: MyTheme.marginExtraSmall,
                                  ),
                                  Text(
                                    "My Sampling Kits",
                                    style: textStyleSubHeading.copyWith(
                                      color: MyTheme.colorTextHeading,
                                    ),
                                  ),
                                  SizedBox(
                                    height: MyTheme.marginExtraSmall,
                                  ),
                                  Container(
                                    color: MyTheme.colorSecondary,
                                    width: 120,
                                    height: 2,
                                  ),
                                  SizedBox(
                                    height: MyTheme.marginExtraSmall,
                                  ),
                                  Text(
                                    "Track your Genofax kit and complete our tailored questionnaire for personalized health insights. Find kit details, status updates, and helpful FAQs all in one convenient place.",
                                    style: textStyleRegular,
                                  ),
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
                              decoration: BoxDecoration(color: MyTheme.colorAccent, shape: BoxShape.circle),
                              child: Padding(
                                padding: EdgeInsets.all(MyTheme.marginExtraSmall),
                                child: const Icon(
                                  Icons.arrow_back,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: false,
                          child: Positioned(
                            right: 10,
                            bottom: 0,
                            child: Row(
                              children: [
                                Card(
                                  color: MyTheme.colorPrimary,
                                  child: Padding(
                                    padding: EdgeInsets.all(MyTheme.marginSmall),
                                    child: Column(
                                      children: [
                                        Text(
                                          "Questionnaires",
                                          style: textStyleRegular.copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                        Divider(
                                          thickness: 1,
                                          color: MyTheme.colorViewBackground,
                                        ),
                                        GetX<QuestionnaireController>(
                                          builder: (controller) {
                                            return Text(
                                              questionnaireController.questionCount.value.toString(),
                                              style: textStyleRegular.copyWith(
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Card(
                                  color: MyTheme.colorAccent,
                                  child: Padding(
                                    padding: EdgeInsets.all(MyTheme.marginSmall),
                                    child: Column(
                                      children: [
                                        Text(
                                          "Answered",
                                          style: textStyleRegular.copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 1,
                                          color: Colors.white,
                                        ),
                                        GetX<QuestionnaireController>(
                                          builder: (controller) {
                                            return Text(
                                              questionnaireController.answerCount.value.toString(),
                                              style: textStyleRegular.copyWith(
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MyTheme.marginSmall,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MyTheme.marginRegular,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Digestive Wellness Questionnaire",
                            style: textStyleExtraLarge,
                          ),
                          SizedBox(
                            height: MyTheme.marginExtraSmall,
                          ),
                          Text(
                            "This detailed questionnaire is designed to capture essential aspects of your digestive health. By providing insights across various categories, it aids in crafting a tailored health strategy, ensuring a proactive approach to your gastrointestinal wellness.",
                            style: textStyleRegular,
                          ),
                          SizedBox(
                            height: MyTheme.marginRegular,
                          ),
                          Visibility(
                            visible: isQuestionnaireCompleted,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(MyTheme.cornerRadiusRegular)),
                                color: const Color(0xFFe6fffa),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.grey,
                                    offset: Offset(0.0, 0.1), //(x,y)
                                    blurRadius: 1.0,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    height: 4,
                                    color: const Color(0xFF3db2ac),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(MyTheme.marginSmall),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(top: MyTheme.marginExtraSmall),
                                          child: const Icon(
                                            Icons.info_outline,
                                            size: 30,
                                            color: Color(0xFF3db2ac),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MyTheme.marginSmall,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Report is generating!",
                                                style: textStyleLarge,
                                              ),
                                              Text(
                                                completingMessage,
                                                style: textStyleRegular,
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Visibility(
                            visible: isQuestionnaireCompleted,
                            child: SizedBox(
                              height: MyTheme.marginRegular,
                            ),
                          ),
                          kitList.isNotEmpty
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Choose a Kit",
                                      style: textStyleRegular.copyWith(
                                        color: MyTheme.colorTextDark,
                                      ),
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
                                        padding: EdgeInsets.symmetric(horizontal: MyTheme.marginSmall),
                                        child: DropdownButton(
                                          value: selectedKit == null
                                              ? null
                                              : kitList.firstWhere(
                                                  (element) => selectedKit?.code == element.code,
                                                ),
                                          underline: const SizedBox(),
                                          isExpanded: true,
                                          hint: Text(
                                            dropDownHint,
                                            style: textStyleRegular.copyWith(
                                              color: MyTheme.colorTextDark,
                                            ),
                                          ),
                                          items: kitList.map((kitItem) {
                                            return DropdownMenuItem(
                                              value: kitItem,
                                              child: Text(
                                                "${kitItem.individual.name} - ${kitItem.code}",
                                                style: textStyleRegular.copyWith(
                                                  color: MyTheme.colorTextDark,
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (kitItem) {
                                            if (selectedKit?.id != kitItem?.id) {
                                              setState(() {
                                                selectedKit = kitItem!;
                                                selectedKitId = kitItem.id;
                                                selectedKitCode = kitItem.code;
                                                isQuestionnaireCompleted = kitItem.isQuestionnaireCompleted;
                                                completingMessage = kitItem.completingMessage ?? "";
                                                questionnaireController.fetchQuestionModuleList(kitId: selectedKitId);
                                              });
                                            }
                                          },
                                        ),
                                      ),
                                    )
                                  ],
                                )
                              : Container(),
                          SizedBox(
                            height: MyTheme.marginMedium,
                          ),
                          Text(
                            "Main Module",
                            style: textStyleExtraLarge,
                          ),
                          SizedBox(
                            height: MyTheme.marginExtraSmall,
                          ),
                          Container(
                            width: 90,
                            height: 1.5,
                            color: MyTheme.colorSecondary,
                          ),
                          SizedBox(
                            height: MyTheme.marginMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: GetX<QuestionnaireController>(
              builder: (controller) {
                return questionnaireController.mainModuleList.isNotEmpty
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: questionnaireController.mainModuleList.length,
                        itemBuilder: (context, index) {
                          return QuestionCategoryItemWidget(
                            questionModuleItem: questionnaireController.mainModuleList[index],
                            onClicked: () async {
                              if (selectedKitId != 0 && selectedKitCode.isNotEmpty) {
                                Map results = await Navigator.of(context).push(MaterialPageRoute<dynamic>(
                                  builder: (BuildContext context) {
                                    return QuestionnairePage(
                                      moduleId: questionnaireController.mainModuleList[index].id,
                                      moduleName: questionnaireController.mainModuleList[index].name,
                                      kitId: selectedKitId,
                                      kitCode: selectedKitCode,
                                    );
                                  },
                                ));

                                if (results.containsKey('isSubmitted')) {
                                  _loadQuestionModule();
                                }
                              }
                            },
                          );
                        },
                      )
                    : SizedBox(
                        height: MediaQuery.of(context).size.height * 0.4,
                        width: MediaQuery.of(context).size.width,
                        child: Center(
                          child: CircularProgressIndicator(
                            backgroundColor: MyTheme.colorPrimary,
                            strokeWidth: 5,
                            color: MyTheme.colorItemBackground,
                          ),
                        ),
                      );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: GetX<QuestionnaireController>(
              builder: (controller) {
                return questionnaireController.followupModuleList.isNotEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: MyTheme.marginMedium,
                                ),
                                Text(
                                  "Followup Module",
                                  style: textStyleSubHeading,
                                ),
                                SizedBox(
                                  height: MyTheme.marginExtraSmall,
                                ),
                                Container(
                                  width: 60,
                                  height: 1.5,
                                  color: MyTheme.colorSecondary,
                                ),
                                SizedBox(
                                  height: MyTheme.marginMedium,
                                ),
                              ],
                            ),
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemCount: questionnaireController.mainModuleList.length,
                            itemBuilder: (context, index) {
                              return QuestionCategoryItemWidget(
                                questionModuleItem: questionnaireController.mainModuleList[index],
                                onClicked: () {
                                  if (selectedKitId != 0 && selectedKitCode.isNotEmpty) {
                                    Get.to(
                                      () => QuestionnairePage(
                                        moduleId: questionnaireController.mainModuleList[index].id,
                                        moduleName: questionnaireController.mainModuleList[index].name,
                                        kitId: selectedKitId,
                                        kitCode: selectedKitCode,
                                      ),
                                    );
                                  }
                                },
                              );
                            },
                          ),
                        ],
                      )
                    : Container();
              },
            ),
          )
        ],
      ),
    );
  }

  void _loadKitList() async {
    var kitListResponse = await KitRepository().getKitList();
    setState(() {
      kitList = kitListResponse.data;
      if (dropDownHint.isEmpty && kitList.isNotEmpty) {
        dropDownHint = "${kitList[0].individual.name} - ${kitList[0].code}";
        selectedKitId = kitList[0].id;
        selectedKitCode = kitList[0].code;
        isQuestionnaireCompleted = kitList[0].isQuestionnaireCompleted;
        completingMessage = kitList[0].completingMessage ?? "";
        questionnaireController.fetchQuestionModuleList(kitId: selectedKitId);
      }
    });
  }

  void _loadQuestionModule() {
    questionnaireController.fetchQuestionModuleList(kitId: selectedKitId);
  }
}
