import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../model/product_item.dart';
import '../theme/style.dart';

class ProductItemWidget extends StatelessWidget {
  final Product product;
  final VoidCallback? onClicked;

  const ProductItemWidget(
      {Key? key, required this.product, required this.onClicked})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: InkWell(
        onTap: onClicked,
        splashColor: const Color(0xFFEFFFFB),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.node.title,
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            CachedNetworkImage(
              height: 200,
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              imageUrl: product.node.images.edges[0].node.originalSrc,
              placeholder: (context, url) =>
                  Image.asset("assets/images/image_placeholder.png"),
              errorWidget: (context, url, error) =>
                  Image.asset("assets/images/image_placeholder.png"),
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            Html(
              data: product.node.descriptionHtml,
            ),
            Row(
              children: [
                Text(
                  "${product.node.priceRange.minVariantPrice.currencyCode == "BDT" ? "৳" : "\$"}${product.node.priceRange.minVariantPrice.amount} ${product.node.priceRange.minVariantPrice.currencyCode}",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  width: ThemeColors.marginExtraSmall,
                ),
                Text(
                  "${product.node.priceRange.minVariantPrice.currencyCode == "BDT" ? "৳" : "\$"}${product.node.compareAtPriceRange.minVariantPrice.amount}",
                  style: textStyleExtraSmall.copyWith(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
            Text(
              "(plus tax, if applicable)",
              style: textStyleExtraSmall,
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            SizedBox(
              width: double.infinity,
              child: Center(
                child: MaterialButton(
                  elevation: 0,
                  hoverElevation: 0,
                  focusElevation: 0,
                  highlightElevation: 0,
                  minWidth: 150,
                  onPressed: onClicked,
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  height: 40,
                  child: Text(
                    "Order Now",
                    style: TextStyle(
                      color: ThemeColors.white,
                      fontSize: ThemeColors.textSizeSmall,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
