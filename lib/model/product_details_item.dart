import 'dart:convert';

ProductDetailsResponse productDetailsResponseFromJson(String str) =>
    ProductDetailsResponse.fromJson(json.decode(str));

String productDetailsResponseToJson(ProductDetailsResponse data) =>
    json.encode(data.toJson());

class ProductDetailsResponse {
  ProductDetailsResponse({
    required this.product,
  });

  ProductDetails product;

  factory ProductDetailsResponse.fromJson(Map<String, dynamic> json) =>
      ProductDetailsResponse(
        product: ProductDetails.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "product": product.toJson(),
      };
}

class ProductDetails {
  ProductDetails({
    required this.title,
    required this.description,
    required this.descriptionHtml,
    required this.tags,
    required this.priceRange,
    required this.compareAtPriceRange,
    required this.images,
    required this.variants,
    required this.sellingPlanGroups,
    required this.updatedAt,
  });

  String title;
  String description;
  String descriptionHtml;
  List<String> tags;
  PriceRange priceRange;
  CompareAtPriceRange compareAtPriceRange;
  Images images;
  Variants variants;
  SellingPlanGroups sellingPlanGroups;
  DateTime updatedAt;

  factory ProductDetails.fromJson(Map<String, dynamic> json) => ProductDetails(
        title: json["title"],
        description: json["description"],
        descriptionHtml: json["descriptionHtml"],
        tags: List<String>.from(json["tags"].map((x) => x)),
        priceRange: PriceRange.fromJson(json["priceRange"]),
        compareAtPriceRange:
            CompareAtPriceRange.fromJson(json["compareAtPriceRange"]),
        images: Images.fromJson(json["images"]),
        variants: Variants.fromJson(json["variants"]),
        sellingPlanGroups:
            SellingPlanGroups.fromJson(json["sellingPlanGroups"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "description": description,
        "descriptionHtml": descriptionHtml,
        "tags": List<dynamic>.from(tags.map((x) => x)),
        "priceRange": priceRange.toJson(),
        "images": images.toJson(),
        "variants": variants.toJson(),
        "sellingPlanGroups": sellingPlanGroups.toJson(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}

class Images {
  Images({
    required this.edges,
  });

  List<ImagesEdge> edges;

  factory Images.fromJson(Map<String, dynamic> json) => Images(
        edges: List<ImagesEdge>.from(
            json["edges"].map((x) => ImagesEdge.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "edges": List<dynamic>.from(edges.map((x) => x.toJson())),
      };
}

class ImagesEdge {
  ImagesEdge({
    required this.node,
  });

  PurpleNode node;

  factory ImagesEdge.fromJson(Map<String, dynamic> json) => ImagesEdge(
        node: PurpleNode.fromJson(json["node"]),
      );

  Map<String, dynamic> toJson() => {
        "node": node.toJson(),
      };
}

class PurpleNode {
  PurpleNode({
    required this.originalSrc,
    this.altText,
  });

  String originalSrc;
  dynamic altText;

  factory PurpleNode.fromJson(Map<String, dynamic> json) => PurpleNode(
        originalSrc: json["originalSrc"],
        altText: json["altText"],
      );

  Map<String, dynamic> toJson() => {
        "originalSrc": originalSrc,
        "altText": altText,
      };
}

class PriceRange {
  PriceRange({
    required this.minVariantPrice,
  });

  MinVariantPrice minVariantPrice;

  factory PriceRange.fromJson(Map<String, dynamic> json) => PriceRange(
        minVariantPrice: MinVariantPrice.fromJson(json["minVariantPrice"]),
      );

  Map<String, dynamic> toJson() => {
        "minVariantPrice": minVariantPrice.toJson(),
      };
}

class CompareAtPriceRange {
  CompareAtPriceRange({
    required this.minVariantPrice,
  });

  MinVariantPrice minVariantPrice;

  factory CompareAtPriceRange.fromJson(Map<String, dynamic> json) =>
      CompareAtPriceRange(
        minVariantPrice: MinVariantPrice.fromJson(json["minVariantPrice"]),
      );

  Map<String, dynamic> toJson() => {
        "minVariantPrice": minVariantPrice.toJson(),
      };
}

class MinVariantPrice {
  MinVariantPrice({
    required this.amount,
    required this.currencyCode,
  });

  String amount;
  String currencyCode;

  factory MinVariantPrice.fromJson(Map<String, dynamic> json) =>
      MinVariantPrice(
        amount: json["amount"],
        currencyCode: json["currencyCode"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "currencyCode": currencyCode,
      };
}

class SellingPlanGroups {
  SellingPlanGroups({
    required this.edges,
  });

  List<SellingPlanGroupsEdge> edges;

  factory SellingPlanGroups.fromJson(Map<String, dynamic> json) =>
      SellingPlanGroups(
        edges: List<SellingPlanGroupsEdge>.from(
            json["edges"].map((x) => SellingPlanGroupsEdge.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "edges": List<dynamic>.from(edges.map((x) => x.toJson())),
      };
}

class SellingPlanGroupsEdge {
  SellingPlanGroupsEdge({
    required this.node,
  });

  FluffyNode node;

  factory SellingPlanGroupsEdge.fromJson(Map<String, dynamic> json) =>
      SellingPlanGroupsEdge(
        node: FluffyNode.fromJson(json["node"]),
      );

  Map<String, dynamic> toJson() => {
        "node": node.toJson(),
      };
}

class FluffyNode {
  FluffyNode({
    required this.name,
    required this.options,
    required this.sellingPlans,
  });

  String name;
  List<PurpleOption> options;
  SellingPlans sellingPlans;

  factory FluffyNode.fromJson(Map<String, dynamic> json) => FluffyNode(
        name: json["name"],
        options: List<PurpleOption>.from(
            json["options"].map((x) => PurpleOption.fromJson(x))),
        sellingPlans: SellingPlans.fromJson(json["sellingPlans"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
        "sellingPlans": sellingPlans.toJson(),
      };
}

class PurpleOption {
  PurpleOption({
    required this.name,
    required this.values,
  });

  String name;
  List<String> values;

  factory PurpleOption.fromJson(Map<String, dynamic> json) => PurpleOption(
        name: json["name"],
        values: List<String>.from(json["values"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "values": List<dynamic>.from(values.map((x) => x)),
      };
}

class SellingPlans {
  SellingPlans({
    required this.edges,
  });

  List<SellingPlansEdge> edges;

  factory SellingPlans.fromJson(Map<String, dynamic> json) => SellingPlans(
        edges: List<SellingPlansEdge>.from(
            json["edges"].map((x) => SellingPlansEdge.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "edges": List<dynamic>.from(edges.map((x) => x.toJson())),
      };
}

class SellingPlansEdge {
  SellingPlansEdge({
    required this.node,
  });

  TentacledNode node;

  factory SellingPlansEdge.fromJson(Map<String, dynamic> json) =>
      SellingPlansEdge(
        node: TentacledNode.fromJson(json["node"]),
      );

  Map<String, dynamic> toJson() => {
        "node": node.toJson(),
      };
}

class TentacledNode {
  TentacledNode({
    required this.id,
    this.description,
    required this.recurringDeliveries,
    required this.priceAdjustments,
    required this.options,
  });

  String id;
  dynamic description;
  bool recurringDeliveries;
  List<PriceAdjustment> priceAdjustments;
  List<FluffyOption> options;

  factory TentacledNode.fromJson(Map<String, dynamic> json) => TentacledNode(
        id: json["id"],
        description: json["description"],
        recurringDeliveries: json["recurringDeliveries"],
        priceAdjustments: List<PriceAdjustment>.from(
            json["priceAdjustments"].map((x) => PriceAdjustment.fromJson(x))),
        options: List<FluffyOption>.from(
            json["options"].map((x) => FluffyOption.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "recurringDeliveries": recurringDeliveries,
        "priceAdjustments":
            List<dynamic>.from(priceAdjustments.map((x) => x.toJson())),
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
      };
}

class FluffyOption {
  FluffyOption({
    required this.name,
    required this.value,
  });

  String name;
  String value;

  factory FluffyOption.fromJson(Map<String, dynamic> json) => FluffyOption(
        name: json["name"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "value": value,
      };
}

class PriceAdjustment {
  PriceAdjustment({
    required this.adjustmentValue,
    this.orderCount,
  });

  AdjustmentValue adjustmentValue;
  dynamic orderCount;

  factory PriceAdjustment.fromJson(Map<String, dynamic> json) =>
      PriceAdjustment(
        adjustmentValue: AdjustmentValue.fromJson(json["adjustmentValue"]),
        orderCount: json["orderCount"],
      );

  Map<String, dynamic> toJson() => {
        "adjustmentValue": adjustmentValue.toJson(),
        "orderCount": orderCount,
      };
}

class AdjustmentValue {
  AdjustmentValue({
    required this.adjustmentAmount,
  });

  AdjustmentAmount? adjustmentAmount;

  factory AdjustmentValue.fromJson(Map<String, dynamic> json) =>
      AdjustmentValue(
        adjustmentAmount: json["adjustmentAmount"] == null
            ? null
            : AdjustmentAmount.fromJson(json["adjustmentAmount"]),
      );

  Map<String, dynamic> toJson() => {
        "adjustmentAmount": adjustmentAmount?.toJson(),
      };
}

class AdjustmentAmount {
  AdjustmentAmount({
    required this.amount,
    required this.currencyCode,
  });

  String amount;
  String currencyCode;

  factory AdjustmentAmount.fromJson(Map<String, dynamic> json) =>
      AdjustmentAmount(
        amount: json["amount"],
        currencyCode: json["currencyCode"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "currencyCode": currencyCode,
      };
}

class Variants {
  Variants({
    required this.edges,
  });

  List<VariantsEdge> edges;

  factory Variants.fromJson(Map<String, dynamic> json) => Variants(
        edges: List<VariantsEdge>.from(
            json["edges"].map((x) => VariantsEdge.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "edges": List<dynamic>.from(edges.map((x) => x.toJson())),
      };
}

class VariantsEdge {
  VariantsEdge({
    required this.node,
  });

  StickyNode node;

  factory VariantsEdge.fromJson(Map<String, dynamic> json) => VariantsEdge(
        node: StickyNode.fromJson(json["node"]),
      );

  Map<String, dynamic> toJson() => {
        "node": node.toJson(),
      };
}

class StickyNode {
  StickyNode({
    required this.id,
  });

  String id;

  factory StickyNode.fromJson(Map<String, dynamic> json) => StickyNode(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}

CheckOutInfo checkOutInfoFromJson(String str) =>
    CheckOutInfo.fromJson(json.decode(str));

String checkOutInfoToJson(CheckOutInfo data) => json.encode(data.toJson());

class CheckOutInfo {
  CheckOutInfo({
    required this.checkoutUrl,
  });

  String checkoutUrl;

  factory CheckOutInfo.fromJson(Map<String, dynamic> json) => CheckOutInfo(
        checkoutUrl: json["checkout_url"],
      );

  Map<String, dynamic> toJson() => {
        "checkout_url": checkoutUrl,
      };
}
