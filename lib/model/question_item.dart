import 'dart:convert';

QuestionListResponse questionListResponseFromJson(String str) =>
    QuestionListResponse.fromJson(json.decode(str));

String questionListResponseToJson(QuestionListResponse data) =>
    json.encode(data.toJson());

class QuestionListResponse {
  QuestionListResponse({
    required this.success,
    required this.data,
    required this.module,
  });

  bool success;
  List<QuestionItem> data;
  String module;

  factory QuestionListResponse.fromJson(Map<String, dynamic> json) =>
      QuestionListResponse(
        success: json["success"],
        data: List<QuestionItem>.from(
            json["data"].map((x) => QuestionItem.fromJson(x))),
        module: json["module"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "module": module,
      };
}

class QuestionItem {
  QuestionItem({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.isOptional,
    required this.hasCopyright,
    required this.type,
    this.createdAt,
    this.updatedAt,
    required this.options,
  });

  int id;
  int moduleId;
  bool isOptional;
  bool hasCopyright;
  String title;
  String type;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Option> options;

  factory QuestionItem.fromJson(Map<String, dynamic> json) => QuestionItem(
        id: json["id"],
        moduleId: json["module_id"],
        title: json["title"],
        isOptional: json["is_optional"],
        hasCopyright: json["has_copyright"],
        type: json["type"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        options:
            List<Option>.from(json["options"].map((x) => Option.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "module_id": moduleId,
        "title": title,
        "is_optional": isOptional,
        "has_copyright": hasCopyright,
        "type": type,
        "created_at": createdAt ?? createdAt?.toIso8601String(),
        "updated_at": updatedAt ?? updatedAt?.toIso8601String(),
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
      };
}

class Option {
  Option({
    this.id,
    this.questionId,
    this.title,
    this.value,
    this.nextQuestionId,
    this.createdAt,
    this.updatedAt,
  });

  int? id;
  int? questionId;
  String? title;
  String? value;
  int? nextQuestionId;
  DateTime? createdAt;
  DateTime? updatedAt;

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        id: json["id"],
        questionId: json["question_id"],
        title: json["title"],
        value: json["value"] == null ? null : json["value"],
        nextQuestionId:
            json["next_question_id"] == null ? null : json["next_question_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "question_id": questionId,
        "title": title,
        "value": value == null ? null : value,
        "next_question_id": nextQuestionId == null ? null : nextQuestionId,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
