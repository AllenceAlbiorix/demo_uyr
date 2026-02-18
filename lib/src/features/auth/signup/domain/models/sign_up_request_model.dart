class SignUpRequestModel {
  OriginalData? originalData;
  bool? busy;
  bool? successful;
  bool? recentlySuccessful;
  ErrorWrapper? errors;
  String? lastName;
  String? firstName;
  String? userName;
  String? email;
  String? password;
  String? passwordConfirmation;
  String? phoneNumber;
  String? countryCode;
  String? countryIsoCode;
  String? referenceCode;
  String? type;

  SignUpRequestModel({
    this.originalData,
    this.busy,
    this.successful,
    this.recentlySuccessful,
    this.errors,
    this.lastName,
    this.firstName,
    this.userName,
    this.email,
    this.password,
    this.passwordConfirmation,
    this.phoneNumber,
    this.countryCode,
    this.countryIsoCode,
    this.referenceCode,
    this.type,
  });

  factory SignUpRequestModel.fromJson(Map<String, dynamic> json) {
    return SignUpRequestModel(
      originalData: json['originalData'] != null
          ? OriginalData.fromJson(json['originalData'])
          : null,
      busy: json['busy'] as bool?,
      successful: json['successful'] as bool?,
      recentlySuccessful: json['recentlySuccessful'] as bool?,
      errors:
          json['errors'] != null ? ErrorWrapper.fromJson(json['errors']) : null,
      lastName: json['last_name'] as String?,
      firstName: json['first_name'] as String?,
      userName: json['user_name'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
      passwordConfirmation: json['password_confirmation'] as String?,
      phoneNumber: json['phone_number'] as String?,
      countryCode: json['country_code'] as String?,
      countryIsoCode: json['country_iso_code'] as String?,
      referenceCode: json['reference_code'] as String?,
      type: json['type'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'originalData': originalData?.toJson(),
      'busy': busy,
      'successful': successful,
      'recentlySuccessful': recentlySuccessful,
      'errors': errors?.toJson(),
      'last_name': lastName,
      'first_name': firstName,
      'user_name': userName,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'phone_number': phoneNumber,
      'country_code': countryCode,
      'country_iso_code': countryIsoCode,
      'reference_code': referenceCode,
      'type': type,
    };
  }
}

class OriginalData {
  String? lastName;
  String? firstName;
  String? userName;
  String? email;
  String? password;
  String? passwordConfirmation;
  String? phoneNumber;
  String? countryCode;
  String? countryIsoCode;
  String? referenceCode;
  String? type;

  OriginalData({
    this.lastName,
    this.firstName,
    this.userName,
    this.email,
    this.password,
    this.passwordConfirmation,
    this.phoneNumber,
    this.countryCode,
    this.countryIsoCode,
    this.referenceCode,
    this.type,
  });

  factory OriginalData.fromJson(Map<String, dynamic> json) {
    return OriginalData(
      lastName: json['last_name'] as String?,
      firstName: json['first_name'] as String?,
      userName: json['user_name'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
      passwordConfirmation: json['password_confirmation'] as String?,
      phoneNumber: json['phone_number'] as String?,
      countryCode: json['country_code'] as String?,
      countryIsoCode: json['country_iso_code'] as String?,
      referenceCode: json['reference_code'] as String?,
      type: json['type'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'last_name': lastName,
      'first_name': firstName,
      'user_name': userName,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'phone_number': phoneNumber,
      'country_code': countryCode,
      'country_iso_code': countryIsoCode,
      'reference_code': referenceCode,
      'type': type,
    };
  }
}

class ErrorWrapper {
  Map<String, dynamic>? errors;

  ErrorWrapper({this.errors});

  factory ErrorWrapper.fromJson(Map<String, dynamic> json) {
    return ErrorWrapper(
      errors: json['errors'] != null
          ? Map<String, dynamic>.from(json['errors'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'errors': errors ?? {},
    };
  }
}
