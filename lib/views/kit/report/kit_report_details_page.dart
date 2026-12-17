import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/others/reference_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

import '../../../widgets/progressbar/segmented_progressbar_labeled.dart';

class ReportDetailsPage extends StatefulWidget {
  final ReportItem reportItem;

  const ReportDetailsPage({Key? key, required this.reportItem}) : super(key: key);

  @override
  State<ReportDetailsPage> createState() => _ReportDetailsPageState();
}

class _ReportDetailsPageState extends State<ReportDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Score Details",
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
      body: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: Dimens.marginRegular,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        child: Text(
                          widget.reportItem.name!,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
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
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        backgroundColor: _getColor(
                          theme.colorScheme,
                          widget.reportItem.position!,
                          widget.reportItem.lowMax!,
                          widget.reportItem.averageMax!,
                        ),
                        child: Text(
                          widget.reportItem.footer ?? "",
                          style: CommonTextStyle.bodyMedium.copyWith(
                            color: _getTextColor(
                              widget.reportItem.position!,
                              widget.reportItem.lowMax!,
                              widget.reportItem.averageMax!,
                            ),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Insight and Recommendation",
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(
                              height: Dimens.marginExtraSmall,
                            ),
                            Html(
                              data: widget.reportItem.insights ?? "",
                              style: {
                                "body": CommonTextStyle.htmlBodyMedium.copyWith(
                                  color: theme.colorScheme.colorTextBody,
                                ),
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Interpretation",
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(
                              height: Dimens.marginExtraSmall,
                            ),
                            Html(
                              data: widget.reportItem.interpretation ?? "",
                              style: {
                                "body": CommonTextStyle.htmlBodyMedium.copyWith(
                                  color: theme.colorScheme.colorTextBody,
                                ),
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Score Distribution",
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(
                              height: Dimens.marginExtraSmall,
                            ),
                            Text(
                              "Approximately ${widget.reportItem.lowPopText}% of our clients are in the Suboptimal range, ${widget.reportItem.avgPopText}% are in the Normal range, and the remaining ${widget.reportItem.highPopText}% are in the Ideal range.",
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(
                              height: Dimens.marginSmall,
                            ),
                            Text(
                              "Score Ranges",
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(
                              height: Dimens.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 70,
                                  color: !widget.reportItem.isReversed!
                                      ? theme.colorScheme.colorWarning
                                      : theme.colorScheme.colorFocus,
                                ),
                                const SizedBox(
                                  width: Dimens.marginSmall,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${widget.reportItem.firstLabel}: ${widget.reportItem.minValue!.toInt()} - ${widget.reportItem.lowMax!.toInt()}",
                                        style: CommonTextStyle.bodySmall.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.colorTextBody,
                                        ),
                                      ),
                                      Text(
                                        "Nearly ${widget.reportItem.lowPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: Dimens.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 70,
                                  color: theme.colorScheme.colorFocus,
                                ),
                                const SizedBox(
                                  width: Dimens.marginSmall,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${widget.reportItem.secondLabel}: ${widget.reportItem.lowMax!.toInt() + 1} - ${widget.reportItem.averageMax!.toInt()}",
                                        style: CommonTextStyle.bodySmall.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.colorTextBody,
                                        ),
                                      ),
                                      Text(
                                        "Nearly ${widget.reportItem.avgPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: Dimens.marginSmall,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 5,
                                  height: 70,
                                  color: !widget.reportItem.isReversed!
                                      ? theme.colorScheme.colorFocus
                                      : theme.colorScheme.colorWarning,
                                ),
                                const SizedBox(
                                  width: Dimens.marginSmall,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${widget.reportItem.thirdLabel}: ${widget.reportItem.averageMax!.toInt() + 1} - ${widget.reportItem.maxValue!.toInt()}",
                                        style: CommonTextStyle.bodySmall.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.colorTextBody,
                                        ),
                                      ),
                                      Text(
                                        "Nearly ${widget.reportItem.highPopText!}% of our individuals belong to this range including both Healthy and Un-Healthy individuals",
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.marginRegular,
                      ),
                      _referenceCard(),
                      const SizedBox(
                        height: Dimens.marginExtraLarge,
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
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        Get.to(() => const ReferencePage());
      },
      child: CustomCard(
        backgroundColor: colorScheme.colorBackgroundButton,
        borderColor: colorScheme.colorTertiary,
        child: Row(
          children: [
            Expanded(
              child: Text(
                "Reference",
                style: CommonTextStyle.titleMedium.copyWith(
                  color: colorScheme.colorHighlight,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: colorScheme.colorHighlight,
            )
          ],
        ),
      ),
    );
  }

  Color _getColor(ColorScheme colorScheme, num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return !widget.reportItem.isReversed! ? colorScheme.colorWarning : colorScheme.colorFocus;
    } else if (lowMax < position && position <= averageMax) {
      return colorScheme.colorBackgroundFocus;
    } else {
      return !widget.reportItem.isReversed! ? colorScheme.colorFocus : colorScheme.colorWarning;
    }
  }

  Color _getTextColor(num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return Colors.white;
    } else if (lowMax < position && position <= averageMax) {
      return Colors.black;
    } else {
      return Colors.white;
    }
  }
}
