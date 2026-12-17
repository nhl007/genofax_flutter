import 'package:genofax_flutter/controller/api_state_mixin.dart';
import 'package:genofax_flutter/repository/shop_repository.dart';
import 'package:get/get.dart';

import '../model/product_item.dart';

class ShopController extends GetxController with ApiStateMixin {
  var productList = <Product>[].obs;
  var isLoading = false.obs;

  Future<void> fetchProductList(String locale) {
    return guard(() async {
      final ProductListResponse response =
          await ShopRepository().getProductList(locale: locale);
      productList.value = response.products;
    }, reason: 'GET /products', loading: isLoading);
  }
}
