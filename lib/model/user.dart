import 'dart:convert';

AuthResponse authResponseFromJson(String str) =>
    AuthResponse.fromJson(json.decode(str));

String authResponseToJson(AuthResponse data) => json.encode(data.toJson());

class User {
  int? id;
  String? name;
  String? email;
  bool? is_verified;

  User({this.id, this.name, this.email, this.is_verified});

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        is_verified: json["is_verified"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "is_verified": is_verified,
      };
}

class AuthResponse {
  bool success;
  User? user;
  String? access_token;
  String? message;

  AuthResponse(
      {required this.user,
      required this.access_token,
      required this.success,
      required this.message});

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
        success: json["success"],
        message: json["message"],
        access_token: json["access_token"],
        user: json["data"] == null ? null : User.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "access_token": access_token,
        "data": user == null ? null : user!.toJson(),
      };
}
