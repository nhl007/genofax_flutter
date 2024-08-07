import 'dart:convert';

BlogListResponse blogListResponseFromJson(String str) => BlogListResponse.fromJson(json.decode(str));

String blogListResponseToJson(BlogListResponse data) => json.encode(data.toJson());

class BlogListResponse {
  bool? success;
  List<Blog>? data;

  BlogListResponse({this.success, this.data});

  BlogListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Blog>[];
      json['data'].forEach((v) {
        data!.add(Blog.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Blog {
  int? id;
  String? title;
  String? slug;
  String? status;
  String? details;
  List<Authors>? authors;
  int? hitCount;
  String? imagePath;
  String? bannerUrl;
  String? thumbnailUrl;
  String? shortDetails;
  String? detailsUrl;
  String? formattedCreatedAt;
  String? createdAt;
  String? updatedAt;

  Blog(
      {this.id,
      this.title,
      this.slug,
      this.status,
      this.details,
      this.authors,
      this.hitCount,
      this.imagePath,
      this.bannerUrl,
      this.thumbnailUrl,
      this.shortDetails,
      this.detailsUrl,
      this.formattedCreatedAt,
      this.createdAt,
      this.updatedAt});

  Blog.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    status = json['status'];
    details = json['details'];
    if (json['authors'] != null) {
      authors = <Authors>[];
      json['authors'].forEach((v) {
        authors!.add(Authors.fromJson(v));
      });
    }
    hitCount = json['hit_count'];
    imagePath = json['image_path'];
    bannerUrl = json['banner_url'];
    thumbnailUrl = json['thumbnail_url'];
    shortDetails = json['short_details'];
    detailsUrl = json['details_url'];
    formattedCreatedAt = json['formatted_created_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['slug'] = slug;
    data['status'] = status;
    data['details'] = details;
    if (authors != null) {
      data['authors'] = authors!.map((v) => v.toJson()).toList();
    }
    data['hit_count'] = hitCount;
    data['image_path'] = imagePath;
    data['banner_url'] = bannerUrl;
    data['thumbnail_url'] = thumbnailUrl;
    data['short_details'] = shortDetails;
    data['details_url'] = detailsUrl;
    data['formatted_created_at'] = formattedCreatedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Authors {
  int? id;
  String? name;
  String? linkedin;
  String? avatarUrl;

  Authors({this.id, this.name, this.linkedin, this.avatarUrl});

  Authors.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    linkedin = json['linkedin'];
    avatarUrl = json['avatar_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['linkedin'] = linkedin;
    data['avatar_url'] = avatarUrl;
    return data;
  }
}
