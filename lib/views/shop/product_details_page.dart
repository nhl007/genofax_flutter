import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/model/product_details_item.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/shop/product_purchase_page.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../theme/dimens.dart';
import '../../repository/shop_repository.dart';

class ProductDetailsPage extends StatefulWidget {
  final String productHandle;

  const ProductDetailsPage({Key? key, required this.productHandle}) : super(key: key);

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  bool _isLoading = false;
  final _carouselImageList = [];
  bool _isCarouselInitial = true;
  int _currentSlider = 0;
  String _productTitle = "",
      _productDescription = "",
      _productPrice = "",
      _discountedPrice = "",
      _productVariant = "",
      _productTag = "",
      _purchaseUrl = "";

  @override
  void initState() {
    super.initState();
    _fetchProductDetails(handle: widget.productHandle);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Product Details",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
        ),
        child: !_isCarouselInitial
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProductImageCarouselSlider(context),
                  const SizedBox(
                    height: Dimens.marginLarge,
                  ),
                  Text(
                    _productTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(
                    height: Dimens.marginExtraSmall,
                  ),
                  Text(
                    _productTag,
                    style: CommonTextStyle.bodyMedium.copyWith(
                      color: theme.colorScheme.colorSecondary,
                    ),
                  ),
                  const SizedBox(
                    height: Dimens.marginSmall,
                  ),
                  Html(
                    data: _productDescription,
                    style: {
                      "body": CommonTextStyle.htmlBodyMedium.copyWith(
                        color: theme.colorScheme.colorTextBody,
                      ),
                    },
                  ),
                  const SizedBox(
                    height: Dimens.marginMedium,
                  ),
                  Row(
                    children: [
                      Text(
                        _productPrice,
                        style: CommonTextStyle.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.colorTextBody,
                        ),
                      ),
                      const SizedBox(
                        width: Dimens.marginExtraSmall,
                      ),
                      Text(
                        _discountedPrice,
                        style: CommonTextStyle.bodySmall.copyWith(
                          decoration: TextDecoration.lineThrough,
                          color: theme.colorScheme.colorTextBody,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "(plus tax, if applicable)",
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(
                    height: Dimens.marginExtraLarge,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: MaterialButton(
                        elevation: 0,
                        hoverElevation: 0,
                        focusElevation: 0,
                        highlightElevation: 0,
                        onPressed: () {
                          if (!_isLoading) _getProductPurchaseUrl();
                        },
                        color: theme.colorScheme.colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            Dimens.cornerRadiusRegular,
                          ),
                        ),
                        minWidth: 150,
                        height: 40,
                        child: _isLoading
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: theme.colorScheme.colorTextInverse,
                                ),
                              )
                            : Text(
                                "Buy Now",
                                style: CommonTextStyle.titleSmall.copyWith(
                                  color: theme.colorScheme.colorTextInverse,
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: Dimens.marginExtraLarge,
                  ),
                ],
              )
            : SizedBox(
                height: MediaQuery.of(context).size.height * 0.8,
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: CircularProgressIndicator(
                    color: theme.colorScheme.colorPrimary,
                  ),
                ),
              ),
      ),
    );
  }

  _buildProductImageCarouselSlider(context) {
    final theme = Theme.of(context);
    if (_isCarouselInitial && _carouselImageList.isEmpty) {
      return Shimmer.fromColors(
        baseColor: theme.colorScheme.colorBackgroundDisabled,
        highlightColor: theme.colorScheme.colorTextDisabled,
        child: Container(
          height: 250,
          width: double.infinity,
          color: theme.colorScheme.colorBackgroundDisabled,
        ),
      );
    } else if (_carouselImageList.isNotEmpty) {
      return CarouselSlider(
        options: CarouselOptions(
            aspectRatio: 1.5,
            viewportFraction: 1,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: false,
            autoPlayInterval: const Duration(seconds: 5),
            autoPlayAnimationDuration: const Duration(
              milliseconds: 1000,
            ),
            autoPlayCurve: Curves.easeInCubic,
            enlargeCenterPage: true,
            scrollDirection: Axis.horizontal,
            onPageChanged: (index, reason) {
              setState(() {
                _currentSlider = index;
              });
            }),
        items: _carouselImageList.map((i) {
          return Builder(
            builder: (BuildContext context) {
              return Stack(
                children: <Widget>[
                  SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(
                          Dimens.cornerRadiusRegular,
                        ),
                      ),
                      child: FadeInImage.assetNetwork(
                        placeholder: 'assets/images/image_placeholder.png',
                        image: i,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _carouselImageList.map(
                        (url) {
                          int index = _carouselImageList.indexOf(url);
                          return Container(
                            width: 7.0,
                            height: 7.0,
                            margin: const EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 4.0,
                            ),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentSlider == index
                                  ? theme.colorScheme.colorTextInverse
                                  : const Color.fromRGBO(112, 112, 112, .3),
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),
                ],
              );
            },
          );
        }).toList(),
      );
    } else if (!_isCarouselInitial && _carouselImageList.isEmpty) {
      return SizedBox(
        height: 100,
        child: Center(
          child: Text(
            "No image found",
            style: CommonTextStyle.bodyMedium.copyWith(
              color: theme.colorScheme.colorTextDisabled,
            ),
          ),
        ),
      );
    } else {
      return Container(
        height: 100,
      );
    }
  }

  Future<void> _fetchProductDetails({required String handle}) async {
    try {
      final ProductDetailsResponse response = await ShopRepository()
          .getProductDetails(handle: handle, locale: Variables.userLocale);
      final ProductDetails product = response.product;

      // A product with no purchasable variant cannot drive the checkout flow,
      // and indexing edges[0] blindly crashed the page.
      final variantEdges = product.variants.edges;
      if (variantEdges.isEmpty) {
        if (mounted) {
          context.showSnackBar(
            title: "Unavailable",
            message: "This product is not available right now.",
          );
        }
        return;
      }

      for (final element in product.images.edges) {
        _carouselImageList.add(element.node.originalSrc);
      }
      _isCarouselInitial = false;
      _productTitle = product.title;
      _productTag = product.tags.isNotEmpty ? product.tags[0] : "";
      final String symbol =
          product.priceRange.minVariantPrice.currencyCode == "BDT" ? "৳" : "\$";
      _productPrice =
          "$symbol${product.priceRange.minVariantPrice.amount} ${product.priceRange.minVariantPrice.currencyCode}";
      _discountedPrice =
          "$symbol${product.compareAtPriceRange.minVariantPrice.amount}";
      _productDescription = product.descriptionHtml;
      _productVariant = variantEdges[0].node.id;
      if (mounted) setState(() {});
    } catch (error) {
      if (mounted) {
        context.showError(error, title: "Could not load this product");
      }
    }
  }

  Future<void> _getProductPurchaseUrl() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final CheckOutInfo response = await ShopRepository()
          .getProductPurchaseUrl(
        variants: _productVariant,
        locale: Variables.userLocale,
      );
      _purchaseUrl = response.checkoutUrl;
      Get.to(() => ProductPurchasePage(purchaseUrl: _purchaseUrl));
    } catch (error) {
      if (mounted) {
        context.showError(error, title: "Could not start checkout");
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
