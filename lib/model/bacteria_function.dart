import 'dart:convert';

BacteriaFunctionResponse bacterialFunctionResponseFromJson(String str) => BacteriaFunctionResponse.fromJson(json.decode(str));

String bacterialFunctionResponseToJson(BacteriaFunctionResponse data) => json.encode(data.toJson());

class BacteriaFunctionResponse {
  BacteriaFunctionResponse({
    required this.success,
    required this.healthReport,
    required this.phylumScore,
  });

  late final bool success;
  late final HealthReport healthReport;
  late final List<BacteriaFunction> phylumScore;

  BacteriaFunctionResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    healthReport = HealthReport.fromJson(json['healthReport']);
    phylumScore = List.from(json['phylumScore']).map((e) => BacteriaFunction.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['success'] = success;
    data['healthReport'] = healthReport.toJson();
    data['phylumScore'] = phylumScore.map((e) => e.toJson()).toList();
    return data;
  }
}

class HealthReport {
  HealthReport({
    required this.id,
    required this.kitId,
    required this.individualId,
    required this.topBacteriaList,
    required this.topPathwaysList,
    required this.scoreSummaryText,
    required this.premiumStatus,
    required this.highGenusStatus,
    required this.lowGenusStatus,
    required this.highPhylumStatus,
    required this.lowPhylumStatus,
    required this.version,
    required this.isVisible,
    required this.createdAt,
    required this.updatedAt,
  });

  late final int id;
  late final int kitId;
  late final int individualId;
  late final String topBacteriaList;
  late final String topPathwaysList;
  late final String scoreSummaryText;
  late final String premiumStatus;
  late final String highGenusStatus;
  late final String lowGenusStatus;
  late final String highPhylumStatus;
  late final String lowPhylumStatus;
  late final String version;
  late final bool isVisible;
  late final String createdAt;
  late final String updatedAt;

  HealthReport.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    kitId = json['kit_id'];
    individualId = json['individual_id'];
    topBacteriaList = json['top_bacteria_list'];
    topPathwaysList = json['top_pathways_list'];
    scoreSummaryText = json['score_summary_text'];
    premiumStatus = json['premium_status'];
    highGenusStatus = json['high_genus_status'];
    lowGenusStatus = json['low_genus_status'];
    highPhylumStatus = json['high_phylum_status'];
    lowPhylumStatus = json['low_phylum_status'];
    version = json['version'];
    isVisible = json['is_visible'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['kit_id'] = kitId;
    data['individual_id'] = individualId;
    data['top_bacteria_list'] = topBacteriaList;
    data['top_pathways_list'] = topPathwaysList;
    data['score_summary_text'] = scoreSummaryText;
    data['premium_status'] = premiumStatus;
    data['high_genus_status'] = highGenusStatus;
    data['low_genus_status'] = lowGenusStatus;
    data['high_phylum_status'] = highPhylumStatus;
    data['low_phylum_status'] = lowPhylumStatus;
    data['version'] = version;
    data['is_visible'] = isVisible;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class BacteriaFunction {
  BacteriaFunction({
    required this.id,
    required this.reportId,
    required this.phylumId,
    required this.name,
    required this.group,
    required this.score,
    required this.minValue,
    required this.maxValue,
    required this.lowMax,
    required this.averageMax,
    required this.populationMean,
    required this.isVisible,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  late final int id;
  late final int reportId;
  late final int phylumId;
  late final String name;
  late final String group;
  late final int score;
  late final int minValue;
  late final int maxValue;
  late final int lowMax;
  late final int averageMax;
  late final int populationMean;
  late final bool isVisible;
  late final String description;
  late final String createdAt;
  late final String updatedAt;

  BacteriaFunction.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reportId = json['report_id'];
    phylumId = json['phylum_id'];
    name = json['name'];
    group = json['group'];
    score = json['score'];
    minValue = json['min_value'];
    maxValue = json['max_value'];
    lowMax = json['low_max'];
    averageMax = json['average_max'];
    populationMean = json['population_mean'];
    isVisible = json['is_visible'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['report_id'] = reportId;
    data['phylum_id'] = phylumId;
    data['name'] = name;
    data['group'] = group;
    data['score'] = score;
    data['min_value'] = minValue;
    data['max_value'] = maxValue;
    data['low_max'] = lowMax;
    data['average_max'] = averageMax;
    data['population_mean'] = populationMean;
    data['is_visible'] = isVisible;
    data['description'] = description;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
