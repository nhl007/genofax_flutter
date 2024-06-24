import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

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
              height: MyTheme.marginSmall,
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
              height: MyTheme.marginSmall,
            ),
            Html(
              data: product.node.descriptionHtml,
            ),
            Row(
              children: [
                Text(
                  "\$${product.node.priceRange.minVariantPrice.amount} ${product.node.priceRange.minVariantPrice.currencyCode}",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  width: MyTheme.marginExtraSmall,
                ),
                Text(
                  "\$${product.node.compareAtPriceRange.minVariantPrice.amount}",
                  style: textStyleSmall.copyWith(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
            Text(
              "(plus tax, if applicable)",
              style: textStyleSmall,
            ),
          ],
        ),
      ),
    );
  }
}
