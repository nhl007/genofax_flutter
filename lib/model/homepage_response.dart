import 'dart:convert';

import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/model/report_item.dart';

HomePageInfoResponse homePageInfoResponseFromJson(String str) =>
    HomePageInfoResponse.fromJson(json.decode(str));

String homePageInfoResponseToJson(HomePageInfoResponse data) =>
    json.encode(data.toJson());

class HomePageInfoResponse {
  HomePageInfoResponse({
    required this.success,
    required this.cards,
    required this.healthScores,
    required this.functionalScores,
    required this.containingBacteria,
    required this.additionalReport,
  });

  bool success;
  List<CardItem> cards;
  List<ReportItem> healthScores;
  List<ReportItem> functionalScores;
  List<ProbioticBacterium> containingBacteria;
  AdditionalReport additionalReport;

  factory HomePageInfoResponse.fromJson(Map<String, dynamic> json) =>
      HomePageInfoResponse(
        success: json["success"],
        cards:
            List<CardItem>.from(json["cards"].map((x) => CardItem.fromJson(x))),
        healthScores: List<ReportItem>.from(
            json["healthScores"].map((x) => ReportItem.fromJson(x))),
        functionalScores: List<ReportItem>.from(
            json["functionalScores"].map((x) => ReportItem.fromJson(x))),
        containingBacteria: List<ProbioticBacterium>.from(
            json["containingBacteria"]
                .map((x) => ProbioticBacterium.fromJson(x))),
        additionalReport: AdditionalReport.fromJson(json["additionalReport"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "cards": List<dynamic>.from(cards.map((x) => x.toJson())),
        "healthScores": List<dynamic>.from(healthScores.map((x) => x.toJson())),
        "functionalScores":
            List<dynamic>.from(functionalScores.map((x) => x.toJson())),
        "containingBacteria":
            List<dynamic>.from(containingBacteria.map((x) => x.toJson())),
        "additionalReport": additionalReport.toJson(),
      };
}

class AdditionalReport {
  AdditionalReport(
      {required this.id,
      required this.reportId,
      required this.topBacteriaList,
      required this.topPathwaysList,
      required this.probioticFoodRecommendations,
      required this.scoreSummaryText});

  int? id;
  int? reportId;
  String? topBacteriaList;
  String? topPathwaysList;
  String? probioticFoodRecommendations;
  String? scoreSummaryText;

  factory AdditionalReport.fromJson(Map<String, dynamic> json) =>
      AdditionalReport(
        id: json["id"],
        reportId: json["report_id"],
        topBacteriaList: json["top_bacteria_list"],
        topPathwaysList: json["top_pathways_list"],
        probioticFoodRecommendations: json["probiotic_food_recommendations"],
        scoreSummaryText: json["score_summary_text"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "report_id": reportId,
        "top_bacteria_list": topBacteriaList,
        "top_pathways_list": topPathwaysList,
        "probiotic_food_recommendations": probioticFoodRecommendations,
        "score_summary_text": scoreSummaryText,
      };
}

class CardItem {
  CardItem({
    required this.id,
    required this.reportId,
    required this.name,
    required this.position,
    required this.noRange,
    required this.minValue,
    required this.maxValue,
    required this.threshold,
    required this.firstLabel,
    required this.thirdLabel,
    required this.isVisible,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.tableName,
    required this.group,
    required this.lowMax,
    required this.averageMax,
    required this.secondLabel,
    required this.lowPopText,
    required this.avgPopText,
    required this.highPopText,
  });

  int id;
  int reportId;
  String? name;
  num? position;
  num? noRange;
  num? minValue;
  num? maxValue;
  num? threshold;
  String? firstLabel;
  String? thirdLabel;
  bool? isVisible;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? tableName;
  String? group;
  num? lowMax;
  num? averageMax;
  String? secondLabel;
  String? lowPopText;
  String? avgPopText;
  String? highPopText;

  factory CardItem.fromJson(Map<String, dynamic> json) => CardItem(
        id: json["id"],
        reportId: json["report_id"],
        name: json["name"],
        position: json["position"],
        noRange: json["no_range"],
        minValue: json["min_value"],
        maxValue: json["max_value"],
        threshold: json["threshold"],
        firstLabel: json["first_label"],
        thirdLabel: json["third_label"],
        isVisible: json["is_visible"],
        description: json["description"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        tableName: json["table_name"],
        group: json["group"],
        lowMax: json["low_max"],
        averageMax: json["average_max"],
        secondLabel: json["second_label"],
        lowPopText: json["low_pop_text"],
        avgPopText: json["avg_pop_text"],
        highPopText: json["high_pop_text"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "report_id": reportId,
        "name": name,
        "position": position,
        "no_range": noRange,
        "min_value": minValue,
        "max_value": maxValue,
        "threshold": threshold,
        "first_label": firstLabel,
        "third_label": thirdLabel,
        "is_visible": isVisible,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "table_name": tableName,
        "group": group,
        "low_max": lowMax,
        "average_max": averageMax,
        "second_label": secondLabel,
        "low_pop_text": lowPopText,
        "avg_pop_text": avgPopText,
        "high_pop_text": highPopText,
      };
}
