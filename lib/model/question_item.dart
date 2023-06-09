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
    required this.maxSelect,
    this.createdAt,
    this.updatedAt,
    required this.options,
    this.answer,
    this.document,
  });

  int id;
  int moduleId;
  bool isOptional;
  bool hasCopyright;
  String title;
  String type;
  int? maxSelect;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Option> options;
  Answer? answer;
  Document? document;

  factory QuestionItem.fromJson(Map<String, dynamic> json) => QuestionItem(
        id: json["id"],
        moduleId: json["module_id"],
        title: json["title"],
        isOptional: json["is_optional"],
        hasCopyright: json["has_copyright"],
        type: json["type"],
        maxSelect: json["max_select"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        options:
            List<Option>.from(json["options"].map((x) => Option.fromJson(x))),
        answer: json["answer"] == null ? null : Answer.fromJson(json["answer"]),
        document: json["document"] == null
            ? null
            : Document.fromJson(json["document"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "module_id": moduleId,
        "title": title,
        "is_optional": isOptional,
        "has_copyright": hasCopyright,
        "type": type,
        "max_select": maxSelect,
        "created_at": createdAt ?? createdAt?.toIso8601String(),
        "updated_at": updatedAt ?? updatedAt?.toIso8601String(),
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
        "answer": answer!.toJson(),
        "document": document!.toJson(),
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
        value: json["value"],
        nextQuestionId: json["next_question_id"],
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
        "value": value,
        "next_question_id": nextQuestionId,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Answer {
  Answer({
    this.id,
    this.kitId,
    this.individualId,
    this.questionId,
    required this.answer,
  });

  int? id;
  int? kitId;
  int? individualId;
  int? questionId;
  String answer;

  factory Answer.fromJson(Map<String, dynamic> json) => Answer(
        id: json["id"],
        kitId: json["kit_id"],
        individualId: json["individual_id"],
        questionId: json["question_id"],
        answer: json["answer"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "kit_id": questionId,
        "individual_id": individualId,
        "question_id": questionId,
        "answer": answer,
      };
}

class Document {
  Document({
    this.id,
    this.path,
    this.source_path,
    this.note,
  });

  int? id;
  String? path;
  String? source_path;
  String? note;

  factory Document.fromJson(Map<String, dynamic> json) => Document(
        id: json["id"],
        path: json["path"],
        source_path: json["source_path"],
        note: json["note"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "path": path,
        "source_path": source_path,
        "note": note,
      };
}
