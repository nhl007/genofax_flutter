import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/others_controller.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/faq_item_widget.dart';
import 'package:get/get.dart';

import '../../theme/style.dart';
import '../../theme/text_theme.dart';

class FaqListPage extends StatefulWidget {
  final String title;
  final String faqType;

  const FaqListPage({Key? key, required this.title, required this.faqType}) : super(key: key);

  @override
  State<FaqListPage> createState() => _FaqListPageState();
}

class _FaqListPageState extends State<FaqListPage> {
  var faqController = Get.put(OthersController());

  @override
  void initState() {
    super.initState();
    faqController.fetchFaqList(
      type: widget.faqType,
      locale: Variables.userLocale,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "FAQ",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorTertiary,
          ),
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: ThemeColors.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              CustomCard(
                child: Text(
                  widget.title,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              GetX<OthersController>(
                builder: (controller) {
                  return controller.faqList.isNotEmpty
                      ? ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          itemCount: controller.faqList.length,
                          itemBuilder: (context, index) {
                            return FaqItemWidget(
                              faqItem: controller.faqList[index],
                              isExpanded: index == 0,
                            );
                          },
                        )
                      : controller.isFaqLoading.value
                          ? SizedBox(
                              width: context.width,
                              height: context.height * 0.7,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: theme.colorScheme.colorPrimary,
                                ),
                              ),
                            )
                          : _getEmptyLayout();
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _getEmptyLayout() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.6,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/icons/ic_no_data.png",
            height: 100,
            width: 100,
            color: Theme.of(context).colorScheme.colorBackgroundDisabled,
          ),
          SizedBox(
            height: ThemeColors.marginSmall,
          ),
          Text(
            "Nothing to show",
            style: CommonTextStyle.bodyMedium.copyWith(
              color: Theme.of(context).colorScheme.colorTextDisabled,
            ),
          ),
        ],
      ),
    );
  }
}
