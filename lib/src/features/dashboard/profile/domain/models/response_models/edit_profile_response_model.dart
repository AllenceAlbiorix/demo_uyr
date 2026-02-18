class EditProfileResponseModel {
  String? status;
  String? message;
  String? title;
  UpdatedRequest? updatedRequest;

  EditProfileResponseModel({
    this.status,
    this.message,
    this.title,
    this.updatedRequest,
  });

  EditProfileResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    message = json['message'] as String?;
    title = json['title'] as String?;
    updatedRequest = (json['updated_request'] as Map<String, dynamic>?) != null
        ? UpdatedRequest.fromJson(
            json['updated_request'] as Map<String, dynamic>)
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['message'] = message;
    json['title'] = title;
    json['updated_request'] = updatedRequest?.toJson();
    return json;
  }
}

class UpdatedRequest {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? countryCode;
  String? countryIsoCode;

  UpdatedRequest({
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.countryCode,
    this.countryIsoCode,
  });

  UpdatedRequest.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'] as String?;
    lastName = json['last_name'] as String?;
    email = json['email'] as String?;
    phoneNumber = json['phone_number'] as String?;
    countryCode = json['country_code'] as String?;
    countryIsoCode = json['country_iso_code'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['first_name'] = firstName;
    json['last_name'] = lastName;
    json['email'] = email;
    json['phone_number'] = phoneNumber;
    json['country_code'] = countryCode;
    json['country_iso_code'] = countryIsoCode;
    return json;
  }
}

