import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/my_theme.dart';

class ReportItemWidget extends StatelessWidget {
  ReportItem reportItem;
  VoidCallback onClicked;
  int paddingExtra;

  ReportItemWidget({
    Key? key,
    required this.reportItem,
    required this.onClicked,
    required this.paddingExtra,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    reportItem.name!,
                    style: textStyleTitle,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                )
              ],
            ),
            const SizedBox(
              height: 2,
            ),
            Text(
              reportItem.group!,
              style: TextStyle(
                fontSize: MyTheme.textSizeRegular,
                color: _getColor(
                  reportItem.position!,
                  reportItem.lowMax!,
                  reportItem.averageMax!,
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              width: double.infinity,
              height: 40,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 25),
                    child: Container(
                      width: double.infinity,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        gradient: LinearGradient(
                          colors: !reportItem.isReversed! ? <Color>[
                            MyTheme.colorDanger,
                            MyTheme.colorDanger,
                            MyTheme.colorSafe,
                            MyTheme.colorSafe,
                            MyTheme.colorExcellent,
                            MyTheme.colorExcellent,
                          ] : <Color>[
                            MyTheme.colorExcellent,
                            MyTheme.colorExcellent,
                            MyTheme.colorSafe,
                            MyTheme.colorSafe,
                            MyTheme.colorDanger,
                            MyTheme.colorDanger,
                          ],
                          begin: const FractionalOffset(0.0, 0.0),
                          end: const FractionalOffset(1.0, 0.0),
                          stops: [
                            0.0,
                            reportItem.lowMax! / 100 - 0.07,
                            reportItem.lowMax! / 100 + 0.07,
                            reportItem.averageMax! / 100 - 0.07,
                            reportItem.averageMax! / 100 + 0.07,
                            1.0
                          ],
                          tileMode: TileMode.clamp,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                      left: (MediaQuery.of(context).size.width -
                              (reportItem.position == 100
                                  ? 58 + paddingExtra
                                  : 50 + paddingExtra)) *
                          reportItem.position! /
                          100,
                      top: 0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            reportItem.position!.toString(),
                            style: textStyleRegular.copyWith(
                              color: _getColor(
                                reportItem.position!,
                                reportItem.lowMax!,
                                reportItem.averageMax!,
                              ),
                              height: 1.1,
                            ),
                          ),
                          Container(
                            height: 21,
                            width: 21,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _getColor(
                                  reportItem.position!,
                                  reportItem.lowMax!,
                                  reportItem.averageMax!,
                                ),
                                width: 2,
                              ),
                            ),
                          ),
                        ],
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getColor(num position, num lowMax, num highMax) {
    if (position <= lowMax) {
      return !reportItem.isReversed! ? MyTheme.colorDanger : MyTheme.colorExcellent;
    } else if (lowMax < position && position <= highMax) {
      return MyTheme.colorSafe;
    } else {
      return !reportItem.isReversed! ? MyTheme.colorExcellent : MyTheme.colorDanger;
    }
  }
}
