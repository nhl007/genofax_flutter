import 'dart:convert';

VersionInfoResponse versionInfoResponseFromJson(String str) =>
    VersionInfoResponse.fromJson(json.decode(str));

String versionInfoResponseToJson(VersionInfoResponse data) =>
    json.encode(data.toJson());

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
    "data": data == null ? null : data!.toJson(),
  };
}

class VersionInfo {
  final int id;
  final String name;
  final String version;
  final bool is_mandatory;
  final String platform;

  VersionInfo({
    required this.id,
    required this.name,
    required this.version,
    required this.is_mandatory,
    required this.platform
  });

  factory VersionInfo.fromJson(Map<String, dynamic> json) {
    return VersionInfo(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      is_mandatory: json['is_mandatory'],
      platform: json['platform'],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "version": version,
    "is_mandatory": is_mandatory,
    "platform": platform,
  };
}
