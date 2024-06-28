import 'package:genofax_flutter/model/product_details_item.dart';
import 'package:genofax_flutter/model/product_item.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:http/http.dart' as http;

class ShopRepository {
  static var client = http.Client();

  static var headers = {"Accept": "*/*", "Content-Type": "application/json"};

  Future<ProductListResponse> getProductList({required String locale}) async {
    Uri url = Uri.parse("${Constants.BASE_URL_SHOP}/products?locale=$locale");
    final response = await http.get(url, headers: headers);
    return productListResponseFromJson(response.body);
  }

  Future<ProductDetailsResponse> getProductDetails(
      {required String handle, required String locale}) async {
    Uri url =
        Uri.parse("${Constants.BASE_URL_SHOP}/products/$handle?locale=$locale");
    final response = await http.get(url, headers: headers);
    return productDetailsResponseFromJson(response.body);
  }

  Future<CheckOutInfo> getProductPurchaseUrl(
      {required String variants, required String locale}) async {
    Uri url = Uri.parse(
        "${Constants.BASE_URL_SHOP}/products/checkout/$variants?locale=$locale");
    final response = await http.get(url, headers: headers);
    return checkOutInfoFromJson(response.body);
  }

  Future<CheckOutInfo> getSubscriptionUrl(
      {required String variants, required String locale}) async {
    Uri url = Uri.parse(
        "${Constants.BASE_URL_SHOP}/products/checkout/subscription/$variants?locale=$locale");
    final response = await http.get(url, headers: headers);
    return checkOutInfoFromJson(response.body);
  }
}
