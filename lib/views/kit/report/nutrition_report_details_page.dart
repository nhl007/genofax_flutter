import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/gradient_progressbar.dart';
import 'package:get/get.dart';

import '../../../controller/kit_controller.dart';
import '../../../widgets/food_item_vertical_widget.dart';
import '../../others/contact_us_page.dart';

class NutritionReportDetailsPage extends StatefulWidget {
  final FoodAndNutrition reportItem;

  const NutritionReportDetailsPage({Key? key, required this.reportItem}) : super(key: key);

  @override
  State<NutritionReportDetailsPage> createState() => _NutritionReportDetailsPageState();
}

class _NutritionReportDetailsPageState extends State<NutritionReportDetailsPage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    kitController.fetchNutritionPageInfo();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.reportItem.name,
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
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: Dimens.marginRegular,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              _headingSection(),
              _reportDetailsSection(),
              _foodSection(),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              ContactUsCard(
                onTap: () {
                  Get.to(() => const ContactUsPage());
                },
              ),
              const SizedBox(
                height: Dimens.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headingSection() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Food Associated Bacteria",
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          Html(
            data: widget.reportItem.description,
            style: {
              "body": CommonTextStyle.htmlBodyMedium.copyWith(
                color: theme.colorScheme.colorTextBody,
              ),
            },
          ),
        ],
      ),
    );
  }

  Widget _reportDetailsSection() {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.reportItem.scores.length,
      itemBuilder: (BuildContext context, int index) {
        return _reportDetails(widget.reportItem.scores[index]);
      },
    );
  }

  Widget _reportDetails(Score score) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(
        top: Dimens.marginRegular,
      ),
      child: CustomCard(
        child: Column(
          children: [
            Html(
              data: score.name,
              style: {
                "body": CommonTextStyle.htmlBodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.colorPrimary,
                ),
              },
            ),
            const SizedBox(
              height: Dimens.marginSmall,
            ),
            GradientProgressbar(
              progress: score.position,
            ),
            const SizedBox(
              height: Dimens.marginSmall,
            ),
            Html(
              data: score.desc,
              style: {
                "body": CommonTextStyle.htmlBodyMedium.copyWith(
                  color: theme.colorScheme.colorTextBody,
                ),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _foodSection() {
    final textTheme = Theme.of(context).textTheme;
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Food to focus on",
            style: textTheme.titleSmall,
          ),
          const SizedBox(
            height: Dimens.marginSmall,
          ),
          Text(
            "List of beneficial 1ouds based an the results of your Genofax® test. Adding them to your die can reduce your disease risks, strengthen your immune system and immure well-being",
            style: textTheme.bodyMedium,
          ),
          const SizedBox(
            height: Dimens.marginSmall,
          ),
          SizedBox(
            height: 320,
            child: GetX<KitController>(
              builder: (controller) {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: kitController.foodList.length,
                  itemBuilder: (context, index) {
                    return FoodItemVerticalWidget(
                      food: kitController.foodList[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
