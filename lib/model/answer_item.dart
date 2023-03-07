import 'dart:convert';

AnswerListResponse answerListResponseFromJson(String str) =>
    AnswerListResponse.fromJson(json.decode(str));

String answerListResponseToJson(AnswerListResponse data) =>
    json.encode(data.toJson());

class AnswerListResponse {
  AnswerListResponse({
    required this.answers,
  });

  List<AnswerItem> answers;

  factory AnswerListResponse.fromJson(Map<String, dynamic> json) =>
      AnswerListResponse(
        answers:
            List<AnswerItem>.from(json["answers"].map((x) => AnswerItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "answers": List<dynamic>.from(answers.map((x) => x.toJson())),
      };
}

class AnswerItem {
  AnswerItem({
    required this.answer,
    required this.questionId,
  });

  String answer;
  int questionId;

  factory AnswerItem.fromJson(Map<String, dynamic> json) => AnswerItem(
        answer: json["answer"],
        questionId: json["question_id"],
      );

  Map<String, dynamic> toJson() => {
        "answer": answer,
        "question_id": questionId,
      };
}
