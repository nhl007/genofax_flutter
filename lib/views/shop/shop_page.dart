import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/product_item.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shop",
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
      body: Container(
        height: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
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
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: Dimens.marginExtraSmall,
                    ),
                    Text(
                      "Choose any plan ANY TIME",
                      style: theme.textTheme.bodyMedium,
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              SizedBox(
                child: isLoading
                    ? SizedBox(
                        height: context.height * 0.6,
                        width: context.width,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: theme.colorScheme.primary,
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
                                  color: theme.colorScheme.colorTextDisabled,
                                ),
                                const SizedBox(
                                  height: Dimens.marginSmall,
                                ),
                                Text(
                                  "No products available",
                                  style: CommonTextStyle.bodyMedium.copyWith(
                                    color: theme.colorScheme.colorTextDisabled,
                                  ),
                                )
                              ],
                            ),
                          ),
              ),
              const SizedBox(
                height: Dimens.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> fetchProductList() async {
    try {
      final ProductListResponse response = await ShopRepository()
          .getProductList(locale: Variables.userLocale);
      if (!mounted) return;
      setState(() {
        productList = response.products;
      });
    } catch (error) {
      if (mounted) context.showError(error, title: "Could not load the shop");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }
}
