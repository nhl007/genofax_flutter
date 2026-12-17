import 'dart:convert';

AuthResponse authResponseFromJson(String str) => AuthResponse.fromJson(json.decode(str));

String authResponseToJson(AuthResponse data) => json.encode(data.toJson());

class User {
  int? id;
  String? name;
  String? email;
  String? phone;
  bool? isEmailVerified;
  bool? isPhoneVerified;
  bool? hasKit;
  bool? hasReport;

  User(
      {this.id,
      this.name,
      this.email,
      this.phone,
      this.isEmailVerified,
      this.isPhoneVerified,
      this.hasKit,
      this.hasReport});

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        isEmailVerified: json["is_email_verified"],
        isPhoneVerified: json["is_phone_verified"],
        hasKit: json["has_kit"],
        hasReport: json["has_report"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "is_email_verified": isEmailVerified,
        "is_phone_verified": isPhoneVerified,
        "has_kit": hasKit,
        "has_report": hasReport,
      };
}

class AuthResponse {
  bool success;
  User? user;
  String? access_token;
  String? message;

  AuthResponse({required this.user, required this.access_token, required this.success, required this.message});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    final dynamic data = json["data"];
    return AuthResponse(
      success: json["success"] == true,
      message: json["message"]?.toString(),
      access_token: json["access_token"]?.toString(),
      user: data is Map<String, dynamic> ? User.fromJson(data) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "access_token": access_token,
        "data": user?.toJson(),
      };
}
