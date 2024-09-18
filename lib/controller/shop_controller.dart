import 'package:genofax_flutter/repository/shop_repository.dart';
import 'package:get/state_manager.dart';

import '../model/product_details_item.dart';
import '../model/product_item.dart';

class ShopController extends GetxController {
  var productList = <Product>[].obs;

  void fetchProductList(String locale) async {
    var productListResponse =
        await ShopRepository().getProductList(locale: locale);
    productList.value = productListResponse.products;
  }

  void fetchProductDetails(
      {required String handle, required String locale}) async {
    var productDetailsResponse = await ShopRepository()
        .getProductDetails(handle: handle, locale: locale);
    //productDetails.value = productDetailsResponse.product!;
  }
}
