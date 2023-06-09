import 'dart:convert';

NutritionPageResponse nutritionPageResponseFromJson(String str) =>
    NutritionPageResponse.fromJson(json.decode(str));

String nutritionPageResponseToJson(NutritionPageResponse data) =>
    json.encode(data.toJson());

class NutritionPageResponse {
  NutritionPageResponse({
    required this.success,
    required this.supplements,
    required this.probioticBacteria,
    required this.foods,
  });

  bool success;
  List<Supplement> supplements;
  List<ProbioticBacterium> probioticBacteria;
  List<Food> foods;

  factory NutritionPageResponse.fromJson(Map<String, dynamic> json) =>
      NutritionPageResponse(
        success: json["success"],
        supplements: List<Supplement>.from(
            json["supplements"].map((x) => Supplement.fromJson(x))),
        probioticBacteria: List<ProbioticBacterium>.from(
            json["probioticBacteria"]
                .map((x) => ProbioticBacterium.fromJson(x))),
        foods: List<Food>.from(json["foods"].map((x) => Food.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "supplements": List<dynamic>.from(supplements.map((x) => x.toJson())),
        "probioticBacteria":
            List<dynamic>.from(probioticBacteria.map((x) => x.toJson())),
        "foods": List<dynamic>.from(foods.map((x) => x.toJson())),
      };
}

FoodListResponse foodListResponseFromJson(String str) =>
    FoodListResponse.fromJson(json.decode(str));

String foodListResponseToJson(FoodListResponse data) =>
    json.encode(data.toJson());

class FoodListResponse {
  FoodListResponse({
    required this.success,
    required this.foods,
  });

  bool success;
  List<Food> foods;

  factory FoodListResponse.fromJson(Map<String, dynamic> json) =>
      FoodListResponse(
        success: json["success"],
        foods: List<Food>.from(json["data"].map((x) => Food.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(foods.map((x) => x.toJson())),
      };
}

BacteriaListResponse bacteriaListResponseFromJson(String str) =>
    BacteriaListResponse.fromJson(json.decode(str));

String bacteriaListResponseToJson(BacteriaListResponse data) =>
    json.encode(data.toJson());

class BacteriaListResponse {
  BacteriaListResponse({
    required this.success,
    required this.bacteriaList,
  });

  bool success;
  List<ProbioticBacterium> bacteriaList;

  factory BacteriaListResponse.fromJson(Map<String, dynamic> json) =>
      BacteriaListResponse(
        success: json["success"],
        bacteriaList: List<ProbioticBacterium>.from(
            json["data"].map((x) => ProbioticBacterium.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(bacteriaList.map((x) => x.toJson())),
      };
}

SupplementListResponse supplementListResponseFromJson(String str) =>
    SupplementListResponse.fromJson(json.decode(str));

String supplementListResponseToJson(SupplementListResponse data) =>
    json.encode(data.toJson());

class SupplementListResponse {
  SupplementListResponse({
    required this.success,
    required this.supplementList,
  });

  bool success;
  List<Supplement> supplementList;

  factory SupplementListResponse.fromJson(Map<String, dynamic> json) =>
      SupplementListResponse(
        success: json["success"],
        supplementList:
            List<Supplement>.from(json["data"].map((x) => Food.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(supplementList.map((x) => x.toJson())),
      };
}

class Food {
  Food(
      {required this.name,
      required this.imageUrl,
      required this.description,
      required this.reference});

  String name;
  String imageUrl;
  String description;
  String reference;

  factory Food.fromJson(Map<String, dynamic> json) => Food(
        name: json["name"] ?? "",
        imageUrl: json["image_url"] ?? "",
        description: json["description"] ?? "",
        reference: json["reference"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image_url": imageUrl,
        "description": description,
        "reference": reference,
      };
}

class ProbioticBacterium {
  ProbioticBacterium({
    required this.id,
    required this.result,
    required this.name,
    required this.function,
    required this.foods,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;
  String result;
  String name;
  String function;
  String? foods;
  DateTime createdAt;
  DateTime updatedAt;

  factory ProbioticBacterium.fromJson(Map<String, dynamic> json) =>
      ProbioticBacterium(
        id: json["id"],
        result: json["result"],
        name: json["name"],
        function: json["function"],
        foods: json["foods"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "result": result,
        "name": name,
        "function": function,
        "foods": foods,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Supplement {
  Supplement({
    required this.id,
    required this.name,
    required this.capsule_count,
    required this.benefits,
    required this.descriptions,
  });

  int id;
  String name;
  String capsule_count;
  String benefits;
  String descriptions;

  factory Supplement.fromJson(Map<String, dynamic> json) => Supplement(
        id: json["id"],
        name: json["name"],
        capsule_count: json["capsule_count"],
        benefits: json["benefits"],
        descriptions: json["descriptions"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "capsule_count": capsule_count,
        "benefits": benefits,
        "descriptions": descriptions,
      };
}
