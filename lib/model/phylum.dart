import 'dart:convert';

PhylumListResponse phylumListResponseFromJson(String str) =>
    PhylumListResponse.fromJson(json.decode(str));

String phylumListResponseToJson(PhylumListResponse data) =>
    json.encode(data.toJson());

class PhylumListResponse {
  bool? success;
  List<Phylum> data;

  PhylumListResponse({this.success, required this.data});

  factory PhylumListResponse.fromJson(Map<String, dynamic> json) =>
      PhylumListResponse(
        success: json["success"],
        data: List<Phylum>.from(json["data"].map((x) => Phylum.fromJson(x))),
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['data'] = this.data.map((v) => v.toJson()).toList();
    return data;
  }
}

class Phylum {
  int? id;
  String? name;
  String? group;
  int? score;
  int? minValue;
  int? maxValue;
  int? lowMax;
  List<Genera>? genera;
  int? averageMax;
  int? populationMean;
  String? description;
  bool? isVisible;
  String? createdAt;
  String? updatedAt;

  Phylum(
      {this.id,
      this.name,
      this.group,
      this.score,
      this.minValue,
      this.maxValue,
      this.lowMax,
      this.genera,
      this.averageMax,
      this.populationMean,
      this.description,
      this.isVisible,
      this.createdAt,
      this.updatedAt});

  Phylum.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    group = json['group'];
    score = json['score'];
    minValue = json['min_value'];
    maxValue = json['max_value'];
    lowMax = json['low_max'];
    if (json['genera'] != null) {
      genera = <Genera>[];
      json['genera'].forEach((v) {
        genera!.add(Genera.fromJson(v));
      });
    }
    averageMax = json['average_max'];
    populationMean = json['population_mean'];
    description = json['description'];
    isVisible = json['is_visible'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['group'] = group;
    data['score'] = score;
    data['min_value'] = minValue;
    data['max_value'] = maxValue;
    data['low_max'] = lowMax;
    if (genera != null) {
      data['genera'] = genera!.map((v) => v.toJson()).toList();
    }
    data['average_max'] = averageMax;
    data['population_mean'] = populationMean;
    data['description'] = description;
    data['is_visible'] = isVisible;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Genera {
  int? id;
  String? name;
  String? description;
  String? createdAt;
  String? updatedAt;

  Genera(
      {this.id, this.name, this.description, this.createdAt, this.updatedAt});

  Genera.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
