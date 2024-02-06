import 'dart:convert';

KitListResponse kitListResponseFromJson(String str) => KitListResponse.fromJson(json.decode(str));

KitStatusListResponse kitStatusListResponseFromJson(String str) => KitStatusListResponse.fromJson(json.decode(str));

String kitListResponseToJson(KitListResponse data) => json.encode(data.toJson());

class KitListResponse {
  KitListResponse({
    required this.success,
    required this.data,
  });

  bool success;
  List<KitInfo> data;

  factory KitListResponse.fromJson(Map<String, dynamic> json) => KitListResponse(
        success: json["success"],
        data: List<KitInfo>.from(json["data"].map((x) => KitInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class KitStatusListResponse {
  KitStatusListResponse({
    required this.success,
    required this.myKits,
    required this.otherKits,
  });

  bool success;
  List<KitInfo>? myKits;
  List<KitInfo>? otherKits;

  factory KitStatusListResponse.fromJson(Map<String, dynamic> json) => KitStatusListResponse(
        success: json["success"],
        myKits: json["my_kits"] == null ? null : List<KitInfo>.from(json["my_kits"].map((x) => KitInfo.fromJson(x))),
        otherKits: json["other_kits"] == null ? null : List<KitInfo>.from(json["other_kits"].map((x) => KitInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "my_kits": myKits == null ? null : List<dynamic>.from(myKits!.map((x) => x.toJson())),
        "other_kits": otherKits == null ? null : List<dynamic>.from(otherKits!.map((x) => x.toJson())),
      };
}

class KitInfo {
  KitInfo({
    required this.id,
    required this.code,
    required this.status,
    required this.progress,
    required this.progressMessage,
    required this.productType,
    required this.individual,
    required this.orderPlacedAt,
    required this.sentToPartnerAt,
    required this.partnerReceivedAt,
    required this.userRegisteredAt,
    required this.sampleReceivedAt,
    required this.labProcessedAt,
    required this.resultSentAt,
    required this.resultAnalysedAt,
    required this.resultPublishedAt,
    required this.isQuestionnaireCompleted,
    required this.completingMessage,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;
  String code;
  String? status;
  String progress;
  String progressMessage;
  ProductType productType;
  Individual individual;
  DateTime? orderPlacedAt;
  DateTime? sentToPartnerAt;
  DateTime? partnerReceivedAt;
  DateTime? userRegisteredAt;
  DateTime? sampleReceivedAt;
  DateTime? labProcessedAt;
  DateTime? resultSentAt;
  DateTime? resultAnalysedAt;
  DateTime? resultPublishedAt;
  bool isQuestionnaireCompleted;
  String? completingMessage;
  DateTime createdAt;
  DateTime updatedAt;

  factory KitInfo.fromJson(Map<String, dynamic> json) => KitInfo(
        id: json["id"],
        code: json["code"],
        status: json["status"],
        progress: json["progress"],
        progressMessage: json["progress_message"],
        productType: ProductType.fromJson(json["product_type"]),
        individual: Individual.fromJson(json["individual"]),
        orderPlacedAt: json["order_placed_at"] == null ? null : DateTime.parse(json["order_placed_at"]),
        sentToPartnerAt: json["sent_partner_at"] == null ? null : DateTime.parse(json["sent_partner_at"]),
        partnerReceivedAt: json["partner_received_at"] == null ? null : DateTime.parse(json["partner_received_at"]),
        userRegisteredAt: json["user_registered_at"] == null ? null : DateTime.parse(json["user_registered_at"]),
        sampleReceivedAt: json["sample_received_at"] == null ? null : DateTime.parse(json["sample_received_at"]),
        labProcessedAt: json["lab_processed_at"] == null ? null : DateTime.parse(json["lab_processed_at"]),
        resultSentAt: json["result_sent_at"] == null ? null : DateTime.parse(json["result_sent_at"]),
        resultAnalysedAt: json["result_analysed_at"] == null ? null : DateTime.parse(json["result_analysed_at"]),
        resultPublishedAt: json["result_published_at"] == null ? null : DateTime.parse(json["result_published_at"]),
        isQuestionnaireCompleted: json["is_questionnaires_completed"],
        completingMessage: json["completing_message"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
        "status": status,
        "progress": progress,
        "progress_message": progressMessage,
        "product_type": productType.toJson(),
        "individual": individual.toJson(),
        "order_placed_at": orderPlacedAt?.toIso8601String(),
        "sent_partner_at": sentToPartnerAt?.toIso8601String(),
        "partner_received_at": partnerReceivedAt?.toIso8601String(),
        "user_registered_at": userRegisteredAt?.toIso8601String(),
        "sample_received_at": sampleReceivedAt?.toIso8601String(),
        "lab_processed_at": labProcessedAt?.toIso8601String(),
        "result_sent_at": resultSentAt?.toIso8601String(),
        "result_analysed_at": resultAnalysedAt?.toIso8601String(),
        "result_published_at": resultPublishedAt?.toIso8601String(),
        "is_questionnaires_completed": isQuestionnaireCompleted,
        "completing_message": completingMessage,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class ProductType {
  ProductType({
    required this.id,
    required this.name,
    required this.sampleSource,
  });

  int id;
  String name;
  String sampleSource;

  factory ProductType.fromJson(Map<String, dynamic> json) => ProductType(
        id: json["id"],
        name: json["name"],
        sampleSource: json["sample_source"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "sample_source": sampleSource,
      };
}

IndividualListResponse individualListResponseFromJson(String str) => IndividualListResponse.fromJson(json.decode(str));

class IndividualListResponse {
  IndividualListResponse({
    required this.success,
    required this.data,
  });

  bool success;
  List<Individual> data;

  factory IndividualListResponse.fromJson(Map<String, dynamic> json) => IndividualListResponse(
        success: json["success"],
        data: List<Individual>.from(json["data"].map((x) => Individual.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Individual {
  int id;
  String name;
  String relation;

  Individual({required this.id, required this.name, required this.relation});

  factory Individual.fromJson(Map<String, dynamic> json) => Individual(
        id: json["id"],
        name: json["name"],
        relation: json["relation"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "relation": relation,
      };
}
