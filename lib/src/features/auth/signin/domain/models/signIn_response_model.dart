import 'package:objectbox/objectbox.dart';

class SignInResponse {
  String? status;
  User? user;
  List<dynamic>? doctor;
  String? token;
  String? tokenType;
  String ? expiresIn;
  Map<String, dynamic>? errors;

  SignInResponse(
      {this.status,
      this.user,
      this.doctor,
      this.token,
      this.tokenType,
      this.expiresIn,
      this.errors});

  SignInResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    token = json['token'] as String?;
    tokenType = json['token_type'] as String?;
    expiresIn = json['expires_in'];
    doctor = json['doctor'] as List?;
    errors = json['errors'] as Map<String, dynamic>?;

    final userJson = json['user'] as Map<String, dynamic>?;
    if (userJson != null) {
      userJson['token'] = token;
      user = User.fromJson(userJson);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['user'] = user?.toJson();
    json['doctor'] = doctor;
    json['token'] = token;
    json['token_type'] = tokenType;
    json['expires_in'] = expiresIn;
    json['errors'] = errors;
    return json;
  }
}

class User {
  int? id;
  int? parentId;
  String? firstName;
  String? lastName;
  String? userName;
  String? email;
  String? phoneNumber;
  int? age;
  dynamic dob;
  int? gender;
  int? roleType;
  dynamic profilePhoto;
  int? status;
  int? isDeleted;
  int? isblocked;
  String? resetPasswordKey;
  int? verifyEmailSend;
  dynamic verificationToken;
  dynamic otp;
  dynamic otpExpiredAt;
  dynamic otpToken;
  int? otpVerified;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? token;

  User({
    this.id,
    this.parentId,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.phoneNumber,
    this.age,
    this.dob,
    this.gender,
    this.roleType,
    this.profilePhoto,
    this.status,
    this.isDeleted,
    this.isblocked,
    this.resetPasswordKey,
    this.verifyEmailSend,
    this.verificationToken,
    this.otp,
    this.otpExpiredAt,
    this.otpToken,
    this.otpVerified,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.token, // ✅ add to constructor
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    parentId = json['parent_id'] as int?;
    firstName = json['first_name'] as String?;
    lastName = json['last_name'] as String?;
    userName = json['user_name'] as String?;
    email = json['email'] as String?;
    phoneNumber = json['phone_number'] as String?;
    age = json['age'] as int?;
    dob = json['dob'];
    gender = json['gender'] as int?;
    roleType = json['role_type'] as int?;
    profilePhoto = json['profile_photo'];
    status = json['status'] as int?;
    isDeleted = json['is_deleted'] as int?;
    isblocked = json['isblocked'] as int?;
    resetPasswordKey = json['resetPasswordKey'] as String?;
    verifyEmailSend = json['verifyEmailSend'] as int?;
    verificationToken = json['verification_token'];
    otp = json['otp'];
    otpExpiredAt = json['otpExpiredAt'];
    otpToken = json['otpToken'];
    otpVerified = json['otpVerified'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    deletedAt = json['deleted_at'];
    token = json['token'] as String?; // ✅ Read from injected token
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['parent_id'] = parentId;
    json['first_name'] = firstName;
    json['last_name'] = lastName;
    json['user_name'] = userName;
    json['email'] = email;
    json['phone_number'] = phoneNumber;
    json['age'] = age;
    json['dob'] = dob;
    json['gender'] = gender;
    json['role_type'] = roleType;
    json['profile_photo'] = profilePhoto;
    json['status'] = status;
    json['is_deleted'] = isDeleted;
    json['isblocked'] = isblocked;
    json['resetPasswordKey'] = resetPasswordKey;
    json['verifyEmailSend'] = verifyEmailSend;
    json['verification_token'] = verificationToken;
    json['otp'] = otp;
    json['otpExpiredAt'] = otpExpiredAt;
    json['otpToken'] = otpToken;
    json['otpVerified'] = otpVerified;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['deleted_at'] = deletedAt;
    json['token'] = token; // ✅ Save in output too
    return json;
  }
}

@Entity()
class TokenEntity {
  @Id()
  int id = 0;

  String token;

  TokenEntity({required this.token});
}

@Entity()
class EnvEntity {
  @Id()
  int id = 0;

  String env_url;

  EnvEntity({required this.env_url});
}
