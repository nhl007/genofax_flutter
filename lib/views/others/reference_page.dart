import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

class ReferencePage extends StatelessWidget {
  const ReferencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Reference",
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 1.",
                      "Vijay A. et al. Role of the gut microbiome in chronic diseases: a narrative review. Eur J Clin Nutr. 2022 Apr;76(4):489-501.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 2. ",
                      "Dethlefsen L. et al. Incomplete recovery and individualized responses of the human distal gut microbiota to repeated antibiotic perturbation. Proc Natl Acad Sci USA. 2011 Mar 15;108 Suppl 1(Suppl 1):4554-61.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 3. ",
                      "Manor O. et al. Health and disease markers correlate with gut microbiome composition across thousands of people. Nat Commun. 2020 Oct 15;11(1):5206.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 4. ",
                      "Calatayud M. et al. Comparative Effect of 22 Dietary Sources of Fiber on Gut Microbiota of Healthy Humans in vitro. Front Nutr. 2021 Jul 2;8:700571.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 5. ",
                      "Wang X. et al. Dietary Polyphenol, Gut Microbiota, and Health Benefits. Antioxidants (Fruits and Vegetables). 2022 Jun 20;11(6):1212.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 6. ",
                      "Food and Agricultural Organization of the United Nations and World Health Organization. Health and nutritional properties of probiotics in food including powder milk with live lactic acid bacteria. World Health Organization, (2001).",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 7. ",
                      "Hill C. et al. Expert consensus document. The International Scientific Association for Probiotics and Prebiotics consensus statement on the scope and appropriate use of the term probiotic. Nat Rev Gastroenterol Hepatol. 2014 Aug;11(8):506-14.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 8. ",
                      "Siddiqui MT. et al. The Immunomodulatory Functions of Butyrate. J Inflamm Res. 2021 Nov 18;14:6025-6041.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      " 9. ",
                      "Arumugam M. et al. Enterotypes of the human gut microbiome. Nature. 2011 May 12;473(7346):174-80.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      "10. ",
                      "Wu GD. et al. Linking long-term dietary patterns with gut microbial enterotypes. Science. 2011 Oct 7;334(6052):105-8.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      "11. ",
                      "Christensen L, et al. Microbial enterotypes in personalized nutrition and obesity management. Am J Clin Nutr. 2018 Oct 1;108(4):645-651.",
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    _referenceItemWidget(
                      theme.textTheme.bodyMedium,
                      "12. ",
                      "Tomova A. et al. The Effects of Vegetarian and Vegan Diets on Gut Microbiota. Front Nutr. 2019 Apr 17;6:47.",
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: Dimens.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _referenceItemWidget(TextStyle? textStyle, String serial, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          serial,
          style: textStyle,
        ),
        const SizedBox(
          width: Dimens.marginExtraSmall,
        ),
        Expanded(
          child: Text(
            text,
            style: textStyle,
          ),
        )
      ],
    );
  }
}
