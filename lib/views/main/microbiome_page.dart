import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/bacteria_item_widget.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/food_item_widget.dart';
import 'package:genofax_flutter/widgets/supplement_item_widget.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../controller/kit_controller.dart';
import '../../model/nutrition_page_response.dart';
import '../../repository/kit_repository.dart';
import '../../widgets/tree_diagram.dart';
import '../../widgets/tree_node.dart';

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

  final List<ChartData> chartData = [
    ChartData(
      x: 'Bacteroidetes',
      y: 86,
      text: "86%",
      pointColor: Color(0xFF115D59),
    ),
    ChartData(
      x: 'Firmicutes',
      y: 14,
      text: "14%",
      pointColor: Color(0xFF118173),
    ),
    ChartData(
      x: 'Proteobacteria',
      y: 75,
      text: "85%",
      pointColor: Color(0xFF118173),
    ),
    ChartData(
      x: 'Actinobacteria',
      y: 55,
      text: "55%",
      pointColor: Color(0xFF118173),
    ),
    ChartData(
      x: 'Verrucomicrobia',
      y: 5,
      text: "5%",
      pointColor: Color(0xFF118173),
    ),
  ];

  @override
  void initState() {
    super.initState();
    //kitController.fetchNutritionPageInfo();
    fetchNutritionPageInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Microbiome",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    _overviewCard(),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      child: Image.asset(
                        "assets/images/phylum.png",
                        height: 25,
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: SfCircularChart(
                        series: <CircularSeries>[
                          RadialBarSeries<ChartData, String>(
                            dataSource: chartData,
                            gap: "0%",
                            trackColor: const Color(0xFFE3F6F9),
                            xValueMapper: (ChartData data, _) => data.x,
                            yValueMapper: (ChartData data, _) => data.y,
                            trackBorderColor: MyTheme.white,
                            trackBorderWidth: 3,
                            maximumValue: 100,
                            dataLabelSettings: DataLabelSettings(
                              isVisible: true,
                              textStyle: textStyleExtraSmall,
                            ),
                            pointColorMapper: (ChartData data, _) =>
                                data.pointColor,
                            dataLabelMapper: (ChartData data, _) =>
                                "${data.x} : ${data.text}",
                          )
                        ],
                      ),
                    ),
                    Card(
                      color: MyTheme.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          MyTheme.cornerRadiusRegular,
                        ),
                      ),
                      elevation: MyTheme.cardElevationRegular,
                      child: Container(
                        decoration: BoxDecoration(
                          color: MyTheme.colorCardBackground,
                          borderRadius: BorderRadius.circular(
                            MyTheme.cornerRadiusRegular,
                          ),
                        ),
                        width: double.infinity,
                        padding: EdgeInsets.all(
                          MyTheme.marginMedium,
                        ),
                        child: Text(
                          "A phylum is a higher taxonomic rank that represents the high-level composition of the microbiome of your gut. These are the top five most abundant phyla in your gut. Each phylum is represented in percentiles relative to the reference database.",
                          style: textStyleSmall,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    Card(
                      color: MyTheme.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          MyTheme.cornerRadiusRegular,
                        ),
                      ),
                      elevation: MyTheme.cardElevationRegular,
                      child: Container(
                        decoration: BoxDecoration(
                          color: MyTheme.colorCardBackground,
                          borderRadius: BorderRadius.circular(
                            MyTheme.cornerRadiusRegular,
                          ),
                        ),
                        width: double.infinity,
                        padding: EdgeInsets.all(
                          MyTheme.marginMedium,
                        ),
                        child: Text(
                          "A genus is ranked between family and species. Microbial genera have different levels of abundance depending on an individuals’ age, health, and nutritional status. Here we present three key genera per phyla with their relative abundances.",
                          style: textStyleSmall,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    Card(
                      color: MyTheme.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          MyTheme.cornerRadiusRegular,
                        ),
                      ),
                      elevation: MyTheme.cardElevationRegular,
                      child: Container(
                        decoration: BoxDecoration(
                          color: MyTheme.colorCardBackground,
                          borderRadius: BorderRadius.circular(
                            MyTheme.cornerRadiusRegular,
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
                                "Bacterial Abundance",
                                style: textStyleExtraSmall,
                              ),
                            ),
                            _bacterialLevel("Low"),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            _bacterialLevel("Average"),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            _bacterialLevel("High"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    const SizedBox(
                      height: 170,
                      child: TreeDiagram(
                        parentText: "Bacteroidetes",
                        child1Text: "Prevotella",
                        child2Text: "Bacteroides",
                        child3Text: "Flavobacterium",
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    const SizedBox(
                      height: 170,
                      child: TreeDiagram(
                        parentText: "Firmicutes",
                        child1Text: "Ruminococcus",
                        child2Text: "Blautia",
                        child3Text: "Clostridium",
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    const SizedBox(
                      height: 170,
                      child: TreeDiagram(
                        parentText: "Proteobacteria",
                        child1Text: "Pseudomonas",
                        child2Text: "Rhodospirillaceae_Group",
                        child3Text: "Syntrophobacteraceae_Group",
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    ContactUsCard(onTap: () {}),
                    SizedBox(
                      height: MyTheme.marginRegular,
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
        Supplement(
            id: 0,
            name: "Not Recommended",
            capsule_count: "",
            benefits: "",
            descriptions: ""),
      );
    }
    return Scrollbar(
      child: Padding(
        padding: EdgeInsets.only(bottom: MyTheme.marginSmall),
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
          padding: EdgeInsets.only(bottom: MyTheme.marginSmall),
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
          padding: EdgeInsets.only(bottom: MyTheme.marginSmall),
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
            color: MyTheme.colorBackground,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginRegular),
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
                    placeholder: (context, url) =>
                        Image.asset("assets/images/image_placeholder.png"),
                    errorWidget: (context, url, error) =>
                        Image.asset("assets/images/image_placeholder.png"),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginMedium,
                ),
                Text(
                  food.name,
                  style: textStyleExtraLarge.copyWith(
                    color: MyTheme.colorTextDark,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
                Html(
                  data: food.description,
                  style: {
                    "body": htmlTextStyle,
                  },
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _overviewCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Overview of Your Gut Microbiome",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
                color: MyTheme.colorMenuBackground,
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Text(
              "Taxonomic classification is the grouping of organisms based on shared characteristics or evolutionary relatedness. Organisms are ranked by hierarchical grouping of decreasing similarity. The common ranks in the bacterial taxonomy are shown here in descending order.",
              style: textStyleSmall,
            ),
          ],
        ),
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
          width: MyTheme.marginExtraSmall,
        ),
        Text(
          level,
          style: textStyleExtraSmall,
        ),
      ],
    );
  }

  Color getColorByLevel(String level) {
    switch (level) {
      case 'Low':
        return MyTheme.colorLow;
      case 'Average':
        return MyTheme.colorAverage;
      case 'High':
        return MyTheme.colorHigh;
      default:
        return MyTheme.colorAverage;
    }
  }
}

class ChartData {
  ChartData({
    required this.x,
    required this.y,
    required this.text,
    required this.pointColor,
  });

  final String x;
  final double y;
  final String text;
  final Color pointColor;
}
