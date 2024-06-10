import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../model/nutrition_page_response.dart';
import '../my_theme.dart';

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
        bottom: MyTheme.marginExtraSmall,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: MyTheme.marginExtraSmall,
        vertical: MyTheme.marginSmall,
      ),
      decoration: BoxDecoration(
        color: MyTheme.colorCardBackground,
        border: Border.all(
          color: MyTheme.colorAverage,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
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
                width: MyTheme.marginSmall,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.food.name,
                      style: textStyleSmall.copyWith(
                        color: MyTheme.colorSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Html(
                      shrinkWrap: true,
                      data: widget.food.description,
                      style: {
                        "body": htmlTextStyle.copyWith(
                          fontSize: FontSize(
                            MyTheme.textSizeSmall,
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
