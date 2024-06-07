import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../../widgets/progressbar/segmented_progressbar_labeled.dart';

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
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Score Details",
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
      body: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: MyTheme.marginRegular,
                  ),
                  color: MyTheme.colorBackground,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                        height: MyTheme.marginRegular,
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
                        height: MyTheme.marginRegular,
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
                        height: MyTheme.marginRegular,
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
                              height: MyTheme.marginExtraSmall,
                            ),
                            Html(
                              data: widget.reportItem.insights ?? "",
                              style: {
                                "body": htmlTextStyle.copyWith(
                                  fontSize: FontSize(
                                    MyTheme.textSizeSmall,
                                  ),
                                  color: MyTheme.colorTextDark,
                                ),
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                              height: MyTheme.marginExtraSmall,
                            ),
                            Html(
                              data: widget.reportItem.interpretation!,
                              style: {
                                "body": htmlTextStyle.copyWith(
                                  fontSize: FontSize(
                                    MyTheme.textSizeSmall,
                                  ),
                                  color: MyTheme.colorTextDark,
                                ),
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                              height: MyTheme.marginExtraSmall,
                            ),
                            Text(
                              "Approximately ${widget.reportItem.lowPopText}% of our clients are in the Suboptimal range, ${widget.reportItem.avgPopText}% are in the Normal range, and the remaining ${widget.reportItem.highPopText}% are in the Ideal range.",
                              style: textStyleSmall,
                            ),
                            SizedBox(
                              height: MyTheme.marginSmall,
                            ),
                            Text(
                              "Score Ranges",
                              style: textStyleSmall.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: MyTheme.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 50,
                                  color: !widget.reportItem.isReversed!
                                      ? MyTheme.colorDanger
                                      : MyTheme.colorExcellent,
                                ),
                                SizedBox(
                                  width: MyTheme.marginSmall,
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
                              height: MyTheme.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 50,
                                  color: MyTheme.colorLow,
                                ),
                                SizedBox(
                                  width: MyTheme.marginSmall,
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
                              height: MyTheme.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 50,
                                  color: !widget.reportItem.isReversed!
                                      ? MyTheme.colorExcellent
                                      : MyTheme.colorDanger,
                                ),
                                SizedBox(
                                  width: MyTheme.marginSmall,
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
                        height: MyTheme.marginRegular,
                      ),
                      _referenceCard(),
                      SizedBox(
                        height: MyTheme.marginExtraLarge,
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
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      color: MyTheme.colorCardBackground,
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorTagBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
          border: Border.all(
            color: MyTheme.colorSecondary,
            width: 0.5,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "Reference",
                style: textStyleRegular.copyWith(
                  color: MyTheme.colorAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: MyTheme.colorAccent,
            )
          ],
        ),
      ),
    );
  }

  Color _getColor(num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return !widget.reportItem.isReversed!
          ? MyTheme.colorDanger
          : MyTheme.colorExcellent;
    } else if (lowMax < position && position <= averageMax) {
      return MyTheme.colorSafe;
    } else {
      return !widget.reportItem.isReversed!
          ? MyTheme.colorExcellent
          : MyTheme.colorDanger;
    }
  }

  Color _getTextColor(num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return MyTheme.white;
    } else if (lowMax < position && position <= averageMax) {
      return MyTheme.colorTextDark;
    } else {
      return MyTheme.white;
    }
  }
}
