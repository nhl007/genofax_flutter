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
    required this.createdAt,
    required this.updatedAt,
    required this.questionsCount,
  });

  int id;
  String name;
  DateTime? createdAt;
  DateTime? updatedAt;
  int questionsCount;

  factory QuestionModuleItem.fromJson(Map<String, dynamic> json) =>
      QuestionModuleItem(
        id: json["id"],
        name: json["name"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        questionsCount: json["questions_count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "questions_count": questionsCount,
      };
}
