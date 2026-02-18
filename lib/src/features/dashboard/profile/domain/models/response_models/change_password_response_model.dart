class ChangePasswordResponseModel {
  OriginalData? originalData;
  bool? busy;
  bool? successful;
  bool? recentlySuccessful;
  ErrorWrapper? errors;
  String? oldPassword;
  String? password;
  String? passwordConfirmation;
  String? status;
  String? message;

  ChangePasswordResponseModel({
    this.originalData,
    this.busy,
    this.successful,
    this.recentlySuccessful,
    this.errors,
    this.oldPassword,
    this.password,
    this.passwordConfirmation,
    this.status,
    this.message,
  });

  ChangePasswordResponseModel.fromJson(Map<String, dynamic> json) {
    originalData = json['originalData'] != null
        ? OriginalData.fromJson(json['originalData'])
        : null;
    busy = json['busy'];
    successful = json['successful'];
    recentlySuccessful = json['recentlySuccessful'];
    errors =
        json['errors'] != null ? ErrorWrapper.fromJson(json['errors']) : null;
    oldPassword = json['old_password'];
    password = json['password'];
    passwordConfirmation = json['password_confirmation'];
    status = json['status'] as String?;
    message = json['message'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['originalData'] = originalData?.toJson();
    data['busy'] = busy;
    data['successful'] = successful;
    data['recentlySuccessful'] = recentlySuccessful;
    data['errors'] = errors?.toJson();
    data['old_password'] = oldPassword;
    data['password'] = password;
    data['password_confirmation'] = passwordConfirmation;
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}

class OriginalData {
  String? oldPassword;
  String? password;
  String? passwordConfirmation;

  OriginalData({this.oldPassword, this.password, this.passwordConfirmation});

  OriginalData.fromJson(Map<String, dynamic> json) {
    oldPassword = json['old_password'];
    password = json['password'];
    passwordConfirmation = json['password_confirmation'];
  }

  Map<String, dynamic> toJson() {
    return {
      'old_password': oldPassword,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }
}

class ErrorWrapper {
  Errors? errors;

  ErrorWrapper({this.errors});

  ErrorWrapper.fromJson(Map<String, dynamic> json) {
    errors = json['errors'] != null ? Errors.fromJson(json['errors']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'errors': errors?.toJson(),
    };
  }
}

class Errors {
  List<String>? oldPassword;
  List<String>? password;
  List<String>? passwordConfirmation;

  Errors({this.oldPassword, this.password, this.passwordConfirmation});

  Errors.fromJson(Map<String, dynamic> json) {
    oldPassword =
        (json['old_password'] as List?)?.map((e) => e.toString()).toList();
    password = (json['password'] as List?)?.map((e) => e.toString()).toList();
    passwordConfirmation = (json['password_confirmation'] as List?)
        ?.map((e) => e.toString())
        .toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'old_password': oldPassword,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }
}
