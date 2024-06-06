import 'dart:convert';

ReportListResponse reportListResponseFromJson(String str) =>
    ReportListResponse.fromJson(json.decode(str));

String reportListResponseToJson(ReportListResponse data) =>
    json.encode(data.toJson());

class ReportListResponse {
  ReportListResponse({
    required this.success,
    required this.healthScores,
    required this.functionalScores,
    required this.foodAndNutrition,
  });

  bool success;
  List<ReportItem> healthScores;
  List<ReportItem> functionalScores;
  List<FoodAndNutrition> foodAndNutrition;

  factory ReportListResponse.fromJson(Map<String, dynamic> json) =>
      ReportListResponse(
        success: json["success"],
        healthScores: List<ReportItem>.from(
            json["healthScores"].map((x) => ReportItem.fromJson(x))),
        functionalScores: List<ReportItem>.from(
            json["functionalScores"].map((x) => ReportItem.fromJson(x))),
        foodAndNutrition: List<FoodAndNutrition>.from(
            json["foodAndNutrition"].map((x) => FoodAndNutrition.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "healthScores": List<dynamic>.from(healthScores.map((x) => x.toJson())),
        "functionalScores":
            List<dynamic>.from(healthScores.map((x) => x.toJson())),
        "foodAndNutrition":
            List<dynamic>.from(foodAndNutrition.map((x) => x.toJson())),
      };
}

class ReportItem {
  ReportItem({
    this.id,
    this.reportId,
    this.name,
    this.group,
    this.position,
    this.noRange,
    this.minValue,
    this.maxValue,
    this.lowMax,
    this.averageMax,
    this.firstLabel,
    this.secondLabel,
    this.thirdLabel,
    this.lowPopText,
    this.avgPopText,
    this.highPopText,
    this.insights,
    this.isVisible,
    this.isReversed,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.tableName,
    this.footer,
    this.interpretation,
  });

  int? id;
  int? reportId;
  String? name;
  String? group;
  num? position;
  num? noRange;
  num? minValue;
  num? maxValue;
  num? lowMax;
  num? averageMax;
  String? firstLabel;
  String? secondLabel;
  String? thirdLabel;
  String? lowPopText;
  String? avgPopText;
  String? highPopText;
  String? insights;
  bool? isVisible;
  bool? isReversed;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? tableName;
  String? footer;
  String? interpretation;

  factory ReportItem.fromJson(Map<String, dynamic> json) => ReportItem(
        id: json["id"],
        reportId: json["report_id"],
        name: json["name"],
        group: json["group"] ?? "",
        position: json["position"] ?? 0,
        noRange: json["no_range"],
        minValue: json["min_value"],
        maxValue: json["max_value"],
        lowMax: json["low_max"] ?? 0,
        averageMax: json["average_max"] ?? 0,
        firstLabel: json["first_label"],
        secondLabel: json["second_label"],
        thirdLabel: json["third_label"],
        lowPopText: json["low_pop_text"],
        avgPopText: json["avg_pop_text"],
        highPopText: json["high_pop_text"],
        insights: json["insights"],
        isVisible: json["is_visible"],
        isReversed: json["is_reversed"],
        description: json["description"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        tableName: json["table_name"],
        footer: json["footer"],
        interpretation: json["interpretation"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "report_id": reportId,
        "name": name,
        "group": group,
        "position": position,
        "no_range": noRange,
        "min_value": minValue,
        "max_value": maxValue,
        "low_max": lowMax,
        "average_max": averageMax,
        "first_label": firstLabel,
        "second_label": secondLabel,
        "third_label": thirdLabel,
        "low_pop_text": lowPopText,
        "avg_pop_text": avgPopText,
        "high_pop_text": highPopText,
        "insights": insights,
        "is_reversed": isReversed,
        "is_visible": isVisible,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "table_name": tableName,
        "footer": footer,
        "interpretation": interpretation,
      };
}

class FoodAndNutrition {
  FoodAndNutrition({
    required this.id,
    required this.reportId,
    required this.name,
    required this.noRange,
    required this.isVisible,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.scores,
    required this.tableName,
  });

  int id;
  int reportId;
  String name;
  int noRange;
  bool isVisible;
  String description;
  DateTime createdAt;
  DateTime updatedAt;
  List<Score> scores;
  String tableName;

  factory FoodAndNutrition.fromJson(Map<String, dynamic> json) =>
      FoodAndNutrition(
        id: json["id"],
        reportId: json["report_id"],
        name: json["name"],
        noRange: json["no_range"],
        isVisible: json["is_visible"],
        description: json["description"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        scores: List<Score>.from(json["scores"].map((x) => Score.fromJson(x))),
        tableName: json["table_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "report_id": reportId,
        "name": name,
        "no_range": noRange,
        "is_visible": isVisible,
        "description": description,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "scores": List<dynamic>.from(scores.map((x) => x.toJson())),
        "table_name": tableName,
      };
}

class Score {
  Score({
    required this.name,
    required this.desc,
    required this.min,
    required this.max,
    required this.position,
  });

  String name;
  String desc;
  int min;
  int max;
  int position;

  factory Score.fromJson(Map<String, dynamic> json) => Score(
        name: json["name"],
        desc: json["desc"],
        min: json["min"],
        max: json["max"],
        position: json["position"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "desc": desc,
        "min": min,
        "max": max,
        "position": position,
      };
}
