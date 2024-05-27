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
    return VersionInfoResponse(
      success: json['success'],
      data: VersionInfo.fromJson(json['data']),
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
      id: json['id'],
      name: json['name'],
      version: json['version'],
      versionCode: json['version_code']??26,
      isMandatory: json['is_mandatory'],
      platform: json['platform'],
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
