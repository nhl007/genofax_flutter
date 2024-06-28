import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/shop/product_details_page.dart';
import 'package:get/get.dart';

import '../../model/product_item.dart';
import '../../my_theme.dart';
import '../../repository/shop_repository.dart';
import '../../utils/variables.dart';
import '../../widgets/product_item_widget.dart';

class PublicShopPage extends StatefulWidget {
  const PublicShopPage({Key? key}) : super(key: key);

  @override
  State<PublicShopPage> createState() => _PublicShopPageState();
}

class _PublicShopPageState extends State<PublicShopPage> {
  var productList = <Product>[];
  var isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProductList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Shop",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: MyTheme.backArrowSize,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            bottom: MyTheme.marginRegular,
                          ),
                          height: 180,
                          color: MyTheme.colorSecondary,
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: MyTheme.marginMedium,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Text(
                                    "\n\nDiscover in seconds \nhow genes affect your health\n",
                                    style: TextStyle(
                                      fontSize: MyTheme.textSizeExtraLarge,
                                      color: MyTheme.white,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: MyTheme.marginSmall,
                                ),
                                Image.asset(
                                  "assets/images/image_shop_header.png",
                                  height: 120,
                                  width: 150,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 15,
                          bottom: 2,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: MyTheme.colorAccent,
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(
                                  MyTheme.marginExtraSmall,
                                ),
                                child: const Icon(
                                  Icons.arrow_back,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MyTheme.marginMedium,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: MyTheme.marginMedium),
                      child: Text(
                        "Shop Wellness Tests",
                        style: TextStyle(
                          fontSize: MyTheme.textSizeSubHeadingLarge,
                          color: MyTheme.colorTextHeading,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: MyTheme.marginMedium),
                      child: Container(
                        height: 2,
                        width: 80,
                        color: MyTheme.colorSecondary,
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                SizedBox(
                  child: isLoading
                      ? SizedBox(
                          height: context.height * 0.6,
                          width: context.width,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: MyTheme.colorPrimary,
                            ),
                          ),
                        )
                      : productList.isNotEmpty
                          ? ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemCount: productList.length,
                              itemBuilder: (context, index) {
                                //print(shopController.productList[index].node.images.edges[0].node.originalSrc);
                                return ProductItemWidget(
                                  product: productList[index],
                                  onClicked: () {
                                    Get.to(
                                      () => ProductDetailsPage(
                                        productHandle:
                                            productList[index].node.handle,
                                      ),
                                    );
                                  },
                                );
                              },
                            )
                          : SizedBox(
                              height: context.height * 0.6,
                              width: context.width,
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/ic_no_data.png",
                                    height: 130,
                                  ),
                                  SizedBox(
                                    height: MyTheme.marginSmall,
                                  ),
                                  Text(
                                    "No products available",
                                    style: textStyleRegular.copyWith(
                                      color: MyTheme.colorTextLight,
                                    ),
                                  )
                                ],
                              ),
                            ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void fetchProductList() async {
    var productListResponse =
        await ShopRepository().getProductList(locale: Variables.userLocale);
    setState(() {
      productList = productListResponse.products;
      isLoading = false;
    });
  }
}
