import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/gradient_progressbar.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../controller/kit_controller.dart';
import '../../../widgets/food_item_vertical_widget.dart';

class NutritionReportDetailsPage extends StatefulWidget {
  final FoodAndNutrition reportItem;

  const NutritionReportDetailsPage({Key? key, required this.reportItem})
      : super(key: key);

  @override
  State<NutritionReportDetailsPage> createState() =>
      _NutritionReportDetailsPageState();
}

class _NutritionReportDetailsPageState
    extends State<NutritionReportDetailsPage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    kitController.fetchNutritionPageInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          widget.reportItem.name,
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
            size: MyTheme.backArrowSize,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: MyTheme.marginRegular,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              _headingSection(),
              _reportDetailsSection(),
              _foodSection(),
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              ContactUsCard(onTap: () {
                _launchUrl(Uri.parse("https://genofax.com/contact-us"));
              }),
              SizedBox(
                height: MyTheme.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headingSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Food Associated Bacteria",
            style: textStyleRegular.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
          ),
          Html(
            data: widget.reportItem.description,
            style: {
              "body": htmlTextStyle.copyWith(
                  fontSize: FontSize(
                MyTheme.textSizeSmall,
              )),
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
    return Container(
      margin: EdgeInsets.only(
        top: MyTheme.marginRegular,
      ),
      child: CustomCard(
        child: Column(
          children: [
            Html(
              data: score.name,
              style: {
                "body": htmlTextStyle.copyWith(
                  fontSize: FontSize(
                    MyTheme.textSizeSmall,
                  ),
                  fontWeight: FontWeight.w700,
                ),
              },
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            GradientProgressbar(
              progress: score.position,
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Html(
              data: score.desc,
              style: {
                "body": htmlTextStyle.copyWith(
                  fontSize: FontSize(
                    MyTheme.textSizeSmall,
                  ),
                ),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _foodSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Food to focus on",
            style: textStyleSmall.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: MyTheme.marginSmall,
          ),
          Text(
            "List of beneficial 1ouds based an the results of your Genofax® test. Adding them to your die can reduce your disease risks, strengthen your immune system and immure well-being",
            style: textStyleSmall,
          ),
          SizedBox(
            height: MyTheme.marginSmall,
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

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
