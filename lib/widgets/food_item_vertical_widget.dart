import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../model/nutrition_page_response.dart';
import '../my_theme.dart';

class FoodItemVerticalWidget extends StatefulWidget {
  Food food;
  bool _isExpanded = false;

  FoodItemVerticalWidget({Key? key, required this.food}) : super(key: key);

  @override
  State<FoodItemVerticalWidget> createState() => _FoodItemVerticalWidgetState();
}

class _FoodItemVerticalWidgetState extends State<FoodItemVerticalWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          widget._isExpanded = !widget._isExpanded;
        });
      },
      child: Padding(
        padding: EdgeInsets.all(MyTheme.marginExtraSmall),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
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
                        style: textStyleLarge,
                      ),
                      Html(
                        shrinkWrap: true,
                        data: widget.food.description,
                        style: {
                          "body": htmlTextStyle.copyWith(
                            textOverflow: TextOverflow.ellipsis,
                            maxLines: widget._isExpanded ? 50 : 2,
                          ),
                        },
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            Container(
              width: double.infinity,
              height: 1,
              color: MyTheme.colorSecondary,
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
          ],
        ),
      ),
    );
  }
}
