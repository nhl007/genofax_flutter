import 'dart:convert';
import 'dart:ffi';

import 'package:genofax_flutter/model/bacteria_function.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/model/phylum.dart';
import 'package:http/http.dart' as http;

import '../model/homepage_response.dart';
import '../model/kit_info.dart';
import '../model/report_item.dart';
import '../utils/constants.dart';
import '../utils/variables.dart';

class KitRepository {
  Future<http.Response> addKit(
      {required String kitCode, required int individualId}) async {
    var postBody = jsonEncode({"code": kitCode, "individual_id": individualId});

    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/v1/kits/store");
    final response = await http.post(url, headers: authHeaders, body: postBody);
    return response;
  }

  Future<http.Response> verifyKitCode({required String kitCode}) async {
    var postBody = jsonEncode({
      "code": kitCode,
    });

    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/check/kit/status");
    final response = await http.post(url, headers: authHeaders, body: postBody);
    return response;
  }

  Future<KitListResponse> getKitList() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/kits");
    final response = await http.get(url, headers: authHeaders);
    return kitListResponseFromJson(response.body);
  }

  Future<KitStatusListResponse> getKitStatusList() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/kits/mykits");
    final response = await http.get(url, headers: authHeaders);
    return kitStatusListResponseFromJson(response.body);
  }

  Future<IndividualListResponse> getIndividualList() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/individuals");
    final response = await http.get(url, headers: authHeaders);
    return individualListResponseFromJson(response.body);
  }

  Future<http.Response> storeIndividual(
      {required String name, required String relation}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    var postBody = jsonEncode({
      "name": name,
      "relation": relation,
    });
    Uri url = Uri.parse("${Constants.BASE_URL}/individuals/store");
    final response = await http.post(url, headers: authHeaders, body: postBody);
    return response;
  }

  Future<http.Response> updateIndividual(
      {required int id, required String name, required String relation}) async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    var postBody = jsonEncode({
      "id": id,
      "name": name,
      "relation": relation,
    });
    Uri url = Uri.parse("${Constants.BASE_URL}/individuals/$id/update");
    final response = await http.post(url, headers: authHeaders, body: postBody);
    return response;
  }

  Future<ReportListResponse> getLatestReport() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/reports");
    final response = await http.get(url, headers: authHeaders);
    return reportListResponseFromJson(response.body);
  }

  Future<NutritionPageResponse> getNutritionPageInfo() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/nutrition");
    final response = await http.get(url, headers: authHeaders);
    return nutritionPageResponseFromJson(response.body);
  }

  Future<HomePageInfoResponse> getHomePageInfoResponse() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/dashboard");
    final response = await http.get(url, headers: authHeaders);
    return homePageInfoResponseFromJson(response.body);
  }

  Future<FoodListResponse> getFoodListResponse() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/recommended/foods");
    final response = await http.get(url, headers: authHeaders);
    return foodListResponseFromJson(response.body);
  }

  Future<BacteriaListResponse> getBacteriaListResponse() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/bacteria");
    final response = await http.get(url, headers: authHeaders);
    return bacteriaListResponseFromJson(response.body);
  }

  Future<SupplementListResponse> getSupplementListResponse() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/supplements");
    final response = await http.get(url, headers: authHeaders);
    return supplementListResponseFromJson(response.body);
  }

  Future<PhylumListResponse> getPhylumListResponse() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/phylum");
    final response = await http.get(url, headers: authHeaders);
    return phylumListResponseFromJson(response.body);
  }

  Future<BacteriaFunctionResponse> getBacterialFunctionListResponse() async {
    var authHeaders = {
      "Accept": "*/*",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    Uri url = Uri.parse("${Constants.BASE_URL}/bacterial-functions");
    final response = await http.get(url, headers: authHeaders);
    return bacterialFunctionResponseFromJson(response.body);
  }

  Future<http.Response> downloadReport({required String email}) async {
    var authHeaders = {
      "Accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Variables.authToken}"
    };
    var postBody = jsonEncode({
      "email": email,
    });
    Uri url = Uri.parse("${Constants.BASE_URL}/download/reports");
    final response = await http.post(url, headers: authHeaders, body: postBody);
    return response;
  }
}
