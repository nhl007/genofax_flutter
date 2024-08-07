import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/others_controller.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/faq_item_widget.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';

class FaqListPage extends StatefulWidget {
  final String title;
  final String faqType;

  const FaqListPage({Key? key, required this.title, required this.faqType})
      : super(key: key);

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "FAQ",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: MyTheme.backArrowSize,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: MyTheme.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              CustomCard(
                child: Text(
                  widget.title,
                  style: textStyleRegular.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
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
                                  color: MyTheme.colorPrimary,
                                ),
                              ),
                            )
                          : _emptyLayout();
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  _emptyLayout() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/icons/ic_no_data.png",
            height: 120,
            width: 120,
          ),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          Text(
            "Nothing to show",
            style: textStyleSmall,
          ),
        ],
      ),
    );
  }
}
