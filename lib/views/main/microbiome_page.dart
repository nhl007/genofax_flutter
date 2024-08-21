import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/bacteria_item_widget.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/food_item_widget.dart';
import 'package:genofax_flutter/widgets/supplement_item_widget.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../controller/kit_controller.dart';
import '../../model/chart_data.dart';
import '../../model/nutrition_page_response.dart';
import '../../repository/kit_repository.dart';
import '../../widgets/tree/tree_diagram.dart';
import '../others/contact_us_page.dart';

class MicrobiomePage extends StatefulWidget {
  const MicrobiomePage({Key? key}) : super(key: key);

  @override
  State<MicrobiomePage> createState() => _MicrobiomePageState();
}

class _MicrobiomePageState extends State<MicrobiomePage> {
  var kitController = Get.put(KitController());

  var _foodList = [];
  var _supplementList = [];
  var _bacteriaList = [];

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
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ThemeColors.marginRegular,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: ThemeColors.marginRegular,
                    ),
                    _overviewCard(),
                    SizedBox(
                      height: ThemeColors.marginRegular,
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
                    _phylumListChart(),
                    CustomCard(
                      child: Text(
                        "A phylum is a higher taxonomic rank that represents the high-level composition of the microbiome of your gut. These are the top five most abundant phyla in your gut. Each phylum is represented in percentiles relative to the reference database.",
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(
                      height: ThemeColors.marginRegular,
                    ),
                    CustomCard(
                      child: Text(
                        "A genus is ranked between family and species. Microbial genera have different levels of abundance depending on an individuals’ age, health, and nutritional status. Here we present three key genera per phyla with their relative abundances.",
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(
                      height: ThemeColors.marginRegular,
                    ),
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
                      height: ThemeColors.marginRegular,
                    ),
                    _phylumListWithGenera(),
                    ContactUsCard(
                      onTap: () {
                        Get.to(() => const ContactUsPage());
                      },
                    ),
                    SizedBox(
                      height: ThemeColors.marginRegular,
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

  buildSupplementList(context) {
    if (_supplementList.isEmpty) {
      _supplementList.add(
        Supplement(id: 0, name: "Not Recommended", capsule_count: "", benefits: "", descriptions: ""),
      );
    }
    return Scrollbar(
      child: Padding(
        padding: EdgeInsets.only(bottom: ThemeColors.marginSmall),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _supplementList.length,
          itemExtent: 180,
          itemBuilder: (context, index) {
            return SupplementItemWidget(
              supplement: _supplementList[index],
            );
          },
        ),
      ),
    );
  }

  buildBacteriaList(context) {
    if (_bacteriaList.isNotEmpty) {
      return Scrollbar(
        child: Padding(
          padding: EdgeInsets.only(bottom: ThemeColors.marginSmall),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _bacteriaList.length,
            itemExtent: 180,
            itemBuilder: (context, index) {
              return BacteriaItemWidget(
                probioticBacterium: _bacteriaList[index],
              );
            },
          ),
        ),
      );
    }
  }

  buildFoodList(context) {
    if (_foodList.isNotEmpty) {
      return Scrollbar(
        child: Padding(
          padding: EdgeInsets.only(bottom: ThemeColors.marginSmall),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _foodList.length,
            itemBuilder: (context, index) {
              return FoodItemWidget(
                food: _foodList[index],
                onClicked: (Food food) {
                  showFoodDetailsBottomSheet(food);
                },
              );
            },
          ),
        ),
      );
    }
  }

  void fetchNutritionPageInfo() async {
    var nutritionInfoResponse = await KitRepository().getNutritionPageInfo();
    setState(() {
      _supplementList = nutritionInfoResponse.supplements;
      _bacteriaList = nutritionInfoResponse.probioticBacteria;
      _foodList = nutritionInfoResponse.foods;
    });
  }

  void showFoodDetailsBottomSheet(Food food) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: ThemeColors.colorBackground,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(ThemeColors.marginRegular),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  children: [
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 24,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CachedNetworkImage(
                    imageUrl: food.imageUrl,
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => Image.asset("assets/images/image_placeholder.png"),
                    errorWidget: (context, url, error) => Image.asset("assets/images/image_placeholder.png"),
                  ),
                ),
                SizedBox(
                  height: ThemeColors.marginMedium,
                ),
                Text(
                  food.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(
                  height: ThemeColors.marginSmall,
                ),
                Html(
                  data: food.description,
                  style: {
                    "body": CommonTextStyle.htmlBodyMedium.copyWith(
                      color: Theme.of(context).colorScheme.colorTextBody,
                    ),
                  },
                ),
                SizedBox(
                  height: ThemeColors.marginSmall,
                ),
              ],
            ),
          ),
        );
      },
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
            height: ThemeColors.marginSmall,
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
          width: ThemeColors.marginExtraSmall,
        ),
        Text(
          level,
          style: textStyleExtraSmall,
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
    return GetX<KitController>(
      builder: (controller) {
        if (kitController.phylumList.isEmpty) {
          return Container(
            margin: EdgeInsets.all(
              ThemeColors.marginRegular,
            ),
            child: Center(
              child: CircularProgressIndicator(
                color: ThemeColors.colorPrimary,
              ),
            ),
          );
        } else {
          return ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: kitController.phylumList.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(
                  bottom: ThemeColors.marginRegular,
                ),
                height: 195,
                child: TreeDiagram(
                  parentText: kitController.phylumList[index].name!,
                  child1Text: kitController.phylumList[index].genera![0].name!,
                  child2Text: kitController.phylumList[index].genera![1].name!,
                  child3Text: kitController.phylumList[index].genera![2].name!,
                ),
              );
            },
          );
        }
      },
    );
  }

  Widget _phylumListChart() {
    final colorScheme = Theme.of(context).colorScheme;
    return GetX<KitController>(
      builder: (controller) {
        if (kitController.phylumList.isEmpty) {
          return Container(
            margin: EdgeInsets.all(
              ThemeColors.marginRegular,
            ),
            child: Center(
              child: CircularProgressIndicator(
                color: ThemeColors.colorPrimary,
              ),
            ),
          );
        } else {
          return SizedBox(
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
                  dataLabelMapper: (ChartData data, _) => "${data.x} : ${data.text}",
                )
              ],
            ),
          );
        }
      },
    );
  }
}
