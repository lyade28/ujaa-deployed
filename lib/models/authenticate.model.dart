import 'dart:convert';

Authenticate authenticateFromJson(String str) =>
    Authenticate.fromJson(json.decode(str));

String authenticateToJson(Authenticate data) => json.encode(data.toJson());

class Authenticate {
  String token;

  Authenticate({
    required this.token,
  });

  factory Authenticate.fromJson(Map<String, dynamic> json) => Authenticate(
        token: json['token'],
      );

  Map<String, dynamic> toJson() => {
        'token': token,
      };
}
