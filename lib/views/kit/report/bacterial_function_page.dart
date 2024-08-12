import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/style.dart';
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Bacterial Function",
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
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
        ),
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _headingCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _abundantBacterialCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _bacterialLegends(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _bacteriaList(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
          ],
        ),
      ),
    );
  }

  Widget _headingCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your Gut Bacterial Community",
            style: textStyleRegular.copyWith(
              fontWeight: FontWeight.bold,
              color: ThemeColors.colorMenuBackground,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "A phylum is a higher-level taxonomic group which contains one or more bacterial genera. Here we list the top five most abundant bacterial phyla. Your status — High, Low or Average — indicates your ranges compared to the Genofax’s database.",
            style: textStyleSmall,
          ),
        ],
      ),
    );
  }

  Widget _abundantBacterialCard() {
    return GetX<KitController>(builder: (controller) {
      return CustomCard(
        child: Column(
          children: [
            Text(
              "YOUR TOP 5 MOST ABUNDANT BACTERIAL PHYLA",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            CustomCard(
              backgroundColor: ThemeColors.colorTagBackground,
              child: Html(
                data: kitController.healthScoreItem.isEmpty ? "" : kitController.healthScoreItem.first.highPhylumStatus,
                style: {
                  "body": htmlTextStyle.copyWith(
                    fontSize: FontSize(
                      ThemeColors.textSizeSmall,
                    ),
                  ),
                },
              ),
            ),
            SizedBox(
              height: ThemeColors.marginMedium,
            ),
            CustomCard(
              backgroundColor: ThemeColors.colorTagBackground,
              child: Html(
                data: kitController.healthScoreItem.isEmpty ? "" : kitController.healthScoreItem.first.lowPhylumStatus,
                style: {
                  "body": htmlTextStyle.copyWith(
                    fontSize: FontSize(
                      ThemeColors.textSizeSmall,
                    ),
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
    return Column(
      children: [
        _legendItem(
          color: ThemeColors.colorPhylum,
          label: "Phylum",
        ),
        SizedBox(
          height: ThemeColors.marginSmall,
        ),
        _legendItem(
          color: ThemeColors.colorPercentile,
          label: "Percentile",
        ),
        SizedBox(
          height: ThemeColors.marginSmall,
        ),
        _legendItem(
          color: ThemeColors.colorPopulationMean,
          label: "Population mean",
        ),
        SizedBox(
          height: ThemeColors.marginSmall,
        ),
        _legendItem(
          color: ThemeColors.colorStatus,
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
          elevation: ThemeColors.cardElevationRegular,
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
        SizedBox(
          width: ThemeColors.marginExtraSmall,
        ),
        Text(
          label,
          style: textStyleSmall,
        ),
      ],
    );
  }

  Widget _bacteriaList() {
    return GetX<KitController>(
      builder: (controller) {
        return kitController.bacteriaFunctionList.isNotEmpty
            ? ListView.builder(
                padding: EdgeInsets.only(
                  bottom: ThemeColors.marginExtraLarge,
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
                    color: ThemeColors.colorPrimary,
                  ),
                ),
              );
      },
    );
  }
}
