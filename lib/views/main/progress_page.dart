import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/auth_controller.dart';
import '../../controller/kit_controller.dart';
import '../../model/kit_info.dart';
import '../../widgets/kit_progress_item_widget.dart';
import '../kit/add_kit/add_kit_page.dart';
import '../others/contact_us_page.dart';
import '../questions/question_module_page.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  var authController = Get.put(AuthController());
  var kitController = Get.put(KitController());
  final _navigationController = Get.put(NavigationController());

  KitInfo? selectedKit;
  var dropDownHint = "";

  @override
  void initState() {
    super.initState();
    authController.fetchUserProfile();
    kitController.fetchKitList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Progress",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            Text(
              "Welcome!",
              style: textStyleSubHeading.copyWith(
                color: ThemeColors.colorSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            GetX<AuthController>(
              builder: (controller) {
                return RichText(
                  text: TextSpan(
                    style: textStyleSmall,
                    children: [
                      TextSpan(
                        text: "${authController.userName}, ",
                        style: textStyleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text: " your progress status to personalized gut health insights.",
                      )
                    ],
                  ),
                );
              },
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            GetX<KitController>(
              builder: (controller) {
                if (kitController.kitList.isEmpty) {
                  return Container();
                } else {
                  if (dropDownHint.isEmpty) {
                    dropDownHint = "${kitController.kitList.last.individual.name} (${DateFormat("MMM/y").format(
                      kitController.kitList.last.userRegisteredAt!,
                    )})";
                  }
                  return Column(
                    children: [
                      _buildKitSelectionDropdown(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _buildKitStatusCard(
                        selectedKit ?? kitController.kitList.last,
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      KitProgressItemWidget(
                        kitInfo: selectedKit ?? kitController.kitList.last,
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _buildQuestionnaireCard(),
                    ],
                  );
                }
              },
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _buildAddKitCard(),
            SizedBox(
              height: ThemeColors.marginMedium,
            ),
            ContactUsCard(
              onTap: () {
                Get.to(() => const ContactUsPage());
              },
            ),
            SizedBox(
              height: ThemeColors.marginMedium,
            ),
          ],
        ),
      ),
    );
  }

  _buildKitSelectionDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: ThemeColors.colorTagBackground,
        borderRadius: BorderRadius.all(
          Radius.circular(
            ThemeColors.cornerRadiusRegular,
          ),
        ),
        border: Border.all(
          color: ThemeColors.colorSecondary,
          width: 0.5,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginMedium,
        ),
        child: DropdownButton(
          icon: Icon(
            Icons.keyboard_arrow_down_outlined,
            size: 25,
            color: ThemeColors.colorSecondary,
          ),
          dropdownColor: ThemeColors.colorTagBackground,
          value: selectedKit,
          underline: const SizedBox(),
          isExpanded: true,
          hint: Text(
            dropDownHint,
            style: textStyleSmall,
          ),
          items: kitController.kitList.map((kitItem) {
            return DropdownMenuItem(
              value: kitItem,
              child: Text(
                "${kitItem.individual.name} (${DateFormat("MMM/y").format(
                  kitItem.userRegisteredAt!,
                )})",
                style: textStyleSmall,
              ),
            );
          }).toList(),
          onChanged: (kitItem) {
            if (selectedKit?.id != kitItem?.id) {
              setState(() {
                selectedKit = kitItem!;
              });
            }
          },
        ),
      ),
    );
  }

  _buildKitStatusCard(KitInfo kitInfo) {
    return CustomCard(
      child: Row(
        children: [
          Text(
            "Progress",
            style: textStyleRegular.copyWith(
              color: ThemeColors.colorTextPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Text(
            kitInfo.progress,
            style: textStyleExtraSmall.copyWith(
              color: ThemeColors.colorSecondary,
            ),
          ),
          SizedBox(
            width: ThemeColors.marginSmall,
          ),
          GestureDetector(
            onTap: () {
              if (kitInfo.resultPublishedAt != null) {
                _navigationController.selectedNavigation.value = 0;
              }
            },
            child: Icon(
              Icons.keyboard_arrow_right,
              size: 25,
              color: kitInfo.resultPublishedAt != null ? ThemeColors.colorSecondary : ThemeColors.colorItemDisabled,
            ),
          )
        ],
      ),
    );
  }

  _buildQuestionnaireCard() {
    return CustomCard(
      child: Column(
        children: [
          Text(
            "Complete the Questionnaire",
            style: textStyleLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "Your report is shaping up! To enhance its accuracy and personalization, please complete our brief health questionnaire. Your insights await!",
            style: textStyleSmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          MaterialButton(
            elevation: 0,
            hoverElevation: 0,
            focusElevation: 0,
            highlightElevation: 0,
            onPressed: () {
              Get.to(
                () => QuestionModulePage(
                  kitInfo: selectedKit ?? kitController.kitList.last,
                ),
              );
            },
            color: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            height: 40,
            child: Text(
              "Click Here to Start",
              style: TextStyle(
                color: ThemeColors.white,
                fontSize: ThemeColors.textSizeSmall,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildAddKitCard() {
    return CustomCard(
      child: Column(
        children: [
          Text(
            "Add Another Kit",
            style: textStyleLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "Considering another kit for yourself or a loved one? Add it now and amplify your wellness journey.",
            style: textStyleSmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          MaterialButton(
            elevation: 0,
            hoverElevation: 0,
            focusElevation: 0,
            highlightElevation: 0,
            onPressed: () {
              Get.to(() => AddKitPage());
            },
            color: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            height: 40,
            child: Text(
              "Register Kit",
              style: TextStyle(
                color: ThemeColors.white,
                fontSize: ThemeColors.textSizeSmall,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
