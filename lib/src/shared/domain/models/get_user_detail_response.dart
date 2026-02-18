class GetUserDetailResponse {
  int? id;
  int? parentId;
  String? firstName;
  String? lastName;
  String? userName;
  String? email;
  String? phoneNumber;
  String? countryCode;
  String? countryIsoCode;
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
  dynamic createdAt;
  dynamic updatedAt;
  dynamic deletedAt;
  String? title;
  dynamic userId;
  dynamic referenceCode;
  dynamic fullAddress;
  dynamic address;
  dynamic address2;
  dynamic area;
  dynamic city;
  dynamic country;
  dynamic state;
  dynamic zipCode;
  dynamic longitude;
  dynamic latitude;
  dynamic longOrg;
  int? roleid;
  dynamic doctor;
  String? profilePhotoUrl;
  List<Role>? role;

  GetUserDetailResponse({
    this.id,
    this.parentId,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.phoneNumber,
    this.countryCode,
    this.countryIsoCode,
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
    this.title,
    this.userId,
    this.referenceCode,
    this.fullAddress,
    this.address,
    this.address2,
    this.area,
    this.city,
    this.country,
    this.state,
    this.zipCode,
    this.longitude,
    this.latitude,
    this.longOrg,
    this.roleid,
    this.doctor,
    this.profilePhotoUrl,
    this.role,
  });

  GetUserDetailResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    parentId = json['parent_id'] as int?;
    firstName = json['first_name'] as String?;
    lastName = json['last_name'] as String?;
    userName = json['user_name'] as String?;
    email = json['email'] as String?;
    phoneNumber = json['phone_number'] as String?;
    countryCode = json['country_code'] as String?;
    countryIsoCode = json['country_iso_code'] as String?;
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
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    title = json['title'] as String?;
    userId = json['user_id'];
    referenceCode = json['reference_code'];
    fullAddress = json['full_address'];
    address = json['address'];
    address2 = json['address2'];
    area = json['area'];
    city = json['city'];
    country = json['country'];
    state = json['state'];
    zipCode = json['zip_code'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    longOrg = json['long_org'];
    roleid = json['roleid'] as int?;
    doctor = json['doctor'];
    profilePhotoUrl = json['profile_photo_url'] as String?;
    role = (json['role'] as List?)
        ?.map((dynamic e) => Role.fromJson(e as Map<String, dynamic>))
        .toList();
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
    json['country_code'] = countryCode;
    json['country_iso_code'] = countryIsoCode;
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
    json['title'] = title;
    json['user_id'] = userId;
    json['reference_code'] = referenceCode;
    json['full_address'] = fullAddress;
    json['address'] = address;
    json['address2'] = address2;
    json['area'] = area;
    json['city'] = city;
    json['country'] = country;
    json['state'] = state;
    json['zip_code'] = zipCode;
    json['longitude'] = longitude;
    json['latitude'] = latitude;
    json['long_org'] = longOrg;
    json['roleid'] = roleid;
    json['doctor'] = doctor;
    json['profile_photo_url'] = profilePhotoUrl;
    json['role'] = role?.map((e) => e.toJson()).toList();
    return json;
  }
}

class Role {
  int? id;
  String? title;
  int? status;
  String? createdAt;
  String? updatedAt;
  Pivot? pivot;

  Role({
    this.id,
    this.title,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.pivot,
  });

  Role.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    status = json['status'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    pivot = (json['pivot'] as Map<String, dynamic>?) != null
        ? Pivot.fromJson(json['pivot'] as Map<String, dynamic>)
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['title'] = title;
    json['status'] = status;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['pivot'] = pivot?.toJson();
    return json;
  }
}

class Pivot {
  int? userId;
  int? roleId;

  Pivot({
    this.userId,
    this.roleId,
  });

  Pivot.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'] as int?;
    roleId = json['role_id'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['user_id'] = userId;
    json['role_id'] = roleId;
    return json;
  }
}
