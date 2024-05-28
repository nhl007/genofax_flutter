import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/kit/food_page.dart';
import 'package:genofax_flutter/views/kit/probitic_bacteria_page.dart';
import 'package:genofax_flutter/views/kit/supplement_page.dart';
import 'package:genofax_flutter/widgets/bacteria_item_widget.dart';
import 'package:genofax_flutter/widgets/food_item_widget.dart';
import 'package:genofax_flutter/widgets/supplement_item_widget.dart';
import 'package:get/get.dart';

import '../../controller/kit_controller.dart';
import '../../model/nutrition_page_response.dart';
import '../../repository/kit_repository.dart';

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
    //kitController.fetchNutritionPageInfo();
    fetchNutritionPageInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    const SizedBox(
                      height: 80,
                    ),
                    Text(
                      "Filling the Gut for Better Health",
                      style: textStyleHeadingSmall,
                    ),
                    SizedBox(
                      height: MyTheme.marginSmall,
                    ),
                    const Divider(
                      thickness: 1.5,
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        "assets/images/image_nutrition_page.png",
                        height: 200,
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginExtraLarge,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset("assets/icons/ic_bacteria.png"),
                        SizedBox(
                          width: MyTheme.marginSmall,
                        ),
                        Expanded(
                          child: Text(
                            "Beneficial bacteria in your gut",
                            style: textStyleTitle,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => const ProbioticBacteriaPage());
                          },
                          child: Text(
                            "See all",
                            style: textStyleRegular.copyWith(
                                color: MyTheme.colorSecondary),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MyTheme.marginSmall,
                    ),
                    Text(
                      "Learn about the beneficial bacteria living in your gut, get indications on their abundances as Low, Average or High.",
                      style: textStyleRegular,
                    ),
                  ],
                ),
              ),
            ]),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginRegular,
                vertical: MyTheme.marginSmall,
              ),
              child: SizedBox(
                height: 120,
                child: buildBacteriaList(context),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MyTheme.marginLarge,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset("assets/icons/ic_supplement_bottle.png"),
                        SizedBox(
                          width: MyTheme.marginSmall,
                        ),
                        Expanded(
                          child: Text(
                            "Personalised probiotics & prebiotics",
                            style: textStyleTitle,
                          ),
                        ),
                        SizedBox(
                          width: MyTheme.marginExtraSmall,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => const SupplementPage());
                          },
                          child: Text(
                            "See all",
                            style: textStyleRegular.copyWith(
                                color: MyTheme.colorSecondary),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MyTheme.marginSmall,
                    ),
                    Text(
                      "Based on the assessment of your gut health, we might recommend specific probiotic strains formulated for you.",
                      style: textStyleRegular,
                    ),
                  ],
                ),
              ),
            ]),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                left: MyTheme.marginRegular,
                right: MyTheme.marginRegular,
                top: MyTheme.marginMedium,
              ),
              child: SizedBox(
                height: 140,
                child: buildSupplementList(context),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: MyTheme.marginLarge,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset("assets/icons/ic_food.png"),
                        SizedBox(
                          width: MyTheme.marginSmall,
                        ),
                        Expanded(
                          child: Text(
                            "Particularized Foods",
                            style: textStyleTitle,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => const FoodPage());
                          },
                          child: Text(
                            "See all",
                            style: textStyleRegular.copyWith(
                                color: MyTheme.colorSecondary),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: MyTheme.marginSmall,
                    ),
                    Text(
                      "Specific foods promote the growth of beneficial bacteria in your gut. We recommend foods to boost your gut health.",
                      style: textStyleRegular,
                    ),
                  ],
                ),
              ),
            ]),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginRegular,
                vertical: MyTheme.marginSmall,
              ),
              child: SizedBox(
                height: 165,
                child: buildFoodList(context),
              ),
            ),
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
}
