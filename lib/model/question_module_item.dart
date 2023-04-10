import 'dart:convert';

QuestionModuleResponse questionModuleResponseFromJson(String str) =>
    QuestionModuleResponse.fromJson(json.decode(str));

String questionModuleResponseToJson(QuestionModuleResponse data) =>
    json.encode(data.toJson());

class QuestionModuleResponse {
  QuestionModuleResponse({
    required this.success,
    required this.data,
  });

  bool success;
  List<QuestionModuleItem> data;

  factory QuestionModuleResponse.fromJson(Map<String, dynamic> json) =>
      QuestionModuleResponse(
        success: json["success"],
        data: List<QuestionModuleItem>.from(
            json["data"].map((x) => QuestionModuleItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class QuestionModuleItem {
  QuestionModuleItem({
    required this.id,
    required this.name,
    required this.details,
    required this.followup,
    required this.is_answered,
    required this.createdAt,
    required this.updatedAt,
    required this.questionsCount,
  });

  int id;
  String name;
  String details;
  bool followup;
  bool is_answered;
  DateTime? createdAt;
  DateTime? updatedAt;
  int questionsCount;

  factory QuestionModuleItem.fromJson(Map<String, dynamic> json) =>
      QuestionModuleItem(
        id: json["id"],
        name: json["name"],
        details: json["details"],
        followup: json["followup"],
        is_answered: json["is_answered"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        questionsCount: json["question_count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "details": details,
        "is_answered": is_answered,
        "followup": followup,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "question_count": questionsCount,
      };
}
