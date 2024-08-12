import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/homepage_response.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/gauge_chart_with_image.dart';

class DashboardGaugeCard extends StatelessWidget {
  final CardItem reportItem;

  const DashboardGaugeCard({super.key, required this.reportItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: ThemeColors.marginRegular,
      ),
      width: 250,
      child: CustomCard(
        child: Column(
          children: [
            Text(
              reportItem.name!,
              style: textStyleSmall.copyWith(
                color: ThemeColors.colorSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginMedium,
            ),
            GaugeChartWithImages(
              value: reportItem.position!,
              label: reportItem.group!,
            ),
          ],
        ),
      ),
    );
  }
}
