import 'dart:convert';

List<UserData> UserDataFromJson(String str) => List<UserData>.from(json.decode(str).map((x) => UserData.fromJson(x)));

String userDataToJson(List<UserData> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserData {
  int id;
  String username;
  String password;
  String role;

  UserData({
    required this.id,
    required this.username,
    required this.password,
    required this.role
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
      id: json["id"],
      username: json["username"],
      password: json["password"],
      role: json["role"]
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "username": username,
    "password": password,
    "role" : role
  };
}
