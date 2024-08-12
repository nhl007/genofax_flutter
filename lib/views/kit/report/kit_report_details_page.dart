import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/views/others/reference_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

import '../../../widgets/progressbar/segmented_progressbar_labeled.dart';

class ReportDetailsPage extends StatefulWidget {
  final ReportItem reportItem;

  const ReportDetailsPage({Key? key, required this.reportItem})
      : super(key: key);

  @override
  State<ReportDetailsPage> createState() => _ReportDetailsPageState();
}

class _ReportDetailsPageState extends State<ReportDetailsPage> {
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
      appBar: AppBar(
        title: Text(
          "Score Details",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
        ),
      ),
      body: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: ThemeColors.marginRegular,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Text(
                          widget.reportItem.name!,
                          style: textStyleRegular.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: SegmentedProgressBarLabeled(
                          progress: widget.reportItem.position!,
                          lowMax: widget.reportItem.lowMax!,
                          averageMax: widget.reportItem.averageMax!,
                          label1: widget.reportItem.firstLabel!,
                          label2: widget.reportItem.secondLabel!,
                          label3: widget.reportItem.thirdLabel!,
                          isReversed: widget.reportItem.isReversed!,
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        backgroundColor: _getColor(
                          widget.reportItem.position!,
                          widget.reportItem.lowMax!,
                          widget.reportItem.averageMax!,
                        ),
                        child: Text(
                          widget.reportItem.footer ?? "",
                          style: textStyleSmall.copyWith(
                            color: _getTextColor(
                              widget.reportItem.position!,
                              widget.reportItem.lowMax!,
                              widget.reportItem.averageMax!,
                            ),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Insight and Recommendation",
                              style: textStyleRegular.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: ThemeColors.marginExtraSmall,
                            ),
                            Html(
                              data: widget.reportItem.insights ?? "",
                              style: {
                                "body": htmlTextStyle.copyWith(
                                  fontSize: FontSize(
                                    ThemeColors.textSizeSmall,
                                  ),
                                  color: ThemeColors.colorTextPrimary,
                                ),
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Interpretation",
                              style: textStyleRegular.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: ThemeColors.marginExtraSmall,
                            ),
                            Html(
                              data: widget.reportItem.interpretation ?? "",
                              style: {
                                "body": htmlTextStyle.copyWith(
                                  fontSize: FontSize(
                                    ThemeColors.textSizeSmall,
                                  ),
                                  color: ThemeColors.colorTextPrimary,
                                ),
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Score Distribution",
                              style: textStyleRegular.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: ThemeColors.marginExtraSmall,
                            ),
                            Text(
                              "Approximately ${widget.reportItem.lowPopText}% of our clients are in the Suboptimal range, ${widget.reportItem.avgPopText}% are in the Normal range, and the remaining ${widget.reportItem.highPopText}% are in the Ideal range.",
                              style: textStyleSmall,
                            ),
                            SizedBox(
                              height: ThemeColors.marginSmall,
                            ),
                            Text(
                              "Score Ranges",
                              style: textStyleSmall.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: ThemeColors.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 50,
                                  color: !widget.reportItem.isReversed!
                                      ? ThemeColors.colorDanger
                                      : ThemeColors.colorExcellent,
                                ),
                                SizedBox(
                                  width: ThemeColors.marginSmall,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${widget.reportItem.firstLabel}: ${widget.reportItem.minValue!.toInt()} - ${widget.reportItem.lowMax!.toInt()}",
                                        style: textStyleExtraSmall.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        "Nearly ${widget.reportItem.lowPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                        style: textStyleExtraSmall.copyWith(
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: ThemeColors.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 50,
                                  color: ThemeColors.colorLow,
                                ),
                                SizedBox(
                                  width: ThemeColors.marginSmall,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${widget.reportItem.secondLabel}: ${widget.reportItem.lowMax!.toInt() + 1} - ${widget.reportItem.averageMax!.toInt()}",
                                        style: textStyleExtraSmall.copyWith(
                                            fontWeight: FontWeight.w700),
                                      ),
                                      Text(
                                        "Nearly ${widget.reportItem.avgPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                        style: textStyleExtraSmall.copyWith(
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: ThemeColors.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 50,
                                  color: !widget.reportItem.isReversed!
                                      ? ThemeColors.colorExcellent
                                      : ThemeColors.colorDanger,
                                ),
                                SizedBox(
                                  width: ThemeColors.marginSmall,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${widget.reportItem.thirdLabel}: ${widget.reportItem.averageMax!.toInt() + 1} - ${widget.reportItem.maxValue!.toInt()}",
                                        style: textStyleExtraSmall.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        "Nearly ${widget.reportItem.highPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                        style: textStyleExtraSmall.copyWith(
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _referenceCard(),
                      SizedBox(
                        height: ThemeColors.marginExtraLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  _referenceCard() {
    return GestureDetector(
      onTap: () {
        Get.to(() => const ReferencePage());
      },
      child: CustomCard(
        backgroundColor: ThemeColors.colorTagBackground,
        borderColor: ThemeColors.colorSecondary,
        child: Row(
          children: [
            Expanded(
              child: Text(
                "Reference",
                style: textStyleRegular.copyWith(
                  color: ThemeColors.colorAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: ThemeColors.colorAccent,
            )
          ],
        ),
      ),
    );
  }

  Color _getColor(num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return !widget.reportItem.isReversed!
          ? ThemeColors.colorDanger
          : ThemeColors.colorExcellent;
    } else if (lowMax < position && position <= averageMax) {
      return ThemeColors.colorSafe;
    } else {
      return !widget.reportItem.isReversed!
          ? ThemeColors.colorExcellent
          : ThemeColors.colorDanger;
    }
  }

  Color _getTextColor(num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return ThemeColors.white;
    } else if (lowMax < position && position <= averageMax) {
      return ThemeColors.colorTextPrimary;
    } else {
      return ThemeColors.white;
    }
  }
}
