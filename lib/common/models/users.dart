// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  final String name;
  final int id;

  User({
    required this.name,
    required this.id,
  });

  User copyWith({
    String? name,
    int? id,
  }) =>
      User(
        name: name ?? this.name,
        id: id ?? this.id,
      );

  factory User.fromJson(Map<String, dynamic> json) => User(
        name: json["name"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
      };
}
