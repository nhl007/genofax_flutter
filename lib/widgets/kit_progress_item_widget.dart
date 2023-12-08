import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';

class KitProgressItemWidget extends StatelessWidget {
  final String? name;
  final KitInfo kitInfo;

  const KitProgressItemWidget({super.key, required this.name, required this.kitInfo});

  @override
  Widget build(BuildContext context) {
    var popupText = "Sample at Home";
    var progress = 30;
    var paddingExtra = 0;

    if (kitInfo.partnerReceivedAt != null) {
      progress += 10;
      popupText = "Sequencing";
    }
    if (kitInfo.labProcessedAt != null) {
      progress += 10;
      popupText = "Report Preparing";
    }
    if (kitInfo.resultAnalysedAt != null) {
      progress += 10;
      popupText = "Report Analysing";
    }
    if (kitInfo.resultPublishedAt != null) {
      progress += 10;
      popupText = "Report Ready";
      paddingExtra = 15;
    }

    if (popupText == "Report Preparing") {
      paddingExtra = 5;
    }

    return Padding(
      padding: EdgeInsets.only(
        bottom: MyTheme.marginSmall,
      ),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusLarge,
          ),
        ),
        elevation: 3,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(
            MyTheme.marginMedium,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name == null ? "We’re almost there!" : "Hello $name, We’re almost there!",
                style: textStyleTitle.copyWith(
                  fontWeight: FontWeight.bold,
                  color: MyTheme.colorSecondary,
                ),
              ),
              SizedBox(
                height: MyTheme.marginExtraSmall,
              ),
              Text(
                "Embark on your journey to personalized gut health insights. We're currently processing your data to craft your unique health report.",
                style: textStyleSmall,
              ),
              SizedBox(
                height: MyTheme.marginExtraSmall,
              ),
              Row(
                children: [
                  Text(
                    "Report Progress: ",
                    style: textStyleRegular.copyWith(
                      color: MyTheme.colorSecondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    kitInfo.progress,
                    style: textStyleRegular.copyWith(
                      color: MyTheme.colorSecondary,
                    ),
                  )
                ],
              ),
              SizedBox(
                height: MyTheme.marginExtraSmall,
              ),
              Text(
                "Your sample has reached our lab. Sequencing is now in progress. Our experts are meticulously analyzing your sample for accurate insights.",
                style: textStyleSmall.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(
                height: MyTheme.marginMedium,
              ),
              Row(
                children: [
                  SizedBox(
                    width: MyTheme.marginSmall,
                  ),
                  Text(
                    "Week 1",
                    style: textStyleSmall.copyWith(
                      fontSize: MyTheme.textSizeExtraSmall,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "Week 4",
                    style: textStyleSmall.copyWith(
                      fontSize: MyTheme.textSizeExtraSmall,
                    ),
                  ),
                  SizedBox(
                    width: MyTheme.marginSmall,
                  ),
                ],
              ),
              SizedBox(
                width: double.infinity,
                height: 70,
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 18,
                        left: 15,
                        right: 15,
                      ),
                      child: LinearProgressIndicator(
                        minHeight: 5,
                        value: progress / 70,
                        backgroundColor: MyTheme.colorViewBackground,
                        valueColor: AlwaysStoppedAnimation<Color>(MyTheme.colorSecondary),
                      ),
                    ),
                    Positioned(
                      left: ((MediaQuery.of(context).size.width - 100) * (progress / 70)),
                      top: 0,
                      child: Image.asset(
                        "assets/icons/ic_dna_progress.png",
                        width: 34,
                        color: MyTheme.colorSecondary,
                      ),
                    ),
                    Positioned(
                      left: ((MediaQuery.of(context).size.width - 140 - paddingExtra) * (progress / 70)),
                      top: 45,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: MyTheme.marginExtraSmall,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(progress == 70
                                ? "assets/images/background_popup_text_end.png"
                                : "assets/images/background_popup_text.png"),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Text(
                          popupText,
                          style: textStyleSmall.copyWith(
                            fontSize: MyTheme.textSizeExtraSmall,
                          ),
                        ),
                      ),
                    ),
                    CustomCircle(
                      position: CirclePosition.start,
                      color: MyTheme.colorSecondary,
                    ),
                    CustomCircle(
                      position: CirclePosition.end,
                      color: progress == 70 ? MyTheme.colorSecondary : MyTheme.colorViewBackground,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum CirclePosition { start, end }

class CustomCircle extends StatelessWidget {
  final CirclePosition position;
  final Color color;

  const CustomCircle({super.key, required this.position, required this.color});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 13.5,
      left: position == CirclePosition.start ? 10 : null,
      right: position == CirclePosition.end ? 10 : null,
      child: Container(
        width: 14.0, // Adjust the circle size as needed
        height: 14.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color, // Adjust the circle color as needed
        ),
      ),
    );
  }
}
