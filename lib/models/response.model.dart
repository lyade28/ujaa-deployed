import 'dart:convert';

Response responseFromJson(String str) => Response.fromJson(json.decode(str));

String responseToJson(Response data) => json.encode(data.toJson());

class Response {
  String? status;
  dynamic payload;
  String? message;
  String? url;
  String? errors;

  Response({
    this.status,
    this.payload,
    this.message,
    this.url,
    this.errors,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        status: json['status'],
        payload: json['payload'],
        message: json['message'],
        url: json['url'],
        errors: json['errors'],
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'payload': payload,
        'message': message,
        'url': url,
        'errors': errors,
      };
}
