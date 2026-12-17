import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

import '../model/nutrition_page_response.dart';
import '../theme/dimens.dart';

class FoodItemVerticalWidget extends StatefulWidget {
  Food food;

  FoodItemVerticalWidget({Key? key, required this.food}) : super(key: key);

  @override
  State<FoodItemVerticalWidget> createState() => _FoodItemVerticalWidgetState();
}

class _FoodItemVerticalWidgetState extends State<FoodItemVerticalWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(
        bottom: Dimens.marginExtraSmall,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.marginExtraSmall,
        vertical: Dimens.marginSmall,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.colorBackgroundSecondary,
        border: Border.all(
          color: theme.colorScheme.colorTextFocus,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(
          Dimens.cornerRadiusRegular,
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
                  placeholder: (context, url) => Image.asset("assets/images/image_placeholder.png"),
                  errorWidget: (context, url, error) => Image.asset("assets/images/image_placeholder.png"),
                ),
              ),
              const SizedBox(
                width: Dimens.marginSmall,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.food.name,
                      style: theme.textTheme.titleSmall,
                    ),
                    Html(
                      shrinkWrap: true,
                      data: widget.food.description,
                      style: {
                        "body": CommonTextStyle.htmlBodyMedium.copyWith(
                          color: theme.colorScheme.colorTextBody,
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
