import 'dart:convert';

BacteriaFunctionResponse bacterialFunctionResponseFromJson(String str) => BacteriaFunctionResponse.fromJson(json.decode(str));

String bacterialFunctionResponseToJson(BacteriaFunctionResponse data) => json.encode(data.toJson());

class BacteriaFunctionResponse {
  bool? success;
  List<BacteriaFunction>? data;

  BacteriaFunctionResponse({this.success, this.data});

  BacteriaFunctionResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <BacteriaFunction>[];
      json['data'].forEach((v) {
        data!.add(BacteriaFunction.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BacteriaFunction {
  int? id;
  int? reportId;
  int? phylumId;
  String? name;
  String? group;
  int? score;
  int? minValue;
  int? maxValue;
  int? lowMax;
  int? averageMax;
  int? populationMean;
  bool? isVisible;
  String? description;
  String? createdAt;
  String? updatedAt;

  BacteriaFunction(
      {this.id,
      this.reportId,
      this.phylumId,
      this.name,
      this.group,
      this.score,
      this.minValue,
      this.maxValue,
      this.lowMax,
      this.averageMax,
      this.populationMean,
      this.isVisible,
      this.description,
      this.createdAt,
      this.updatedAt});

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
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
