import 'dart:convert';

import 'package:genofax_flutter/model/question_item.dart';

QuestionModuleResponse questionModuleResponseFromJson(String str) => QuestionModuleResponse.fromJson(json.decode(str));

String questionModuleResponseToJson(QuestionModuleResponse data) => json.encode(data.toJson());

class QuestionModuleResponse {
  QuestionModuleResponse({
    required this.success,
    required this.data,
  });

  bool success;
  QuestionModuleData data;

  factory QuestionModuleResponse.fromJson(Map<String, dynamic> json) => QuestionModuleResponse(
        success: json["success"],
        data: QuestionModuleData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
      };
}

class QuestionModuleData {
  QuestionModuleData({required this.modules, required this.followupModules});

  List<QuestionModuleItem> modules;
  List<QuestionModuleItem> followupModules;

  factory QuestionModuleData.fromJson(Map<String, dynamic> json) => QuestionModuleData(
        modules: List<QuestionModuleItem>.from(json["modules"].map((x) => QuestionModuleItem.fromJson(x))),
        followupModules:
            List<QuestionModuleItem>.from(json["followupModules"].map((x) => QuestionModuleItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "modules": List<dynamic>.from(modules.map((x) => x.toJson())),
        "followupModules": List<dynamic>.from(followupModules.map((x) => x.toJson())),
      };
}

class QuestionModuleItem {
  QuestionModuleItem({
    required this.id,
    required this.name,
    required this.details,
    required this.shortDetails,
    required this.followup,
    required this.is_answered,
    required this.createdAt,
    required this.updatedAt,
    required this.questionsCount,
  });

  int id;
  String name;
  String details;
  String shortDetails;
  bool followup;
  bool is_answered;
  DateTime? createdAt;
  DateTime? updatedAt;
  int questionsCount;

  factory QuestionModuleItem.fromJson(Map<String, dynamic> json) => QuestionModuleItem(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        details: json["details"] ?? "",
        shortDetails: json["short_details"] ?? "",
        followup: json["followup"] ?? false,
        is_answered: json["is_answered"] ?? false,
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        questionsCount: json["question_count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "details": details,
        "short_details": shortDetails,
        "is_answered": is_answered,
        "followup": followup,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "question_count": questionsCount,
      };
}
