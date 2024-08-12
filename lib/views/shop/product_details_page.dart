import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/shop/product_purchase_page.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../theme/style.dart';
import '../../repository/shop_repository.dart';

class ProductDetailsPage extends StatefulWidget {
  final String productHandle;

  const ProductDetailsPage({Key? key, required this.productHandle})
      : super(key: key);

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Product Details",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
        ),
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
        ),
        child: !_isCarouselInitial
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProductImageCarouselSlider(context),
                  SizedBox(
                    height: ThemeColors.marginLarge,
                  ),
                  Text(
                    _productTitle,
                    style:
                        textStyleRegular.copyWith(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraSmall,
                  ),
                  Text(
                    _productTag,
                    style: textStyleSmall.copyWith(
                      color: ThemeColors.colorSecondary,
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginSmall,
                  ),
                  Html(
                    data: _productDescription,
                    style: {
                      "body": htmlTextStyle.copyWith(
                        fontSize: FontSize(
                          ThemeColors.textSizeSmall,
                        ),
                      ),
                    },
                  ),
                  SizedBox(
                    height: ThemeColors.marginMedium,
                  ),
                  Row(
                    children: [
                      Text(
                        _productPrice,
                        style: textStyleSmall.copyWith(
                            fontWeight: FontWeight.w700),
                      ),
                      SizedBox(
                        width: ThemeColors.marginExtraSmall,
                      ),
                      Text(
                        _discountedPrice,
                        style: textStyleExtraSmall.copyWith(
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "(plus tax, if applicable)",
                    style: textStyleExtraSmall.copyWith(
                      color: ThemeColors.colorTextPrimary,
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraLarge,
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
                        color: ThemeColors.colorMenuBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            ThemeColors.cornerRadiusRegular,
                          ),
                        ),
                        minWidth: 150,
                        height: 40,
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  backgroundColor: Colors.white,
                                  strokeWidth: 3,
                                  color: Colors.black,
                                ),
                              )
                            : Text(
                                "Buy Now",
                                style: textStyleSmall.copyWith(
                                  color: ThemeColors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraLarge,
                  ),
                ],
              )
            : SizedBox(
                height: MediaQuery.of(context).size.height * 0.8,
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: CircularProgressIndicator(
                    backgroundColor: ThemeColors.colorPrimary,
                    strokeWidth: 5,
                    color: ThemeColors.colorItemBackground,
                  ),
                ),
              ),
      ),
    );
  }

  _buildProductImageCarouselSlider(context) {
    if (_isCarouselInitial && _carouselImageList.isEmpty) {
      return Shimmer.fromColors(
        baseColor: ThemeColors.shimmerBase,
        highlightColor: ThemeColors.shimmerHighlighted,
        child: Container(
          height: 250,
          width: double.infinity,
          color: ThemeColors.colorBackground,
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
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          ThemeColors.cornerRadiusRegular,
                        ),
                      ),
                      child: FadeInImage.assetNetwork(
                        placeholder: 'assets/images/ic_genofax_horizontal.png',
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
                                  ? ThemeColors.white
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
            style: TextStyle(color: ThemeColors.colorTextLight),
          )));
    } else {
      // should not be happening
      return Container(
        height: 100,
      );
    }
  }

  void _fetchProductDetails({required String handle}) async {
    var productDetailsResponse = await ShopRepository()
        .getProductDetails(handle: handle, locale: Variables.userLocale);
    for (var element in productDetailsResponse.product.images.edges) {
      _carouselImageList.add(element.node.originalSrc);
    }
    _isCarouselInitial = false;
    _productTitle = productDetailsResponse.product.title;
    _productTag = productDetailsResponse.product.tags.isNotEmpty
        ? productDetailsResponse.product.tags[0]
        : "";
    _productPrice =
        "${productDetailsResponse.product.priceRange.minVariantPrice.currencyCode == "BDT" ? "৳" : "\$"}${productDetailsResponse.product.priceRange.minVariantPrice.amount} ${productDetailsResponse.product.priceRange.minVariantPrice.currencyCode}";
    _discountedPrice =
        "${productDetailsResponse.product.priceRange.minVariantPrice.currencyCode == "BDT" ? "৳" : "\$"}${productDetailsResponse.product.compareAtPriceRange.minVariantPrice.amount}";
    _productDescription = productDetailsResponse.product.descriptionHtml;
    _productVariant = productDetailsResponse.product.variants.edges[0].node.id;
    setState(() {});
  }

  void _getProductPurchaseUrl() async {
    setState(() {
      _isLoading = true;
    });

    var purchaseInfoResponse = await ShopRepository().getProductPurchaseUrl(
        variants: _productVariant, locale: Variables.userLocale);
    _purchaseUrl = purchaseInfoResponse.checkoutUrl;

    setState(() {
      _isLoading = false;
    });
    Get.to(() => ProductPurchasePage(purchaseUrl: _purchaseUrl));
  }
}
