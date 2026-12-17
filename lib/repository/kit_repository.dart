import 'dart:convert';

import 'package:genofax_flutter/model/bacteria_function.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/model/phylum.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:http/http.dart' as http;

import '../model/homepage_response.dart';
import '../model/kit_info.dart';
import '../model/report_item.dart';
import '../utils/constants.dart';

class KitRepository {
  Future<http.Response> addKit({
    required String kitCode,
    required int individualId,
  }) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/v1/kits/store"),
        headers: ApiClient.authHeaders,
        body: jsonEncode({"code": kitCode, "individual_id": individualId}),
      ),
    );
  }

  Future<http.Response> verifyKitCode({required String kitCode}) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/check/kit/status"),
        headers: ApiClient.authHeaders,
        body: jsonEncode({"code": kitCode}),
      ),
    );
  }

  Future<KitListResponse> getKitList() async {
    final http.Response response = await _get("/kits");
    return kitListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<KitStatusListResponse> getKitStatusList() async {
    final http.Response response = await _get("/kits/mykits");
    return kitStatusListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<IndividualListResponse> getIndividualList() async {
    final http.Response response = await _get("/individuals");
    return individualListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<http.Response> storeIndividual({
    required String name,
    required String relation,
  }) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/individuals/store"),
        headers: ApiClient.authHeaders,
        body: jsonEncode({"name": name, "relation": relation}),
      ),
    );
  }

  Future<http.Response> updateIndividual({
    required int id,
    required String name,
    required String relation,
  }) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/individuals/$id/update"),
        headers: ApiClient.authHeaders,
        body: jsonEncode({"id": id, "name": name, "relation": relation}),
      ),
    );
  }

  Future<ReportListResponse> getLatestReport() async {
    final http.Response response = await _get("/reports");
    return reportListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<NutritionPageResponse> getNutritionPageInfo() async {
    final http.Response response = await _get("/nutrition");
    return nutritionPageResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<HomePageInfoResponse> getHomePageInfoResponse() async {
    final http.Response response = await _get("/dashboard");
    return homePageInfoResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<FoodListResponse> getFoodListResponse() async {
    final http.Response response = await _get("/recommended/foods");
    return foodListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<BacteriaListResponse> getBacteriaListResponse() async {
    final http.Response response = await _get("/bacteria");
    return bacteriaListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<SupplementListResponse> getSupplementListResponse() async {
    final http.Response response = await _get("/supplements");
    return supplementListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<PhylumListResponse> getPhylumListResponse() async {
    final http.Response response = await _get("/phylum");
    return phylumListResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<BacteriaFunctionResponse> getBacterialFunctionListResponse() async {
    final http.Response response = await _get("/bacterial-functions");
    return bacterialFunctionResponseFromJson(ApiClient.jsonBody(response));
  }

  Future<http.Response> downloadReport({required String email}) {
    return ApiClient.send(
      () => http.post(
        Uri.parse("${Constants.BASE_URL}/download/reports"),
        headers: ApiClient.authHeaders,
        body: jsonEncode({"email": email}),
      ),
    );
  }

  Future<http.Response> _get(String path) {
    return ApiClient.send(
      () => http.get(
        Uri.parse("${Constants.BASE_URL}$path"),
        headers: ApiClient.authHeaders,
      ),
    );
  }
}
