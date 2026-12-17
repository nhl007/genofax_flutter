import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/questionnaire_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/views/questions/questionnaire_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../theme/dimens.dart';
import '../../theme/text_theme.dart';
import '../../widgets/bullet_point_text.dart';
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
    _applyPreselectedKit();
    _loadKitList();
  }

  void _applyPreselectedKit() {
    final KitInfo? preselected = widget.kitInfo;
    if (preselected == null) return;
    selectedKit = preselected;
    selectedKitId = preselected.id;
    selectedKitCode = preselected.code;
    isQuestionnaireCompleted = preselected.isQuestionnaireCompleted;
    completingMessage = preselected.completingMessage ?? "";
    dropDownHint = _hintFor(preselected);
    questionnaireController.fetchQuestionModuleList(kitId: selectedKitId);
  }

  String _hintFor(KitInfo kit) {
    final DateTime? registeredAt = kit.userRegisteredAt;
    final String registered =
        registeredAt == null ? "" : " (${DateFormat("MMM/y").format(registeredAt)})";
    return "${kit.individual.name}$registered";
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
      body: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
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
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "My Sampling Kits",
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(
                              height: Dimens.marginSmall,
                            ),
                            Text(
                              "Track your Genofax kit and complete our tailored questionnaire for personalized health insights. Find kit details, status updates, and helpful FAQs all in one convenient place.",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      _kitSelectionDropdown(),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Digestive Wellness Questionnaire",
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(
                              height: Dimens.marginSmall,
                            ),
                            Text(
                              "Your personal and health data are important for us to provide you with a detailed personal Gut Status report. We employ cutting-edge data security protocols to guarantee that your data is safe with us.",
                              style: theme.textTheme.bodyMedium,
                            ),
                            BulletPointText(
                              textStyle: theme.textTheme.bodyMedium,
                              text:
                                  'The more questions you answer, the more data we will get to make detailed personal recommendations for you',
                            ),
                            BulletPointText(
                              textStyle: theme.textTheme.bodyMedium,
                              text:
                                  'There are some questions we really need to know, these are marked with an asterisk (*).',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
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
                          itemCount:
                              questionnaireController.mainModuleList.length,
                          itemBuilder: (context, index) {
                            return QuestionModuleItemWidget(
                              questionModuleItem:
                                  questionnaireController.mainModuleList[index],
                              onClicked: () async {
                                if (selectedKitId != 0 &&
                                    selectedKitCode.isNotEmpty) {
                                  Map results = await Navigator.of(context)
                                      .push(MaterialPageRoute<dynamic>(
                                    builder: (BuildContext context) {
                                      return QuestionnairePage(
                                        questionModule: questionnaireController
                                            .mainModuleList[index],
                                        kitId: selectedKitId,
                                        kitCode: selectedKitCode,
                                        isLastModule: index ==
                                            questionnaireController
                                                    .mainModuleList.length -
                                                1,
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
                              color: theme.colorScheme.colorPrimary,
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
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Dimens.marginRegular),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: Dimens.marginMedium,
                                  ),
                                  Text(
                                    "Followup Module",
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(
                                    height: Dimens.marginExtraSmall,
                                  ),
                                  Container(
                                    width: 60,
                                    height: 1.5,
                                    color: theme.colorScheme.colorTertiary,
                                  ),
                                  const SizedBox(
                                    height: Dimens.marginMedium,
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemCount:
                                  questionnaireController.followupModuleList.length,
                              itemBuilder: (context, index) {
                                return QuestionModuleItemWidget(
                                  questionModuleItem: questionnaireController
                                      .followupModuleList[index],
                                  onClicked: () {
                                    if (selectedKitId != 0 &&
                                        selectedKitCode.isNotEmpty) {
                                      Get.to(
                                        () => QuestionnairePage(
                                          questionModule:
                                              questionnaireController
                                                  .followupModuleList[index],
                                          kitId: selectedKitId,
                                          kitCode: selectedKitCode,
                                          isLastModule: index ==
                                              questionnaireController
                                                  .followupModuleList.length -
                                                  1,
                                        ),
                                      );
                                    }
                                  },
                                );
                              },
                            ),
                            const SizedBox(
                              height: Dimens.marginExtraLarge,
                            ),
                          ],
                        )
                      : Container();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kitSelectionDropdown() {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.colorBackgroundButton,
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
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginMedium,
        ),
        child: DropdownButton(
          icon: Icon(
            Icons.keyboard_arrow_down_outlined,
            size: 25,
            color: theme.colorScheme.colorPrimary,
          ),
          dropdownColor: theme.colorScheme.colorBackgroundButton,
          value: selectedKit,
          underline: const SizedBox(),
          isExpanded: true,
          hint: Text(
            dropDownHint,
            style: CommonTextStyle.bodyMedium.copyWith(
              color: theme.colorScheme.colorPrimary,
            ),
          ),
          items: kitList.map((kitItem) {
            return DropdownMenuItem(
              value: kitItem,
              child: Text(
                "${kitItem.individual.name} (${DateFormat("MMM/y").format(
                  kitItem.userRegisteredAt!,
                )})",
                style: CommonTextStyle.bodyMedium.copyWith(
                  color: theme.colorScheme.colorPrimary,
                  fontWeight: kitItem == selectedKit
                      ? FontWeight.w700
                      : FontWeight.w400,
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
                questionnaireController.fetchQuestionModuleList(
                    kitId: selectedKitId);
              });
            }
          },
        ),
      ),
    );
  }

  Future<void> _loadKitList() async {
    final KitListResponse kitListResponse;
    try {
      kitListResponse = await KitRepository().getKitList();
    } catch (error) {
      if (mounted) context.showError(error, title: "Could not load your kits");
      return;
    }
    if (!mounted) return;
    setState(() {
      kitList = kitListResponse.data;
      if (dropDownHint.isEmpty && kitList.isNotEmpty) {
        dropDownHint =
            "${kitList[0].individual.name} (${DateFormat("MMM/y").format(
          kitList[0].userRegisteredAt!,
        )})";
        selectedKit = kitList.first;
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
