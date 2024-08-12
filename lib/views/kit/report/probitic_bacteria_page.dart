import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/widgets/bacteria_item_vertical_widget.dart';
import 'package:get/get.dart';

import '../../../controller/others_controller.dart';
import '../../../theme/style.dart';
import '../../../widgets/faq_item_widget.dart';

class ProbioticBacteriaPage extends StatefulWidget {
  const ProbioticBacteriaPage({Key? key}) : super(key: key);

  @override
  State<ProbioticBacteriaPage> createState() => _ProbioticBacteriaPageState();
}

class _ProbioticBacteriaPageState extends State<ProbioticBacteriaPage> {
  var kitController = Get.put(KitController());
  var faqController = Get.put(OthersController());

  @override
  void initState() {
    super.initState();
    kitController.fetchBacteriaList();
    faqController.fetchFaqList(type: "bacteria");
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
                          "Probiotic Bacteria",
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
                  height: ThemeColors.marginLarge,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: ThemeColors.marginRegular),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Beneficial bacteria in your gut",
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
                        "Your gut is full of good or beneficial bacteria  playing critical roles in food digestion, stimulating immune system, synthesizing essential metabolites etc. It’s important to have a balanced gut microbiome with plenty of beneficial bacteria. Here is the list of beneficial bacteria in your gut and their abundances indicated as Low, Average and High based on the expected abundances in healthy individuals.",
                        style: textStyleRegular,
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            "assets/icons/ic_list.png",
                            height: 18,
                            width: 18,
                          ),
                          SizedBox(
                            width: ThemeColors.marginSmall,
                          ),
                          Expanded(
                            child: Text(
                              "List of probiotic and beneficial bacteria",
                              style: textStyleTitle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ThemeColors.marginMedium,
                      ),
                      Text(
                        "High levels of beneficial and probiotic bacteria maintain vitamin and butyrate synthesis, support immune health, and help protect against inflammation.",
                        style: textStyleRegular,
                      ),
                      SizedBox(
                        height: ThemeColors.marginMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: GetX<KitController>(
              builder: (controller) {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const ScrollPhysics(),
                  itemCount: kitController.bacteriaList.length,
                  itemBuilder: (context, index) {
                    return BacteriaItemVerticalWidget(
                      bacterium: kitController.bacteriaList[index],
                    );
                  },
                );
              },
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
                    horizontal: ThemeColors.marginExtraSmall,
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
          )
        ],
      ),
    );
  }
}
