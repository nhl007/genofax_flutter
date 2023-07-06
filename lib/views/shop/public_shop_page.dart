import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/shop/product_details_page.dart';
import 'package:get/get.dart';

import '../../controller/shop_controller.dart';
import '../../model/product_item.dart';
import '../../my_theme.dart';
import '../../repository/shop_repository.dart';
import '../../widgets/product_item_widget.dart';

class PublicShopPage extends StatefulWidget {
  const PublicShopPage({Key? key}) : super(key: key);

  @override
  State<PublicShopPage> createState() => _PublicShopPageState();
}

class _PublicShopPageState extends State<PublicShopPage> {
  //var shopController = Get.put(ShopController());
  var productList = <Product>[];
  var isLoading = true;

  @override
  void initState() {
    super.initState();
    //shopController.fetchProductList();
    fetchProductList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    Container(
                      height: 180,
                      color: MyTheme.colorSecondary,
                      child: Padding(
                        padding: EdgeInsets.only(left: MyTheme.marginMedium),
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
              delegate: SliverChildListDelegate([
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
                                style: textStyleNormal.copyWith(
                                  color: MyTheme.colorTextLight,
                                ),
                              )
                            ],
                          ),
                        ),
            ),
            /*GetX<ShopController>(
                  builder: (controller) {
                    if (shopController.productList.isEmpty) {
                      return SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: MyTheme.colorPrimary,
                          ),
                        ),
                      );
                    } else {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: shopController.productList.length,
                        itemBuilder: (context, index) {
                          //print(shopController.productList[index].node.images.edges[0].node.originalSrc);
                          return ProductItemWidget(
                            product: shopController.productList[index],
                            onClicked: () {
                              Get.to(
                                ProductDetailsPage(
                                    productHandle: shopController
                                        .productList[index].node.handle),
                              );
                            },
                          );
                        },
                      );
                    }
                  },
                )*/
          ]))
        ],
      ),
    );
  }

  void fetchProductList() async {
    var productListResponse = await ShopRepository().getProductList();
    setState(() {
      productList = productListResponse.products;
      isLoading = false;
    });
  }
}
