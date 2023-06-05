import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/my_theme.dart';

class FoodItemWidget extends StatelessWidget {
  Food food;
  Function onClicked;

  FoodItemWidget({Key? key, required this.food, required this.onClicked})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(MyTheme.marginExtraSmall),
      child: InkWell(
        onTap: (){
          onClicked(food);
        },
        child: Ink(
          decoration: BoxDecoration(
            border: Border.all(
              color: MyTheme.colorViewBackground,
              width: 1.5,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(4)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CachedNetworkImage(
                    imageUrl: food.imageUrl,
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
                  height: MyTheme.marginSmall,
                ),
                Text(
                  food.name,
                  style: textStyleNormal.copyWith(
                    color: MyTheme.colorTextDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
