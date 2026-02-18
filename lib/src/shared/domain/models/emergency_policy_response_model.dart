// emergency_policy_response_model.dart
import 'dart:convert';

EmergencyPolicyResponseModel emergencyPolicyResponseModelFromJson(String str) =>
    EmergencyPolicyResponseModel.fromJson(json.decode(str));

String emergencyPolicyResponseModelToJson(EmergencyPolicyResponseModel data) =>
    json.encode(data.toJson());

class EmergencyPolicyResponseModel {
  final int? id;
  final String? title;
  final String? description; // This will contain the HTML content
  final String? image;
  final int? status;

  EmergencyPolicyResponseModel({
    this.id,
    this.title,
    this.description,
    this.image,
    this.status,
  });

  factory EmergencyPolicyResponseModel.fromJson(Map<String, dynamic> json) =>
      EmergencyPolicyResponseModel(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        image: json["image"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "image": image,
    "status": status,
  };
}
