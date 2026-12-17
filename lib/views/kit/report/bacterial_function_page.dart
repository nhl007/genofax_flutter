import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/bacterial_function_widget.dart';
import 'package:get/get.dart';

import '../../../controller/kit_controller.dart';
import '../../../widgets/custom_card.dart';

class BacterialFunctionPage extends StatefulWidget {
  const BacterialFunctionPage({super.key});

  @override
  State<BacterialFunctionPage> createState() => _BacterialFunctionPageState();
}

class _BacterialFunctionPageState extends State<BacterialFunctionPage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    kitController.fetchBacterialFunctionList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Bacterial Function",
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
        ),
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _headingCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _abundantBacterialCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _bacterialLegends(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _bacteriaList(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
          ],
        ),
      ),
    );
  }

  Widget _headingCard() {
    final textTheme = Theme.of(context).textTheme;
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your Gut Bacterial Community",
            style: textTheme.titleMedium,
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          Text(
            "A phylum is a higher-level taxonomic group which contains one or more bacterial genera. Here we list the top five most abundant bacterial phyla. Your status — High, Low or Average — indicates your ranges compared to the Genofax’s database.",
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _abundantBacterialCard() {
    final theme = Theme.of(context);
    return GetX<KitController>(builder: (controller) {
      return CustomCard(
        child: Column(
          children: [
            Text(
              "YOUR TOP 5 MOST ABUNDANT BACTERIAL PHYLA",
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(
              height: Dimens.marginSmall,
            ),
            CustomCard(
              backgroundColor: theme.colorScheme.colorBackgroundButton,
              child: Html(
                data: kitController.healthScoreItem.isEmpty ? "" : kitController.healthScoreItem.first.highPhylumStatus,
                style: {
                  "body": CommonTextStyle.htmlBodyMedium.copyWith(
                    color: theme.colorScheme.colorTextBody,
                  ),
                },
              ),
            ),
            const SizedBox(
              height: Dimens.marginMedium,
            ),
            CustomCard(
              backgroundColor: theme.colorScheme.colorBackgroundButton,
              child: Html(
                data: kitController.healthScoreItem.isEmpty ? "" : kitController.healthScoreItem.first.lowPhylumStatus,
                style: {
                  "body": CommonTextStyle.htmlBodyMedium.copyWith(
                    color: theme.colorScheme.colorTextBody,
                  ),
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _bacterialLegends() {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        _legendItem(
          color: colorScheme.colorHighlight,
          label: "Percentile",
        ),
        const SizedBox(
          height: Dimens.marginSmall,
        ),
        _legendItem(
          color: colorScheme.colorSecondary,
          label: "Population mean",
        ),
        const SizedBox(
          height: Dimens.marginSmall,
        ),
        _legendItem(
          color: colorScheme.colorBackgroundDisabled,
          label: "Status",
        ),
      ],
    );
  }

  Widget _legendItem({required Color color, required String label}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Material(
          elevation: Dimens.cardElevationRegular,
          shape: const CircleBorder(),
          child: ClipOval(
            child: Container(
              width: 15.0,
              height: 15.0,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(
          width: Dimens.marginExtraSmall,
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _bacteriaList() {
    return GetX<KitController>(
      builder: (controller) {
        return kitController.bacteriaFunctionList.isNotEmpty
            ? ListView.builder(
                padding: const EdgeInsets.only(
                  bottom: Dimens.marginExtraLarge,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: kitController.bacteriaFunctionList.length,
                itemBuilder: (context, index) {
                  return BacterialFunctionWidget(
                    serialNo: index + 1,
                    bacterialFunction: kitController.bacteriaFunctionList[index],
                  );
                },
              )
            : SizedBox(
                width: context.width,
                height: context.height * 0.7,
                child: Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.colorPrimary,
                  ),
                ),
              );
      },
    );
  }
}
