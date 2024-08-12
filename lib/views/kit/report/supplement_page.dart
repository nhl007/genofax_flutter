import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:get/get.dart';

import '../../../controller/others_controller.dart';
import '../../../controller/kit_controller.dart';
import '../../../model/nutrition_page_response.dart';
import '../../../widgets/faq_item_widget.dart';
import '../../../widgets/supplement_item_vertical_widget.dart';

class SupplementPage extends StatefulWidget {
  const SupplementPage({Key? key}) : super(key: key);

  @override
  State<SupplementPage> createState() => _SupplementPageState();
}

class _SupplementPageState extends State<SupplementPage> {
  var kitController = Get.put(KitController());
  var faqController = Get.put(OthersController());

  @override
  void initState() {
    super.initState();
    faqController.fetchFaqList(type: "supplements");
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
                          "Supplements",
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
                        "Probiotics for Proactive Living",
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
                        "We recommend Personalized Probiotics™ that are formulated with the combination of probiotic bacterial strains required for your optimal gut health. In oppose to the over-the-counter generic probiotics, we select right probiotic strains for you and manufacture highly stable probiotic strains targeting your unique microbiome and health. Not only the Personalized Probiotics™, we also include Personalized Prebiotics that help to promote the growth and persistence of probiotic bacteria in your gut.",
                        style: textStyleRegular,
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Card(
              color: ThemeColors.white,
              elevation: 3.0,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: ThemeColors.marginMedium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Personalised Probiotics & Prebiotics",
                      style: textStyleTitle,
                    ),
                    SizedBox(
                      height: ThemeColors.marginRegular,
                    ),
                    SizedBox(
                      height: 110,
                      child: GetX<KitController>(
                        builder: (controller) {
                          if (kitController.supplementList.isEmpty) {
                            kitController.supplementList.add(
                              Supplement(
                                  id: 0, name: "Not Recommended", capsule_count: "", benefits: "", descriptions: ""),
                            );
                          }
                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: kitController.supplementList.length,
                            itemBuilder: (context, index) {
                              return SupplementItemVerticalWidget(
                                supplement: kitController.supplementList[index],
                              );
                            },
                          );
                        },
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
