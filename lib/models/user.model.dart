import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  final int? id;
  final String? firstname;
  final String? lastname;
  final String? phone;
  final int? attempt;
  final String? status;
  final dynamic lockedAt;
  final String? username;

  User({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.phone,
    required this.attempt,
    required this.status,
    required this.lockedAt,
    required this.username,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      phone: json['phone'],
      attempt: json['attempt'],
      status: json['status'],
      lockedAt: json['lockedAt'],
      username: json['username'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'firstname': firstname,
        'lastname': lastname,
        'phone': phone,
        'attempt': attempt,
        'status': status,
        'lockedAt': lockedAt,
        'username': username,
      };
}
