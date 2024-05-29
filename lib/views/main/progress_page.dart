import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/auth_controller.dart';
import '../../controller/kit_controller.dart';
import '../../model/kit_info.dart';
import '../../widgets/kit_progress_item_widget.dart';
import '../kit/add_kit/add_kit_page.dart';
import '../questions/question_category_page.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  var authController = Get.put(AuthController());
  var kitController = Get.put(KitController());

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
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Progress",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          splashRadius: 20,
          icon: Icon(
            size: 24,
            Icons.notifications_none,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginRegular,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Text(
              "Welcome!",
              style: textStyleSubHeading.copyWith(
                color: MyTheme.colorSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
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
              height: MyTheme.marginRegular,
            ),
            GetX<KitController>(
              builder: (controller) {
                if (kitController.kitList.isEmpty) {
                  return Container(
                    margin: EdgeInsets.all(
                      MyTheme.marginRegular,
                    ),
                    child: Center(
                      child: CircularProgressIndicator(
                        backgroundColor: MyTheme.colorPrimary,
                        strokeWidth: 5,
                        color: MyTheme.colorItemBackground,
                      ),
                    ),
                  );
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
                        height: MyTheme.marginRegular,
                      ),
                      _buildKitStatusCard(
                        selectedKit ?? kitController.kitList.last,
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      KitProgressItemWidget(
                        kitInfo: selectedKit ?? kitController.kitList.last,
                      ),
                    ],
                  );
                }
              },
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _buildQuestionnaireCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _buildAddKitCard(),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            ContactUsCard(
              onTap: () {},
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
          ],
        ),
      ),
    );
  }

  _buildKitSelectionDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: MyTheme.colorTagBackground,
        borderRadius: BorderRadius.all(
          Radius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        border: Border.all(
          color: MyTheme.colorSecondary,
          width: 0.5,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginMedium,
        ),
        child: DropdownButton(
          icon: Icon(
            Icons.keyboard_arrow_down_outlined,
            size: 25,
            color: MyTheme.colorSecondary,
          ),
          dropdownColor: MyTheme.colorTagBackground,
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
    return Card(
      color: MyTheme.white,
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
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginSmall,
          vertical: MyTheme.marginMedium,
        ),
        child: Row(
          children: [
            Text(
              "Progress",
              style: textStyleRegular.copyWith(
                color: MyTheme.colorTextDark,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Text(
              kitInfo.progress,
              style: textStyleExtraSmall.copyWith(
                color: MyTheme.colorSecondary,
              ),
            ),
            SizedBox(
              width: MyTheme.marginSmall,
            ),
            GestureDetector(
              onTap: () {},
              child: Icon(
                Icons.keyboard_arrow_right,
                size: 25,
                color: kitInfo.resultPublishedAt != null ? MyTheme.colorSecondary : MyTheme.colorItemDisabled,
              ),
            )
          ],
        ),
      ),
    );
  }

  _buildQuestionnaireCard() {
    return Card(
      color: MyTheme.white,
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
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginSmall,
          vertical: MyTheme.marginMedium,
        ),
        child: Column(
          children: [
            Text(
              "Complete the Questionnaire",
              style: textStyleLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            Text(
              "Your report is shaping up! To enhance its accuracy and personalization, please complete our brief health questionnaire. Your insights await!",
              style: textStyleSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            MaterialButton(
              elevation: 0,
              hoverElevation: 0,
              focusElevation: 0,
              highlightElevation: 0,
              onPressed: () {
                Get.to(
                  () => QuestionCategoryPage(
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
                  color: MyTheme.white,
                  fontSize: MyTheme.textSizeSmall,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildAddKitCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusLarge,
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
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginSmall,
          vertical: MyTheme.marginMedium,
        ),
        child: Column(
          children: [
            Text(
              "Add Another Kit",
              style: textStyleLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            Text(
              "Considering another kit for yourself or a loved one? Add it now and amplify your wellness journey.",
              style: textStyleSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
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
                  color: MyTheme.white,
                  fontSize: MyTheme.textSizeSmall,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
