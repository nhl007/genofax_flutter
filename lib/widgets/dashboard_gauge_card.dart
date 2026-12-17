import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/homepage_response.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/gauge_chart_with_image.dart';

class DashboardGaugeCard extends StatelessWidget {
  final CardItem reportItem;

  const DashboardGaugeCard({super.key, required this.reportItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        right: Dimens.marginRegular,
      ),
      width: 250,
      child: CustomCard(
        child: Column(
          children: [
            Text(
              reportItem.name!,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(
              height: Dimens.marginMedium,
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
