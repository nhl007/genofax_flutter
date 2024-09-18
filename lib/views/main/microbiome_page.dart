import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../controller/kit_controller.dart';
import '../../model/chart_data.dart';
import '../../widgets/tree/tree_diagram.dart';
import '../others/contact_us_page.dart';

class MicrobiomePage extends StatefulWidget {
  const MicrobiomePage({Key? key}) : super(key: key);

  @override
  State<MicrobiomePage> createState() => _MicrobiomePageState();
}

class _MicrobiomePageState extends State<MicrobiomePage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    kitController.fetchPhylumList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Microbiome",
          style: theme.textTheme.displayMedium,
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimens.marginRegular,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: Dimens.marginRegular,
                    ),
                    _overviewCard(),
                    SizedBox(
                      height: Dimens.marginRegular,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        child: Image.asset(
                          "assets/images/phylum.png",
                          height: 25,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Dimens.marginRegular,
                    ),
                    _phylumListChart(),
                    CustomCard(
                      child: Text(
                        "A phylum is a higher taxonomic rank that represents the high-level composition of the microbiome of your gut. These are the top five most abundant phyla in your gut. Each phylum is represented in percentiles relative to the reference database.",
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(
                      height: Dimens.marginRegular,
                    ),
                    CustomCard(
                      child: Text(
                        "A genus is ranked between family and species. Microbial genera have different levels of abundance depending on an individuals’ age, health, and nutritional status. Here we present three key genera per phyla with their relative abundances.",
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(
                      height: Dimens.marginRegular,
                    ),
                    _phylumListWithGenera(),
                    ContactUsCard(
                      onTap: () {
                        Get.to(() => const ContactUsPage());
                      },
                    ),
                    SizedBox(
                      height: Dimens.marginRegular,
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  _overviewCard() {
    final textTheme = Theme.of(context).textTheme;
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Overview of Your Gut Microbiome",
            style: textTheme.titleMedium,
          ),
          SizedBox(
            height: Dimens.marginSmall,
          ),
          Text(
            "Taxonomic classification is the grouping of organisms based on shared characteristics or evolutionary relatedness. Organisms are ranked by hierarchical grouping of decreasing similarity. The common ranks in the bacterial taxonomy are shown here in descending order.",
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  _bacterialLevel(String level) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 15.0,
          height: 15.0,
          decoration: BoxDecoration(
            color: getColorByLevel(level),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(
          width: Dimens.marginExtraSmall,
        ),
        Text(
          level,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Color getColorByLevel(String level) {
    final colorScheme = Theme.of(context).colorScheme;
    switch (level) {
      case 'Low':
        return colorScheme.colorHighlight;
      case 'Average':
        return colorScheme.colorTextFocus;
      case 'High':
        return colorScheme.colorTertiary;
      default:
        return colorScheme.colorTextFocus;
    }
  }

  Widget _phylumListWithGenera() {
    final theme = Theme.of(context);
    return GetX<KitController>(builder: (controller) {
      /*if (kitController.phylumList.isEmpty) {
          return Container(
            margin: EdgeInsets.all(
              Dimens.marginRegular,
            ),
            child: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.colorPrimary,
              ),
            ),
          );
        } else {*/
      return Visibility(
        visible: controller.phylumList.isNotEmpty,
        child: Column(
          children: [
            CustomCard(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Bacterial Abundance",
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  /*_bacterialLevel("Low"),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            _bacterialLevel("Average"),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            _bacterialLevel("High"),*/
                ],
              ),
            ),
            SizedBox(
              height: Dimens.marginRegular,
            ),
            ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: kitController.phylumList.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(
                    bottom: Dimens.marginRegular,
                  ),
                  height: 195,
                  child: TreeDiagram(
                    parentText: kitController.phylumList[index].name!,
                    child1Text:
                        kitController.phylumList[index].genera![0].name!,
                    child2Text:
                        kitController.phylumList[index].genera![1].name!,
                    child3Text:
                        kitController.phylumList[index].genera![2].name!,
                  ),
                );
              },
            ),
          ],
        ),
      );
    }
        // },
        );
  }

  Widget _phylumListChart() {
    final colorScheme = Theme.of(context).colorScheme;
    return GetX<KitController>(builder: (controller) {
      /*if (kitController.phylumList.isEmpty) {
          return Container(
            margin: EdgeInsets.all(
              Dimens.marginRegular,
            ),
            child: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.colorPrimary,
              ),
            ),
          );
        } else {*/
      return Visibility(
        visible: controller.chartList.isNotEmpty,
        child: SizedBox(
          width: double.infinity,
          child: SfCircularChart(
            series: <CircularSeries>[
              RadialBarSeries<ChartData, String>(
                dataSource: kitController.chartList,
                gap: "0%",
                trackColor: colorScheme.colorBackgroundTertiary,
                xValueMapper: (ChartData data, _) => data.x,
                yValueMapper: (ChartData data, _) => data.y,
                trackBorderColor: colorScheme.colorBackgroundSecondary,
                trackBorderWidth: 3,
                maximumValue: 100,
                dataLabelSettings: DataLabelSettings(
                  isVisible: true,
                  textStyle: Theme.of(context).textTheme.bodySmall!,
                ),
                pointColorMapper: (ChartData data, _) => data.pointColor,
                dataLabelMapper: (ChartData data, _) =>
                    "${data.x} : ${data.text}",
              )
            ],
          ),
        ),
      );
    }
        // },
        );
  }
}
