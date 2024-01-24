import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/faq_controller.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/widgets/faq_item_widget.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';

class FaqListPage extends StatefulWidget {
  const FaqListPage({Key? key}) : super(key: key);

  @override
  State<FaqListPage> createState() => _FaqListPageState();
}

class _FaqListPageState extends State<FaqListPage> {
  var faqController = Get.put(FaqController());

  @override
  void initState() {
    super.initState();
    faqController.fetchFaqList(type: "", locale: Variables.isUserFromUSA ? "us" : "au");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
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
                    padding: EdgeInsets.symmetric(horizontal: MyTheme.marginMedium),
                    child: Row(
                      children: [
                        const Icon(Icons.keyboard_arrow_left),
                        Text(
                          "Back",
                          style: TextStyle(
                            fontSize: MyTheme.textSizeExtraLarge,
                            color: MyTheme.colorTextDark,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginLarge,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Frequently Asked Questions",
                        style: textStyleHeadingSmall,
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                      const Divider(
                        thickness: 1.5,
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: MyTheme.marginSmall,
              ),
              child: GetX<FaqController>(
                builder: (controller) {
                  return faqController.faqList.isNotEmpty
                      ? ListView.builder(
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
                        )
                      : SizedBox(
                          width: context.width,
                          height: context.height * 0.7,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: MyTheme.colorPrimary,
                            ),
                          ),
                        );
                },
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                SizedBox(
                  height: MyTheme.marginExtraLarge,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
