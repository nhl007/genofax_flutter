import 'package:flutter/material.dart';

import '../model/product_item.dart';
import '../my_theme.dart';

class ProductItemWidget extends StatelessWidget {
  final Product product;
  final VoidCallback? onClicked;

  const ProductItemWidget(
      {Key? key, required this.product, required this.onClicked})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MyTheme.marginExtraSmall,
        ),
        child: Card(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginRegular,
              vertical: MyTheme.marginMedium,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: MyTheme.colorViewBackground,
                      ),
                      image: DecorationImage(
                        image: NetworkImage(
                          product.node.images.edges[0].node.originalSrc,
                        ),
                        fit: BoxFit.fill,
                      ),
                      borderRadius: BorderRadius.circular(4)),
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                SizedBox(
                  child: Text(
                    maxLines: 2,
                    product.node.title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: MyTheme.textSizeExtraLarge,
                      color: MyTheme.colorTextDark,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginExtraSmall,
                ),
                Text(
                  product.node.tags[0] ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: MyTheme.colorSecondary,
                    fontSize: MyTheme.textSizeRegular,
                    height: 1.5,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
                Text(
                  product.node.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: MyTheme.colorTextLight,
                    fontSize: MyTheme.textSizeRegular,
                    height: 1.5,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginExtraSmall,
                ),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "See more",
                    style: textStyleNormal.copyWith(
                      color: MyTheme.colorAccent,
                    ),
                    textAlign: TextAlign.end,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginMedium,
                ),
                MaterialButton(
                  minWidth: double.infinity,
                  height: 45,
                  onPressed: null,
                  textColor: MyTheme.colorSecondary,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: MyTheme.colorSecondary,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    product.node.sellingPlanGroups.edges.isEmpty
                        ? "Order Test"
                        : "Order Subscription",
                    style: TextStyle(
                      fontSize: MyTheme.textSizeRegular,
                      color: MyTheme.colorSecondary,
                      height: 1.5,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
