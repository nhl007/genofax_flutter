import 'package:flutter/material.dart';

import '../model/product_item.dart';
import '../my_theme.dart';

class ProductItemWidget extends StatelessWidget {
  final Product product;
  final VoidCallback? onClicked;

  const ProductItemWidget({Key? key, required this.product, required this.onClicked}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MyTheme.marginSmall,
        vertical: MyTheme.marginExtraSmall,
      ),
      child: Card(
        color: MyTheme.white,
        elevation: 5,
        child: InkWell(
          onTap: onClicked,
          splashColor: const Color(0xFFEFFFFB),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginMedium,
              vertical: MyTheme.marginMedium,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 120,
                  width: 130,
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
                  width: MyTheme.marginMedium,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        child: Text(
                          maxLines: 2,
                          product.node.title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: MyTheme.textSizeLarge,
                            color: MyTheme.colorTextDark,
                            height: 1.5,
                          ),
                        ),
                      ),
                      Visibility(
                        visible: product.node.tags.isNotEmpty,
                        child: SizedBox(
                          height: MyTheme.marginExtraSmall,
                        ),
                      ),
                      Visibility(
                        visible: product.node.tags.isNotEmpty,
                        child: Text(
                          product.node.tags.isNotEmpty ? product.node.tags[0] : "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: MyTheme.colorSecondary,
                            fontSize: MyTheme.textSizeExtraSmall,
                            height: 1.5,
                          ),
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
                          fontSize: MyTheme.textSizeSmall,
                          height: 1.2,
                        ),
                      ),
                    ],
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
