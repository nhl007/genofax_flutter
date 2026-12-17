import 'package:genofax_flutter/controller/api_state_mixin.dart';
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

class KitController extends GetxController with ApiStateMixin {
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

  Future<void> fetchKitList() {
    return guard(() async {
      final KitListResponse response = await KitRepository().getKitList();
      kitList.value = response.data;
    }, reason: 'GET /kits', onNotFound: kitList.clear);
  }

  Future<void> fetchKitStatusList() {
    return guard(() async {
      final KitStatusListResponse response =
          await KitRepository().getKitStatusList();
      myKitList.value = response.myKits ?? <KitInfo>[];
      otherKitList.value = response.otherKits ?? <KitInfo>[];
    }, reason: 'GET /kits/mykits', loading: isLoadingKitStatus, onNotFound: () {
      myKitList.clear();
      otherKitList.clear();
    });
  }

  Future<void> fetchIndividualList() {
    return guard(() async {
      final IndividualListResponse response =
          await KitRepository().getIndividualList();
      individualList.value = response.data;
    }, reason: 'GET /individuals');
  }

  Future<void> fetchLatestReport() {
    return guard(() async {
      final ReportListResponse response =
          await KitRepository().getLatestReport();
      healthScores.value = response.healthScores;
      functionalScores.value = response.functionalScores;
      nutritionReport.value = response.foodAndNutrition;
    }, reason: 'GET /reports', onNotFound: () {
      healthScores.clear();
      functionalScores.clear();
      nutritionReport.clear();
    });
  }

  Future<void> fetchNutritionPageInfo() {
    return guard(() async {
      final NutritionPageResponse response =
          await KitRepository().getNutritionPageInfo();
      supplementList.value = response.supplements;
      bacteriaList.value = response.probioticBacteria;
      foodList.value = response.foods;
    }, reason: 'GET /nutrition', onNotFound: () {
      supplementList.clear();
      bacteriaList.clear();
      foodList.clear();
    });
  }

  Future<void> fetchBacteriaList() {
    return guard(() async {
      final BacteriaListResponse response =
          await KitRepository().getBacteriaListResponse();
      bacteriaList.value = response.bacteriaList;
    }, reason: 'GET /bacteria', onNotFound: bacteriaList.clear);
  }

  Future<void> fetchPhylumList() {
    return guard(() async {
      final PhylumListResponse response =
          await KitRepository().getPhylumListResponse();
      phylumList.value = response.data;
      processPhylumData();
    }, reason: 'GET /phylum', onNotFound: () {
      phylumList.clear();
      chartList.clear();
    });
  }

  Future<void> fetchBacterialFunctionList() {
    return guard(() async {
      final BacteriaFunctionResponse response =
          await KitRepository().getBacterialFunctionListResponse();
      bacteriaFunctionList.value = response.phylumScore;
      healthScoreItem.add(response.healthReport);
    }, reason: 'GET /bacterial-functions', onNotFound: () {
      bacteriaFunctionList.clear();
      healthScoreItem.clear();
    });
  }

  Future<void> fetchDashboardReport() {
    return guard(() async {
      final HomePageInfoResponse response =
          await KitRepository().getHomePageInfoResponse();
      dashboardCards.value = response.cards;
      healthScores.value = response.healthScores;
      functionalScores.value = response.functionalScores;
      bacteriaList.value = response.containingBacteria;
      gutHealthText.value = response.additionalReport.scoreSummaryText ?? "";
    }, reason: 'GET /dashboard', onNotFound: () {
      dashboardCards.clear();
      healthScores.clear();
      functionalScores.clear();
      bacteriaList.clear();
      gutHealthText.value = "";
    });
  }

  void processPhylumData() {
    chartList.clear();
    final palette = LightColors.phylumChartColors;
    for (int index = 0; index < phylumList.length; index++) {
      final Phylum phylum = phylumList[index];
      final String? name = phylum.name;
      final num? score = phylum.score;
      if (name == null || score == null) continue;
      chartList.add(
        ChartData(
          x: name,
          y: score.toDouble(),
          text: "$score%",
          // The palette is fixed-length; wrap rather than overrun it.
          pointColor: palette[index % palette.length],
        ),
      );
    }
  }
}
