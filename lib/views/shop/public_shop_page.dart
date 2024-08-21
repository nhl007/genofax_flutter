import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/shop/product_details_page.dart';
import 'package:get/get.dart';

import '../../model/product_item.dart';
import '../../theme/style.dart';
import '../../repository/shop_repository.dart';
import '../../utils/variables.dart';
import '../../widgets/custom_card.dart';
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
        title: Text(
          "Shop",
          style: Theme.of(context).textTheme.displayMedium,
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
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Gut Status™ ANY TIME",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(
                      height: ThemeColors.marginExtraSmall,
                    ),
                    Text(
                      "Choose any plan ANY TIME",
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                  ],
                ),
              ),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              SizedBox(
                child: isLoading
                    ? SizedBox(
                        height: context.height * 0.6,
                        width: context.width,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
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
                              return ProductItemWidget(
                                product: productList[index],
                                onClicked: () {
                                  Get.to(
                                    () => ProductDetailsPage(
                                      productHandle: productList[index].node.handle,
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
                                  height: ThemeColors.marginSmall,
                                ),
                                Text(
                                  "No products available",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                )
                              ],
                            ),
                          ),
              ),
              SizedBox(
                height: ThemeColors.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void fetchProductList() async {
    var productListResponse = await ShopRepository().getProductList(locale: Variables.userLocale);
    setState(() {
      productList = productListResponse.products;
      isLoading = false;
    });
  }
}
