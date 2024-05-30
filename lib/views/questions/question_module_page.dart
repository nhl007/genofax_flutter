import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/questionnaire_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/views/questions/questionnaire_page.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';
import '../../widgets/question_module_item_widget.dart';

class QuestionModulePage extends StatefulWidget {
  KitInfo? kitInfo;

  QuestionModulePage({Key? key, this.kitInfo}) : super(key: key);

  @override
  State<QuestionModulePage> createState() => _QuestionModulePageState();
}

class _QuestionModulePageState extends State<QuestionModulePage> {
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
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Questionnaires",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: 25,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: Container(
        padding: EdgeInsets.all(
          MyTheme.marginRegular,
        ),
        child: CustomScrollView(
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
                      Card(
                        color: MyTheme.colorCardBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            MyTheme.cornerRadiusRegular,
                          ),
                        ),
                        elevation: MyTheme.cardElevationRegular,
                        child: Container(
                          decoration: BoxDecoration(
                            color: MyTheme.colorCardBackground,
                            borderRadius: BorderRadius.circular(
                              MyTheme.cornerRadiusRegular,
                            ),
                          ),
                          width: double.infinity,
                          padding: EdgeInsets.all(
                            MyTheme.marginMedium,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "My Sampling Kits",
                                style: textStyleRegular.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              Text(
                                "Track your Genofax kit and complete our tailored questionnaire for personalized health insights. Find kit details, status updates, and helpful FAQs all in one convenient place.",
                                style: textStyleSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      Card(
                        color: MyTheme.colorCardBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            MyTheme.cornerRadiusRegular,
                          ),
                        ),
                        elevation: MyTheme.cardElevationRegular,
                        child: Container(
                          decoration: BoxDecoration(
                            color: MyTheme.colorCardBackground,
                            borderRadius: BorderRadius.circular(
                              MyTheme.cornerRadiusRegular,
                            ),
                          ),
                          width: double.infinity,
                          padding: EdgeInsets.all(
                            MyTheme.marginMedium,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Digestive Wellness Questionnaire",
                                style: textStyleRegular.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              Text(
                                "Your personal and health data are important for us to provide you with a detailed personal Gut Status report. We employ cutting-edge data security protocols to guarantee that your data is safe with us.",
                                style: textStyleSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                            return QuestionModuleItemWidget(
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
                                return QuestionModuleItemWidget(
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
