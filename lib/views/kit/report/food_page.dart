import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/food_item_vertical_widget.dart';
import 'package:get/get.dart';

import '../../../controller/others_controller.dart';
import '../../../controller/kit_controller.dart';
import '../../../widgets/faq_item_widget.dart';

class FoodPage extends StatefulWidget {
  const FoodPage({Key? key}) : super(key: key);

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  var kitController = Get.put(KitController());
  var faqController = Get.put(OthersController());
  var isCollapsed = true;

  @override
  void initState() {
    super.initState();
    faqController.fetchFaqList(type: "foods");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.colorBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                const SizedBox(
                  height: 70,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: ThemeColors.marginMedium),
                    child: Row(
                      children: [
                        const Icon(Icons.keyboard_arrow_left),
                        Text(
                          "Foods",
                          style: TextStyle(
                            fontSize: ThemeColors.textSizeExtraLarge,
                            color: ThemeColors.colorTextPrimary,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: ThemeColors.marginRegular),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Foods for Thriving Microbiome",
                        style: textStyleHeadingSmall,
                      ),
                      SizedBox(
                        height: ThemeColors.marginSmall,
                      ),
                      const Divider(
                        thickness: 1.5,
                      ),
                      SizedBox(
                        height: ThemeColors.marginSmall,
                      ),
                      Text(
                        "Foods have strong influence on reshaping the gut microbiome since specific foods increase the growth of probiotic bacteria or decrease the pathogenic bacteria. The presence or absence of certain bacteria indicates which foods are utilized by your gut bacteria and hence, allow us to infer the food recommendations for your to improve your Gut Status™ scores.",
                        style: textStyleRegular,
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      Text(
                        "Certain foods can help to reduce symptoms of gastrointestinal and metabolic disorders through promoting the growth of beneficial bacteria. Here are some of good foods for you to choose from.",
                        style: textStyleRegular.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Card(
              color: ThemeColors.white,
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: ThemeColors.marginSmall,
                  horizontal: ThemeColors.marginRegular,
                ),
                child: Column(
                  children: [
                    GetX<KitController>(
                      builder: (controller) {
                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          itemCount: isCollapsed
                              ? kitController.foodList.length > 5
                                  ? 5
                                  : kitController.foodList.length
                              : kitController.foodList.length,
                          itemBuilder: (context, index) {
                            return FoodItemVerticalWidget(
                              food: kitController.foodList[index],
                            );
                          },
                        );
                      },
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isCollapsed = !isCollapsed;
                        });
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.all(ThemeColors.marginSmall),
                        child: Text(
                          isCollapsed ? "See more" : "See less",
                          style: textStyleRegular.copyWith(
                            color: ThemeColors.colorSecondary,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                SizedBox(
                  height: ThemeColors.marginExtraLarge,
                ),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: ThemeColors.marginSmall,
                  ),
                  child: GetX<OthersController>(
                    builder: (controller) {
                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: faqController.faqList.length,
                        itemBuilder: (context, index) {
                          return FaqItemWidget(
                            faqItem: faqController.faqList[index],
                            isExpanded: index == 0,
                          );
                        },
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: ThemeColors.marginExtraLarge,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
