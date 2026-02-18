import 'dart:convert';

class CareersRequestModel {
  final String first_name;
  final String last_name;
  final String email;
  final String phone_number;
  final String age;
  final String gender;
  final String address;

  CareersRequestModel({
    required this.first_name,
    required this.last_name,
    required this.email,
    required this.phone_number,
    required this.age,
    required this.gender,
    required this.address,
  });

  /// Just return JSON (without file)
  Map<String, dynamic> toJson() {
    return {
      'firstName': first_name,
      'lastName': last_name,
      'email': email,
      'phone': phone_number,
      'age': age,
      'gender': gender,
      'address': address,
    };
  }
}
