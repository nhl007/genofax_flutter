import 'dart:convert';

VersionInfoResponse versionInfoResponseFromJson(String str) => VersionInfoResponse.fromJson(json.decode(str));

String versionInfoResponseToJson(VersionInfoResponse data) => json.encode(data.toJson());

class VersionInfoResponse {
  final bool success;
  final VersionInfo? data;

  VersionInfoResponse({
    required this.success,
    required this.data,
  });

  factory VersionInfoResponse.fromJson(Map<String, dynamic> json) {
    final dynamic data = json['data'];
    return VersionInfoResponse(
      success: json['success'] == true,
      data: data is Map<String, dynamic> ? VersionInfo.fromJson(data) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
      };
}

class VersionInfo {
  final int id;
  final String name;
  final String version;
  final int versionCode;
  final bool isMandatory;
  final String platform;

  VersionInfo(
      {required this.id,
      required this.name,
      required this.version,
      required this.versionCode,
      required this.isMandatory,
      required this.platform});

  factory VersionInfo.fromJson(Map<String, dynamic> json) {
    return VersionInfo(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      version: json['version'] as String? ?? '',
      versionCode: json['version_code'] as int? ?? 0,
      isMandatory: json['is_mandatory'] == true,
      platform: json['platform'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "version": version,
        "version_code": versionCode,
        "is_mandatory": isMandatory,
        "platform": platform,
      };
}
