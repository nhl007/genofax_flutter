import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/views/others/faq_list_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

class FaqCategoryPage extends StatelessWidget {
  const FaqCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "FAQ",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
        ),
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: ThemeColors.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Frequently Asked Questions",
                      style: textStyleRegular.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      height: ThemeColors.marginExtraSmall,
                    ),
                    Text(
                      "We’re dedicated to providing exceptional service and support. If you have questions, feedback, or need assistance, we’re here to help.",
                      style: textStyleSmall,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              _faqCardItem(
                "Order & Registration",
                "assets/icons/ic_order_registration.png",
                () {
                  Get.to(
                    () => const FaqListPage(
                      title: "Order & Registration",
                      faqType: "order-registration",
                    ),
                  );
                },
              ),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              _faqCardItem(
                "Sampling & Questionnaire",
                "assets/icons/ic_sampling.png",
                () {
                  Get.to(
                    () => const FaqListPage(
                      title: "Sampling & Questionnaire",
                      faqType: "sampling-questionnaire",
                    ),
                  );
                },
              ),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              _faqCardItem(
                "Report & Results",
                "assets/icons/ic_report_and_result.png",
                () {
                  Get.to(
                    () => const FaqListPage(
                      title: "Report & Results",
                      faqType: "report-results",
                    ),
                  );
                },
              ),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              _faqCardItem(
                "General Info",
                "assets/icons/ic_general_info.png",
                () {
                  Get.to(
                    () => const FaqListPage(
                      title: "General Info",
                      faqType: "general-info",
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _faqCardItem(String title, String image, VoidCallback onClick) {
    return GestureDetector(
      onTap: onClick,
      child: CustomCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                style: textStyleSmall.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Image.asset(
              image,
              height: 30,
              width: 30,
            ),
          ],
        ),
      ),
    );
  }
}
