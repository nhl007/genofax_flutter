import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/views/shop/product_purchase_page.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../my_theme.dart';
import '../../repository/shop_repository.dart';

class ProductDetailsPage extends StatefulWidget {
  final String productHandle;

  const ProductDetailsPage({Key? key, required this.productHandle}) : super(key: key);

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  bool _isLoading = false;
  bool _isSubscription = false;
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
      backgroundColor: MyTheme.colorBackground,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: MyTheme.colorPrimary,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            Icons.arrow_back,
            color: MyTheme.white,
          ),
        ),
        title: Text(
          "Product Details",
          style: textStyleTitle.copyWith(
            color: MyTheme.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: !_isCarouselInitial
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.only(
                      top: MyTheme.marginExtraSmall,
                      bottom: MyTheme.marginLarge,
                      left: MyTheme.marginSmall,
                      right: MyTheme.marginSmall,
                    ),
                    height: 310,
                    width: MediaQuery.of(context).size.width,
                    alignment: Alignment.bottomLeft,
                    decoration: BoxDecoration(
                      color: MyTheme.colorPrimary,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(
                          MyTheme.cornerRadiusLarge,
                        ),
                      ),
                    ),
                    child: Center(
                      child: _buildProductImageCarouselSlider(context),
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraLarge,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MyTheme.marginRegular,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _productTitle,
                          style: textStyleExtraLarge,
                        ),
                        SizedBox(
                          height: MyTheme.marginExtraSmall,
                        ),
                        Text(
                          _productTag,
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Html(
                          data: _productDescription,
                          style: {
                            "body": htmlTextStyle,
                          },
                        ),
                        SizedBox(
                          height: MyTheme.marginMedium,
                        ),
                        Row(
                          children: [
                            Text(
                              _productPrice,
                              style: textStyleLarge,
                            ),
                            SizedBox(
                              width: MyTheme.marginExtraSmall,
                            ),
                            Text(
                              _discountedPrice,
                              style: textStyleSmall.copyWith(
                                color: MyTheme.colorTextLight,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "(plus tax, if applicable)",
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorTextDark,
                          ),
                        ),
                        SizedBox(
                          height: MyTheme.marginExtraLarge,
                        ),
                        MaterialButton(
                          elevation: 0,
                          hoverElevation: 0,
                          focusElevation: 0,
                          highlightElevation: 0,
                          onPressed: () {
                            if (!_isLoading) _getProductPurchaseUrl();
                          },
                          color: _isLoading ? MyTheme.darkGrey : MyTheme.colorPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minWidth: double.infinity,
                          height: 45,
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
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/icons/ic_shopping_basket.png",
                                      height: 24,
                                      width: 24,
                                      color: MyTheme.white,
                                    ),
                                    SizedBox(
                                      width: MyTheme.marginMedium,
                                    ),
                                    Text(
                                      _isSubscription ? "Order Subscription".toUpperCase() : "Buy now".toUpperCase(),
                                      style: TextStyle(color: MyTheme.white, fontSize: MyTheme.textSizeSmall),
                                    )
                                  ],
                                ),
                        ),
                        const SizedBox(height: 100)
                      ],
                    ),
                  ),
                ],
              )
            : SizedBox(
                height: MediaQuery.of(context).size.height * 0.8,
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: CircularProgressIndicator(
                    backgroundColor: MyTheme.colorPrimary,
                    strokeWidth: 5,
                    color: MyTheme.colorItemBackground,
                  ),
                ),
              ),
      ),
    );
  }

  _buildProductImageCarouselSlider(context) {
    if (_isCarouselInitial && _carouselImageList.isEmpty) {
      return Shimmer.fromColors(
        baseColor: MyTheme.shimmerBase,
        highlightColor: MyTheme.shimmerHighlighted,
        child: Container(
          height: 250,
          width: double.infinity,
          color: Colors.white,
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
                  Container(
                    height: MediaQuery.of(context).size.height,
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 5.0,
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(8),
                      ),
                      child: FadeInImage.assetNetwork(
                        placeholder: 'assets/images/ic_genofax_horizontal.png',
                        image: i,
                        fit: BoxFit.fill,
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
                              color: _currentSlider == index ? MyTheme.white : const Color.fromRGBO(112, 112, 112, .3),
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
            style: TextStyle(color: MyTheme.colorTextLight),
          )));
    } else {
      // should not be happening
      return Container(
        height: 100,
      );
    }
  }

  void _fetchProductDetails({required String handle}) async {
    var productDetailsResponse = await ShopRepository().getProductDetails(handle: handle);
    for (var element in productDetailsResponse.product.images.edges) {
      _carouselImageList.add(element.node.originalSrc);
    }
    _isCarouselInitial = false;
    _isSubscription = productDetailsResponse.product.sellingPlanGroups.edges.isNotEmpty;
    _productTitle = productDetailsResponse.product.title;
    _productTag = productDetailsResponse.product.tags.isNotEmpty ? productDetailsResponse.product.tags[0] : "";
    _productPrice =
        "\$${productDetailsResponse.product.priceRange.minVariantPrice.amount} ${productDetailsResponse.product.priceRange.minVariantPrice.currencyCode}";
    _discountedPrice = "\$${productDetailsResponse.product.compareAtPriceRange.minVariantPrice.amount}";
    _productDescription = productDetailsResponse.product.descriptionHtml;
    if (_isSubscription) {
      _productVariant =
          "${productDetailsResponse.product.sellingPlanGroups.edges[0].node.sellingPlans.edges[0].node.id}/${productDetailsResponse.product.variants.edges[0].node.id}";
    } else {
      _productVariant = productDetailsResponse.product.variants.edges[0].node.id;
    }
    setState(() {});
  }

  void _getProductPurchaseUrl() async {
    setState(() {
      _isLoading = true;
    });
    if (_isSubscription) {
      var purchaseInfoResponse = await ShopRepository().getSubscriptionUrl(variants: _productVariant);
      _purchaseUrl = purchaseInfoResponse.checkoutUrl;
    } else {
      var purchaseInfoResponse = await ShopRepository().getProductPurchaseUrl(variants: _productVariant);
      _purchaseUrl = purchaseInfoResponse.checkoutUrl;
    }
    setState(() {
      _isLoading = false;
    });
    Get.to(() => ProductPurchasePage(purchaseUrl: _purchaseUrl));
  }
}
