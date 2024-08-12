import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/product_item.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/views/shop/product_details_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

import '../../repository/shop_repository.dart';
import '../../utils/variables.dart';
import '../../widgets/product_item_widget.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({Key? key}) : super(key: key);

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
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
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Shop",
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
                      style: textStyleRegular.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      height: ThemeColors.marginExtraSmall,
                    ),
                    Text(
                      "Choose any plan ANY TIME",
                      style: textStyleSmall,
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
                            color: ThemeColors.colorPrimary,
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
                                  height: ThemeColors.marginSmall,
                                ),
                                Text(
                                  "No products available",
                                  style: textStyleRegular.copyWith(
                                    color: ThemeColors.colorTextLight,
                                  ),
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
    var productListResponse =
        await ShopRepository().getProductList(locale: Variables.userLocale);
    setState(() {
      productList = productListResponse.products;
      isLoading = false;
    });
  }
}
