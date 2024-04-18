import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/others/faq_list_page.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class ReportDetailsPage extends StatefulWidget {
  final ReportItem reportItem;

  const ReportDetailsPage({Key? key, required this.reportItem}) : super(key: key);

  @override
  State<ReportDetailsPage> createState() => _ReportDetailsPageState();
}

class _ReportDetailsPageState extends State<ReportDetailsPage> {
  ScreenshotController screenshotController = ScreenshotController();
  var _isAnimated = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 50), () {
      setState(() {
        _isAnimated = true;
      });
    });
  }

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
                            padding: EdgeInsets.symmetric(
                              horizontal: MyTheme.marginRegular,
                            ),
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
                                height: 60,
                              ),
                              SizedBox(
                                width: MyTheme.marginSmall,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.reportItem.name!,
                                      style: TextStyle(
                                        color: MyTheme.colorTextDark,
                                        fontSize: MyTheme.textSizeHeadingSmall,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                          color: _getColor(
                                            widget.reportItem.position!,
                                            widget.reportItem.lowMax!,
                                            widget.reportItem.averageMax!,
                                          ),
                                          borderRadius: const BorderRadius.all(Radius.circular(4))),
                                      child: Padding(
                                        padding: const EdgeInsets.all(3),
                                        child: Text(
                                          widget.reportItem.group!,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: MyTheme.textSizeRegular,
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: MyTheme.marginLarge,
                        ),
                        Card(
                          color: MyTheme.white,
                          elevation: 3,
                          child: Padding(
                            padding: EdgeInsets.all(MyTheme.marginRegular),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 40,
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 25),
                                        child: Container(
                                          width: double.infinity,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(4),
                                            gradient: LinearGradient(
                                              colors: !widget.reportItem.isReversed!
                                                  ? <Color>[
                                                      MyTheme.colorDanger,
                                                      MyTheme.colorDanger,
                                                      MyTheme.colorSafe,
                                                      MyTheme.colorSafe,
                                                      MyTheme.colorExcellent,
                                                      MyTheme.colorExcellent,
                                                    ]
                                                  : <Color>[
                                                      MyTheme.colorExcellent,
                                                      MyTheme.colorExcellent,
                                                      MyTheme.colorSafe,
                                                      MyTheme.colorSafe,
                                                      MyTheme.colorDanger,
                                                      MyTheme.colorDanger,
                                                    ],
                                              begin: const FractionalOffset(0.0, 0.0),
                                              end: const FractionalOffset(1.0, 0.0),
                                              stops: [
                                                0.0,
                                                widget.reportItem.lowMax! / 100 - 0.07,
                                                widget.reportItem.lowMax! / 100 + 0.07,
                                                widget.reportItem.averageMax! / 100 - 0.07,
                                                widget.reportItem.averageMax! / 100 + 0.07,
                                                1.0
                                              ],
                                              tileMode: TileMode.clamp,
                                            ),
                                          ),
                                        ),
                                      ),
                                      AnimatedPositioned(
                                        duration: const Duration(milliseconds: 500),
                                        left: _isAnimated
                                            ? (MediaQuery.of(context).size.width -
                                                    (widget.reportItem.position == 100 ? 76 : 68)) *
                                                widget.reportItem.position! /
                                                100
                                            : 0,
                                        top: 0,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              widget.reportItem.position!.toString(),
                                              style: textStyleRegular.copyWith(
                                                color: _getColor(
                                                  widget.reportItem.position!,
                                                  widget.reportItem.lowMax!,
                                                  widget.reportItem.averageMax!,
                                                ),
                                                height: 1.1,
                                              ),
                                            ),
                                            Container(
                                              height: 21,
                                              width: 21,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                    color: _getColor(
                                                      widget.reportItem.position!,
                                                      widget.reportItem.lowMax!,
                                                      widget.reportItem.averageMax!,
                                                    ),
                                                    width: 2),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: MyTheme.marginMedium,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          height: 5,
                                          width: 30,
                                          color: !widget.reportItem.isReversed!
                                              ? MyTheme.colorDanger
                                              : MyTheme.colorExcellent,
                                        ),
                                        SizedBox(
                                          height: MyTheme.marginExtraSmall,
                                        ),
                                        Text(
                                          widget.reportItem.firstLabel!,
                                          style: textStyleRegular.copyWith(
                                            color: MyTheme.colorTextDark,
                                          ),
                                        )
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          height: 5,
                                          width: 30,
                                          color: MyTheme.colorSafe,
                                        ),
                                        SizedBox(
                                          height: MyTheme.marginExtraSmall,
                                        ),
                                        Text(
                                          widget.reportItem.secondLabel!,
                                          style: textStyleRegular.copyWith(
                                            color: MyTheme.colorTextDark,
                                          ),
                                        )
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          height: 5,
                                          width: 30,
                                          color: !widget.reportItem.isReversed!
                                              ? MyTheme.colorExcellent
                                              : MyTheme.colorDanger,
                                        ),
                                        SizedBox(
                                          height: MyTheme.marginExtraSmall,
                                        ),
                                        Text(
                                          widget.reportItem.thirdLabel!,
                                          style: textStyleRegular.copyWith(
                                            color: MyTheme.colorTextDark,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Html(
                                data: widget.reportItem.description!,
                                style: {
                                  "body": htmlTextStyle.copyWith(
                                    color: MyTheme.colorTextDark,
                                  ),
                                },
                              ),
                              Visibility(
                                visible: widget.reportItem.insights != null,
                                child: SizedBox(
                                  height: MyTheme.marginRegular,
                                ),
                              ),
                              Visibility(
                                visible: widget.reportItem.insights != null,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: MyTheme.colorInsightBackground,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(
                                        MyTheme.cornerRadiusLarge,
                                      ),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: MyTheme.marginSmall,
                                      horizontal: MyTheme.marginMedium,
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Insight and recommendation",
                                          style: textStyleRegular.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: MyTheme.colorTextDark,
                                          ),
                                        ),
                                        SizedBox(
                                          height: MyTheme.marginExtraSmall,
                                        ),
                                        Html(
                                          data: widget.reportItem.insights ?? "",
                                          style: {
                                            "body": htmlTextStyle.copyWith(
                                              color: MyTheme.colorTextDark,
                                            ),
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: MyTheme.marginLarge,
                              ),
                              Text(
                                "Score Ranges",
                                style: TextStyle(
                                  fontSize: MyTheme.textSizeExtraLarge,
                                  color: MyTheme.colorTextDark,
                                ),
                              ),
                              const SizedBox(
                                height: 2,
                              ),
                              Container(
                                width: 65,
                                height: 1,
                                color: MyTheme.colorSecondary,
                              ),
                              SizedBox(
                                height: MyTheme.marginRegular,
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 4,
                                    height: 20,
                                    color:
                                        !widget.reportItem.isReversed! ? MyTheme.colorDanger : MyTheme.colorExcellent,
                                  ),
                                  SizedBox(
                                    width: MyTheme.marginExtraSmall,
                                  ),
                                  Text(
                                    "${widget.reportItem.firstLabel}: ${widget.reportItem.minValue!.toInt()} - ${widget.reportItem.lowMax!.toInt()}",
                                    style: TextStyle(fontSize: MyTheme.textSizeLarge, color: MyTheme.colorTextDark),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: MyTheme.marginSmall),
                                child: Text(
                                  "Nearly ${widget.reportItem.lowPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                  style: textStyleRegular,
                                ),
                              ),
                              SizedBox(
                                height: MyTheme.marginMedium,
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 4,
                                    height: 20,
                                    color: MyTheme.colorSafe,
                                  ),
                                  SizedBox(
                                    width: MyTheme.marginExtraSmall,
                                  ),
                                  Text(
                                    "${widget.reportItem.secondLabel}: ${widget.reportItem.lowMax!.toInt() + 1} - ${widget.reportItem.averageMax!.toInt()}",
                                    style: TextStyle(fontSize: MyTheme.textSizeLarge, color: MyTheme.colorTextDark),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: MyTheme.marginSmall),
                                child: Text(
                                  "Nearly ${widget.reportItem.avgPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                  style: textStyleRegular,
                                ),
                              ),
                              SizedBox(
                                height: MyTheme.marginMedium,
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 4,
                                    height: 20,
                                    color:
                                        !widget.reportItem.isReversed! ? MyTheme.colorExcellent : MyTheme.colorDanger,
                                  ),
                                  SizedBox(
                                    width: MyTheme.marginExtraSmall,
                                  ),
                                  Text(
                                    "${widget.reportItem.thirdLabel}: ${widget.reportItem.averageMax!.toInt() + 1} - ${widget.reportItem.maxValue!.toInt()}",
                                    style: TextStyle(
                                      fontSize: MyTheme.textSizeLarge,
                                      color: MyTheme.colorTextDark,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: MyTheme.marginSmall),
                                child: Text(
                                  "Nearly ${widget.reportItem.highPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                  style: textStyleRegular,
                                ),
                              ),
                              SizedBox(
                                height: MyTheme.marginLarge,
                              ),
                            ],
                          ),
                        )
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
                              style: textStyleLarge.copyWith(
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
                              style: textStyleLarge.copyWith(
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

  _getColor(num position, num lowMax, num highMax) {
    if (position <= lowMax) {
      return !widget.reportItem.isReversed! ? MyTheme.colorDanger : MyTheme.colorExcellent;
    } else if (lowMax < position && position <= highMax) {
      return MyTheme.colorSafe;
    } else {
      return !widget.reportItem.isReversed! ? MyTheme.colorExcellent : MyTheme.colorDanger;
    }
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
