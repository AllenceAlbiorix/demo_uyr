class GetPatientDetailResponse {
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
  String? profilePhoto;
  String? status;
  int? isDeleted;
  int? isblocked;
  dynamic resetPasswordKey;
  int? verifyEmailSend;
  dynamic verificationToken;
  dynamic otp;
  dynamic otpExpiredAt;
  dynamic otpToken;
  int? otpVerified;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? userId;
  String? fullAddress;
  String? what3words;
  String? w3wLatitude;
  String? w3wLongitude;
  String? w3wAddress;
  String? address;
  String? address2;
  String? area;
  String? city;
  String? country;
  String? state;
  String? zipCode;
  String? longitude;
  String? latitude;
  String? longOrg;
  String? what3wordsjson;
  String? symptoms;
  String? medicalHistory;
  String? dateOfBirth;
  String? bloodGroup;
  String? nickname;
  int? patientId;

  /// ✅ Newly added
  String? countryCode;     // "+1345"
  String? countryIsoCode;  // "KY"

  GetPatientDetailResponse({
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
    this.userId,
    this.fullAddress,
    this.what3words,
    this.w3wLatitude,
    this.w3wLongitude,
    this.w3wAddress,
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
    this.what3wordsjson,
    this.symptoms,
    this.medicalHistory,
    this.dateOfBirth,
    this.bloodGroup,
    this.nickname,
    this.patientId,
    this.countryCode,
    this.countryIsoCode,
  });

  GetPatientDetailResponse.fromJson(Map<String, dynamic> json) {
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
    profilePhoto = json['profile_photo'] as String?;
    status = json['status'] as String?;
    isDeleted = json['is_deleted'] as int?;
    isblocked = json['isblocked'] as int?;
    resetPasswordKey = json['resetPasswordKey'];
    verifyEmailSend = json['verifyEmailSend'] as int?;
    verificationToken = json['verification_token'];
    otp = json['otp'];
    otpExpiredAt = json['otpExpiredAt'];
    otpToken = json['otpToken'];
    otpVerified = json['otpVerified'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    deletedAt = json['deleted_at'];
    userId = json['user_id'] as int?;
    fullAddress = json['full_address'] as String?;
    what3words = json['what3words'] as String?;
    w3wLatitude = json['w3w_latitude'] as String?;
    w3wLongitude = json['w3w_longitude'] as String?;
    w3wAddress = json['w3w_address'] as String?;
    address = json['address'] as String?;
    address2 = json['address2'] as String?;
    area = json['area'] as String?;
    city = json['city'] as String?;
    country = json['country'] as String?;
    state = json['state'] as String?;
    zipCode = json['zip_code'] as String?;
    longitude = json['longitude'] as String?;
    latitude = json['latitude'] as String?;
    longOrg = json['long_org'] as String?;
    what3wordsjson = json['what3wordsjson'] as String?;
    symptoms = json['symptoms'] as String?;
    medicalHistory = json['medical_history'] as String?;
    dateOfBirth = json['date_of_birth'] as String?;
    bloodGroup = json['blood_group'] as String?;
    nickname = json['nickname'] as String?;
    patientId = json['patient_id'] as int?;

    /// ✅ New fields
    countryCode = json['country_code'] as String?;
    countryIsoCode = json['country_iso_code'] as String?;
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
    json['user_id'] = userId;
    json['full_address'] = fullAddress;
    json['what3words'] = what3words;
    json['w3w_latitude'] = w3wLatitude;
    json['w3w_longitude'] = w3wLongitude;
    json['w3w_address'] = w3wAddress;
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
    json['what3wordsjson'] = what3wordsjson;
    json['symptoms'] = symptoms;
    json['medical_history'] = medicalHistory;
    json['date_of_birth'] = dateOfBirth;
    json['blood_group'] = bloodGroup;
    json['nickname'] = nickname;
    json['patient_id'] = patientId;

    /// ✅ New fields
    json['country_code'] = countryCode;
    json['country_iso_code'] = countryIsoCode;

    return json;
  }
}
