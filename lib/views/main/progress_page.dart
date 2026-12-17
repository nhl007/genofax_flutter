import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Progress",
          style: theme.textTheme.displayMedium,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            Text(
              "Welcome!",
              style: theme.textTheme.headlineLarge,
            ),
            const SizedBox(
              height: Dimens.marginSmall,
            ),
            GetX<AuthController>(
              builder: (controller) {
                return RichText(
                  text: TextSpan(
                    style: theme.textTheme.bodyMedium,
                    children: [
                      TextSpan(
                        text: "${authController.userName}, ",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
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
            const SizedBox(
              height: Dimens.marginRegular,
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
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      _buildKitStatusCard(
                        selectedKit ?? kitController.kitList.last,
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      KitProgressItemWidget(
                        kitInfo: selectedKit ?? kitController.kitList.last,
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      _buildQuestionnaireCard(),
                    ],
                  );
                }
              },
            ),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _buildAddKitCard(),
            const SizedBox(
              height: Dimens.marginMedium,
            ),
            ContactUsCard(
              onTap: () {
                Get.to(() => const ContactUsPage());
              },
            ),
            const SizedBox(
              height: Dimens.marginMedium,
            ),
          ],
        ),
      ),
    );
  }

  _buildKitSelectionDropdown() {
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
          style: CommonTextStyle.bodyMedium.copyWith(
            color: theme.colorScheme.colorPrimary,
          ),
          underline: const SizedBox(),
          isExpanded: true,
          hint: Text(
            dropDownHint,
            style: CommonTextStyle.bodyMedium.copyWith(
              color: theme.colorScheme.colorPrimary,
            ),
          ),
          items: kitController.kitList.map((kitItem) {
            return DropdownMenuItem(
              value: kitItem,
              child: Text(
                "${kitItem.individual.name} (${DateFormat("MMM/y").format(
                  kitItem.userRegisteredAt!,
                )})",
                style: CommonTextStyle.bodyMedium.copyWith(
                  color: theme.colorScheme.colorPrimary,
                  fontWeight: selectedKit == kitItem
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
              });
            }
          },
        ),
      ),
    );
  }

  _buildKitStatusCard(KitInfo kitInfo) {
    final theme = Theme.of(context);
    return CustomCard(
      child: Row(
        children: [
          Text(
            "Progress",
            style: CommonTextStyle.titleMedium.copyWith(
              color: theme.colorScheme.colorPrimary,
            ),
          ),
          const Spacer(),
          Text(
            kitInfo.progress,
            style: CommonTextStyle.bodySmall.copyWith(
              color: theme.colorScheme.colorPrimary,
            ),
          ),
          const SizedBox(
            width: Dimens.marginSmall,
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
              color: kitInfo.resultPublishedAt != null ? theme.colorScheme.colorTertiary : theme.colorScheme.colorTextDisabled,
            ),
          )
        ],
      ),
    );
  }

  _buildQuestionnaireCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        children: [
          Text(
            "Complete the Questionnaire",
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          Text(
            "Your report is shaping up! To enhance its accuracy and personalization, please complete our brief health questionnaire. Your insights await!",
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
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
            color: theme.colorScheme.colorPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            height: 40,
            child: Text(
              "Click Here to Start",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextInverse,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildAddKitCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        children: [
          Text(
            "Add Another Kit",
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          Text(
            "Considering another kit for yourself or a loved one? Add it now and amplify your wellness journey.",
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          MaterialButton(
            elevation: 0,
            hoverElevation: 0,
            focusElevation: 0,
            highlightElevation: 0,
            onPressed: () {
              Get.to(() => const AddKitPage());
            },
            color: theme.colorScheme.colorPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            height: 40,
            child: Text(
              "Register Kit",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextInverse,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
