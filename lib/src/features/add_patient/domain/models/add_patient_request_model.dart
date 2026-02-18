import 'package:dio/dio.dart';
import 'dart:convert';

class AddPatientRequestModel {
  bool? busy;
  bool? successful;
  bool? recentlySuccessful;
  Errors? errors;
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? password;
  String? passwordConfirmation;
  int? age;
  int? gender;
  String? address;
  String? address2;
  String? area;
  String? city;
  String? country;
  String? state;
  String? zipCode;
  String? symptoms;
  String? medicalHistory;
  String? dateOfBirth;
  String? fullAddress;
  int? status;
  String? bloodGroup;
  String? nickname;
  String? w3wAddress;
  double? w3wLatitude;
  double? w3wLongitude;
  String? what3words;
  double? latitude;
  double? longitude;

  /// ✅ Newly added fields
  String? countryCode;     // "+1345"
  String? countryIsoCode;  // "KY"

  AddPatientRequestModel({
    this.busy,
    this.successful,
    this.recentlySuccessful,
    this.errors,
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.password,
    this.passwordConfirmation,
    this.age,
    this.gender,
    this.address,
    this.address2,
    this.area,
    this.city,
    this.country,
    this.state,
    this.zipCode,
    this.symptoms,
    this.medicalHistory,
    this.dateOfBirth,
    this.fullAddress,
    this.status,
    this.bloodGroup,
    this.nickname,
    this.w3wAddress,
    this.w3wLatitude,
    this.w3wLongitude,
    this.what3words,
    this.latitude,
    this.longitude,
    this.countryCode,
    this.countryIsoCode,
  });

  /// ✅ Convert to Dio FormData
  FormData toFormData() {
    return FormData.fromMap({
      "formData": jsonEncode({
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "phone_number": phoneNumber,
        "password": password,
        "password_confirmation": passwordConfirmation,
        "age": age,
        "gender": gender,
        "address": address,
        "address2": address2,
        "area": area,
        "city": city,
        "country": country,
        "state": state,
        "zip_code": zipCode,
        "symptoms": symptoms,
        "medical_history": medicalHistory,
        "date_of_birth": dateOfBirth,
        "full_address": fullAddress,
        "status": status,
        "blood_group": bloodGroup,
        "nickname": nickname,
        "w3w_address": w3wAddress,
        "w3w_latitude": w3wLatitude,
        "w3w_longitude": w3wLongitude,
        "what3words": what3words,
        "latitude": latitude,
        "longitude": longitude,
        "country_code": countryCode,
        "country_iso_code": countryIsoCode,
      }),
    });
  }
}

class Errors {
  Errors? errors;

  Errors({this.errors});

  Errors.fromJson(Map<String, dynamic> json) {
    errors = (json['errors'] as Map<String, dynamic>?) != null
        ? Errors.fromJson(json['errors'] as Map<String, dynamic>)
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['errors'] = errors?.toJson();
    return json;
  }
}
