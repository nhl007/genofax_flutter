import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/shop/product_details_page.dart';
import 'package:get/get.dart';

import '../../controller/shop_controller.dart';
import '../../my_theme.dart';
import '../../widgets/product_item_widget.dart';

class PublicShopPage extends StatefulWidget {
  const PublicShopPage({Key? key}) : super(key: key);

  @override
  State<PublicShopPage> createState() => _PublicShopPageState();
}

class _PublicShopPageState extends State<PublicShopPage> {
  var shopController = Get.put(ShopController());

  @override
  void initState() {
    super.initState();
    shopController.fetchProductList();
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
                GetX<ShopController>(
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
                )
              ]))
        ],
      ),
    );
  }
}
