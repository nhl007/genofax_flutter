import 'dart:convert';

FaqListResponse faqListResponseFromJson(String str) =>
    FaqListResponse.fromJson(json.decode(str));

String faqListResponseToJson(FaqListResponse data) =>
    json.encode(data.toJson());

class FaqListResponse {
  bool? success;
  List<FaqItem> data;

  FaqListResponse({this.success, required this.data});

  factory FaqListResponse.fromJson(Map<String, dynamic> json) =>
      FaqListResponse(
        success: json["success"],
        data: List<FaqItem>.from(json["data"].map((x) => FaqItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class FaqItem {
  int id;
  String title;
  String details;
  String category;

  FaqItem({
    required this.id,
    required this.title,
    required this.details,
    required this.category,
  });

  factory FaqItem.fromJson(Map<String, dynamic> json) => FaqItem(
        id: json["id"],
        title: json["title"],
        details: json["details"],
        category: json["category"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "details": details,
        "category": category,
      };
}
