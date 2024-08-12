import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../model/nutrition_page_response.dart';
import '../theme/style.dart';

class FoodItemVerticalWidget extends StatefulWidget {
  Food food;

  FoodItemVerticalWidget({Key? key, required this.food}) : super(key: key);

  @override
  State<FoodItemVerticalWidget> createState() => _FoodItemVerticalWidgetState();
}

class _FoodItemVerticalWidgetState extends State<FoodItemVerticalWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        bottom: ThemeColors.marginExtraSmall,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: ThemeColors.marginExtraSmall,
        vertical: ThemeColors.marginSmall,
      ),
      decoration: BoxDecoration(
        color: ThemeColors.colorCardBackground,
        border: Border.all(
          color: ThemeColors.colorAverage,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(
          ThemeColors.cornerRadiusRegular,
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 50,
                height: 50,
                child: CachedNetworkImage(
                  imageUrl: widget.food.imageUrl,
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) =>
                      Image.asset("assets/images/image_placeholder.png"),
                  errorWidget: (context, url, error) =>
                      Image.asset("assets/images/image_placeholder.png"),
                ),
              ),
              SizedBox(
                width: ThemeColors.marginSmall,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.food.name,
                      style: textStyleSmall.copyWith(
                        color: ThemeColors.colorSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Html(
                      shrinkWrap: true,
                      data: widget.food.description,
                      style: {
                        "body": htmlTextStyle.copyWith(
                          fontSize: FontSize(
                            ThemeColors.textSizeSmall,
                          ),
                        ),
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
