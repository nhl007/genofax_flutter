import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/others/faq_list_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

class FaqCategoryPage extends StatelessWidget {
  const FaqCategoryPage({super.key});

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
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Frequently Asked Questions",
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: Dimens.marginExtraSmall,
                    ),
                    Text(
                      "We’re dedicated to providing exceptional service and support. If you have questions, feedback, or need assistance, we’re here to help.",
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              _faqCardItem(
                theme,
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
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              _faqCardItem(
                theme,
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
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              _faqCardItem(
                theme,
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
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              _faqCardItem(
                theme,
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

  Widget _faqCardItem(ThemeData theme, String title, String image, VoidCallback onClick) {
    return GestureDetector(
      onTap: onClick,
      child: CustomCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.titleSmall,
              ),
            ),
            Container(
              height: 30,
              width: 30,
              padding: const EdgeInsets.all(
                Dimens.marginExtraSmall,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.colorTextInverse,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
                image,
                height: 15,
                width: 15,
                color: theme.colorScheme.colorPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
