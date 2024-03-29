import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

import '../others/faq_list_page.dart';

class NutritionReportDetailsPage extends StatefulWidget {
  final FoodAndNutrition reportItem;

  const NutritionReportDetailsPage({Key? key, required this.reportItem}) : super(key: key);

  @override
  State<NutritionReportDetailsPage> createState() => _NutritionReportDetailsPageState();
}

class _NutritionReportDetailsPageState extends State<NutritionReportDetailsPage> {
  ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Screenshot(
                  controller: screenshotController,
                  child: Container(
                    color: MyTheme.colorBackground,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 70,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
                            child: Row(
                              children: [
                                const Icon(Icons.keyboard_arrow_left),
                                Text(
                                  "Scores",
                                  style: TextStyle(
                                    fontSize: MyTheme.textSizeExtraLarge,
                                    color: MyTheme.colorTextDark,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: MyTheme.marginRegular,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: MyTheme.marginRegular,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: MyTheme.colorPrimary,
                                width: 8,
                                height: 30,
                              ),
                              SizedBox(
                                width: MyTheme.marginSmall,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.reportItem.name,
                                      style: TextStyle(
                                        color: MyTheme.colorTextDark,
                                        fontSize: MyTheme.textSizeHeadingSmall,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: MyTheme.marginRegular,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: MyTheme.marginRegular,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Html(
                                data: widget.reportItem.description,
                                style: {
                                  "body": htmlTextStyle,
                                },
                              ),
                              SizedBox(
                                height: MyTheme.marginLarge,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    "assets/icons/ic_veggie.png",
                                    height: 18,
                                  ),
                                  SizedBox(
                                    width: MyTheme.marginSmall,
                                  ),
                                  Expanded(
                                    child: Html(
                                      data: widget.reportItem.scores[0].name,
                                      style: {
                                        "body": htmlTextStyle.copyWith(
                                          maxLines: 4,
                                          fontSize: FontSize(
                                            MyTheme.textSizeExtraLarge,
                                          ),
                                          color: MyTheme.colorTextDark,
                                        ),
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              LinearPercentIndicator(
                                padding: EdgeInsets.zero,
                                width: MediaQuery.of(context).size.width * 0.7,
                                animation: true,
                                animationDuration: 1000,
                                lineHeight: 30.0,
                                center: SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: MyTheme.marginSmall,
                                    ),
                                    child: Text(
                                      "${widget.reportItem.scores[0].position}%",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: MyTheme.textSizeRegular,
                                      ),
                                    ),
                                  ),
                                ),
                                barRadius: const Radius.circular(20),
                                percent: widget.reportItem.scores[0].position / 100,
                                progressColor: Colors.black,
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              Html(
                                data: widget.reportItem.scores[0].desc,
                                style: {
                                  "body": htmlTextStyle,
                                },
                              ),
                              SizedBox(
                                height: MyTheme.marginLarge,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    "assets/icons/ic_meat.png",
                                    height: 18,
                                  ),
                                  SizedBox(
                                    width: MyTheme.marginSmall,
                                  ),
                                  Expanded(
                                    child: Html(
                                      data: widget.reportItem.scores[1].name,
                                      style: {
                                        "body": htmlTextStyle.copyWith(
                                          maxLines: 4,
                                          fontSize: FontSize(
                                            MyTheme.textSizeExtraLarge,
                                          ),
                                          color: MyTheme.colorTextDark,
                                        ),
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              LinearPercentIndicator(
                                padding: EdgeInsets.zero,
                                width: MediaQuery.of(context).size.width * 0.7,
                                animation: true,
                                animationDuration: 1000,
                                lineHeight: 30.0,
                                center: SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: MyTheme.marginSmall,
                                    ),
                                    child: Text(
                                      "${widget.reportItem.scores[1].position}%",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: MyTheme.textSizeRegular,
                                      ),
                                    ),
                                  ),
                                ),
                                barRadius: const Radius.circular(20),
                                percent: widget.reportItem.scores[1].position / 100,
                                progressColor: Colors.black,
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              Html(
                                data: widget.reportItem.scores[1].desc,
                                style: {
                                  "body": htmlTextStyle,
                                },
                              ),
                              Visibility(
                                visible: widget.reportItem.scores.length == 3,
                                child: SizedBox(
                                  height: MyTheme.marginLarge,
                                ),
                              ),
                              Visibility(
                                visible: widget.reportItem.scores.length == 3,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/icons/ic_fibre.png",
                                      height: 18,
                                    ),
                                    SizedBox(
                                      width: MyTheme.marginSmall,
                                    ),
                                    Expanded(
                                      child: Html(
                                        data: widget.reportItem.scores.length == 3
                                            ? widget.reportItem.scores[2].name
                                            : "",
                                        style: {
                                          "body": htmlTextStyle.copyWith(
                                            maxLines: 4,
                                            fontSize: FontSize(
                                              MyTheme.textSizeExtraLarge,
                                            ),
                                            color: MyTheme.colorTextDark,
                                          ),
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Visibility(
                                visible: widget.reportItem.scores.length == 3,
                                child: SizedBox(
                                  height: MyTheme.marginSmall,
                                ),
                              ),
                              Visibility(
                                visible: widget.reportItem.scores.length == 3,
                                child: LinearPercentIndicator(
                                  padding: EdgeInsets.zero,
                                  width: MediaQuery.of(context).size.width * 0.7,
                                  animation: true,
                                  animationDuration: 1000,
                                  lineHeight: 30.0,
                                  center: SizedBox(
                                    width: MediaQuery.of(context).size.width,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: MyTheme.marginSmall,
                                      ),
                                      child: Text(
                                        "${widget.reportItem.scores.length == 3 ? widget.reportItem.scores[2].position : 0}%",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: MyTheme.textSizeRegular,
                                        ),
                                      ),
                                    ),
                                  ),
                                  barRadius: const Radius.circular(20),
                                  percent: widget.reportItem.scores.length == 3
                                      ? widget.reportItem.scores[2].position / 100
                                      : 0.2,
                                  progressColor: Colors.black,
                                ),
                              ),
                              Visibility(
                                visible: widget.reportItem.scores.length == 3,
                                child: SizedBox(
                                  height: MyTheme.marginSmall,
                                ),
                              ),
                              Visibility(
                                visible: widget.reportItem.scores.length == 3,
                                child: Html(
                                  data: widget.reportItem.scores.length == 3 ? widget.reportItem.scores[2].desc : "",
                                  style: {
                                    "body": htmlTextStyle,
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: MyTheme.marginExtraLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  color: MyTheme.white,
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MyTheme.marginRegular,
                      vertical: MyTheme.marginMedium,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              captureScreenshotAndShare();
                            },
                            child: Text(
                              "Share My Results",
                              style: textStyleExtraLarge.copyWith(
                                color: MyTheme.colorAccent,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginMedium,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const FaqListPage());
                            },
                            child: Text(
                              "Learn more",
                              style: textStyleExtraLarge.copyWith(
                                color: MyTheme.colorAccent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  void captureScreenshotAndShare() async {
    var image = await screenshotController.capture();
    if (image != null && context.mounted) {
      final Size size = MediaQuery.of(context).size;

      final directory = await getApplicationDocumentsDirectory();
      final imagePath = await File('${directory.path}/health_score.png').create();
      await imagePath.writeAsBytes(image);

      Share.shareXFiles(
        [XFile(imagePath.path)],
        sharePositionOrigin: Rect.fromLTWH(0, 0, size.width, size.height / 2),
      );
    }
  }
}
