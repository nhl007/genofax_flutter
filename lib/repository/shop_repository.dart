import 'package:genofax_flutter/model/product_details_item.dart';
import 'package:genofax_flutter/model/product_item.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:http/http.dart' as http;

class ShopRepository {
  Future<ProductListResponse> getProductList({required String locale}) async {
    final http.Response response =
        await _get("/products?locale=$locale");
    return productListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<ProductDetailsResponse> getProductDetails({
    required String handle,
    required String locale,
  }) async {
    final http.Response response =
        await _get("/products/$handle?locale=$locale");
    return productDetailsResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<CheckOutInfo> getProductPurchaseUrl({
    required String variants,
    required String locale,
  }) async {
    final http.Response response =
        await _get("/products/checkout/$variants?locale=$locale");
    return checkOutInfoFromJson(ApiClient.jsonBody(response));
  }

  Future<CheckOutInfo> getSubscriptionUrl({
    required String variants,
    required String locale,
  }) async {
    final http.Response response =
        await _get("/products/checkout/subscription/$variants?locale=$locale");
    return checkOutInfoFromJson(ApiClient.jsonBody(response));
  }

  // The shop host is a separate Shopify-backed service and takes no auth header.
  // Handles and variant ids are interpolated verbatim because the backend
  // expects the raw Shopify `gid://` form.
  Future<http.Response> _get(String path) {
    return ApiClient.send(
      () => http.get(
        Uri.parse("${Constants.BASE_URL_SHOP}$path"),
        headers: ApiClient.jsonHeaders,
      ),
    );
  }
}
