import 'package:genofax_flutter/model/bacteria_function.dart';
import 'package:genofax_flutter/model/chart_data.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/model/phylum.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/light_colors.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:get/get.dart';

import '../model/homepage_response.dart';
import '../model/nutrition_page_response.dart';

class KitController extends GetxController {
  var kitList = <KitInfo>[].obs;
  var myKitList = <KitInfo>[].obs;
  var otherKitList = <KitInfo>[].obs;
  var individualList = <Individual>[].obs;
  var healthScores = <ReportItem>[].obs;
  var dashboardCards = <CardItem>[].obs;
  var functionalScores = <ReportItem>[].obs;
  var nutritionReport = <FoodAndNutrition>[].obs;

  var supplementList = <Supplement>[].obs;
  var bacteriaList = <ProbioticBacterium>[].obs;
  var bacteriaFunctionList = <BacteriaFunction>[].obs;
  var healthScoreItem = <HealthReport>[].obs;
  var phylumList = <Phylum>[].obs;
  var foodList = <Food>[].obs;
  var gutHealthText = "".obs;
  var isLoadingKitStatus = true.obs;

  var chartList = <ChartData>[].obs;

  void fetchKitList() async {
    var kitListResponse = await KitRepository().getKitList();
    kitList.value = kitListResponse.data;
  }

  void fetchKitStatusList() async {
    var kitListResponse = await KitRepository().getKitStatusList();
    myKitList.value = kitListResponse.myKits ?? [];
    otherKitList.value = kitListResponse.otherKits ?? [];
    isLoadingKitStatus.value = false;
  }

  void fetchIndividualList() async {
    var individualListResponse = await KitRepository().getIndividualList();
    individualList.value = individualListResponse.data;
  }

  void fetchLatestReport() async {
    var latestReportResponse = await KitRepository().getLatestReport();
    healthScores.value = latestReportResponse.healthScores;
    functionalScores.value = latestReportResponse.functionalScores;
    nutritionReport.value = latestReportResponse.foodAndNutrition;
  }

  void fetchNutritionPageInfo() async {
    var nutritionInfoResponse = await KitRepository().getNutritionPageInfo();
    supplementList.value = nutritionInfoResponse.supplements;
    bacteriaList.value = nutritionInfoResponse.probioticBacteria;
    foodList.value = nutritionInfoResponse.foods;
  }

  void fetchBacteriaList() async {
    var bacteriaListResponse = await KitRepository().getBacteriaListResponse();
    bacteriaList.value = bacteriaListResponse.bacteriaList;
  }

  void fetchPhylumList() async {
    var phylumListResponse = await KitRepository().getPhylumListResponse();
    phylumList.value = phylumListResponse.data;
    processPhylumData();
  }

  void fetchBacterialFunctionList() async {
    var bacterialFunctionListResponse = await KitRepository().getBacterialFunctionListResponse();
    bacteriaFunctionList.value = bacterialFunctionListResponse.phylumScore;
    healthScoreItem.add(bacterialFunctionListResponse.healthReport);
  }

  void fetchDashboardReport() async {
    var dashboardResponse = await KitRepository().getHomePageInfoResponse();
    dashboardCards.value = dashboardResponse.cards;
    healthScores.value = dashboardResponse.healthScores;
    functionalScores.value = dashboardResponse.functionalScores;
    bacteriaList.value = dashboardResponse.containingBacteria;
    gutHealthText.value = dashboardResponse.additionalReport.scoreSummaryText ?? "";
  }

  void processPhylumData() {
    chartList.clear();
    for (int index = 0; index < phylumList.length; index++) {
      chartList.add(
        ChartData(
          x: phylumList[index].name!,
          y: phylumList[index].score!.toDouble(),
          text: "${phylumList[index].score}%",
          pointColor: LightColors.phylumChartColors[index],
        ),
      );
    }
  }
}
