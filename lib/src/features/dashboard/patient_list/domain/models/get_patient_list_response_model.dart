class GetPatientListResponse {
  int? currentPage;
  List<Data>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  GetPatientListResponse({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  GetPatientListResponse.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'] as int?;
    data = (json['data'] as List?)
        ?.map((dynamic e) => Data.fromJson(e as Map<String, dynamic>))
        .toList();
    firstPageUrl = json['first_page_url'] as String?;
    from = json['from'] as int?;
    lastPage = json['last_page'] as int?;
    lastPageUrl = json['last_page_url'] as String?;
    links = (json['links'] as List?)
        ?.map((dynamic e) => Links.fromJson(e as Map<String, dynamic>))
        .toList();
    nextPageUrl = json['next_page_url'];
    path = json['path'] as String?;
    perPage = json['per_page'] as int?;
    prevPageUrl = json['prev_page_url'];
    to = json['to'] as int?;
    total = json['total'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['current_page'] = currentPage;
    json['data'] = data?.map((e) => e.toJson()).toList();
    json['first_page_url'] = firstPageUrl;
    json['from'] = from;
    json['last_page'] = lastPage;
    json['last_page_url'] = lastPageUrl;
    json['links'] = links?.map((e) => e.toJson()).toList();
    json['next_page_url'] = nextPageUrl;
    json['path'] = path;
    json['per_page'] = perPage;
    json['prev_page_url'] = prevPageUrl;
    json['to'] = to;
    json['total'] = total;
    return json;
  }
}

class Data {
  String? address;
  String? address2;
  int? age;
  String? area;
  String? bloodGroup;
  String? city;
  String? country;
  String? createdAt;
  String? dateOfBirth;
  dynamic deletedAt;
  dynamic dob;
  String? email;
  String? firstName;
  String? fullAddress;
  int? gender;
  int? id;
  int? isDeleted;
  int? isblocked;
  String? lastName;
  String? latitude;
  String? longOrg;
  String? longitude;
  String? medicalHistory;
  String? nickname;
  dynamic otp;
  dynamic otpExpiredAt;
  dynamic otpToken;
  int? otpVerified;
  int? parentId;
  int? patientId;
  String? phoneNumber;
  String? pId;
  String? profilePhoto;
  dynamic resetPasswordKey;
  int? roleType;
  String? state;
  int? status;
  String? symptoms;
  String? updatedAt;
  int? userId;
  String? userName;
  dynamic verificationToken;
  int? verifyEmailSend;
  String? w3wAddress;
  String? w3wLatitude;
  String? w3wLongitude;
  String? what3words;
  String? what3wordsjson;
  String? zipCode;

  Data({
    this.address,
    this.address2,
    this.age,
    this.area,
    this.bloodGroup,
    this.city,
    this.country,
    this.createdAt,
    this.dateOfBirth,
    this.deletedAt,
    this.dob,
    this.email,
    this.firstName,
    this.fullAddress,
    this.gender,
    this.id,
    this.isDeleted,
    this.isblocked,
    this.lastName,
    this.latitude,
    this.longOrg,
    this.longitude,
    this.medicalHistory,
    this.nickname,
    this.otp,
    this.otpExpiredAt,
    this.otpToken,
    this.otpVerified,
    this.parentId,
    this.patientId,
    this.phoneNumber,
    this.pId,
    this.profilePhoto,
    this.resetPasswordKey,
    this.roleType,
    this.state,
    this.status,
    this.symptoms,
    this.updatedAt,
    this.userId,
    this.userName,
    this.verificationToken,
    this.verifyEmailSend,
    this.w3wAddress,
    this.w3wLatitude,
    this.w3wLongitude,
    this.what3words,
    this.what3wordsjson,
    this.zipCode,
  });

  Data.fromJson(Map<String, dynamic> json) {
    address = json['address'] as String?;
    address2 = json['address2'] as String?;
    age = json['age'] as int?;
    area = json['area'] as String?;
    bloodGroup = json['blood_group'] as String?;
    city = json['city'] as String?;
    country = json['country'] as String?;
    createdAt = json['created_at'] as String?;
    dateOfBirth = json['date_of_birth'] as String?;
    deletedAt = json['deleted_at'];
    dob = json['dob'];
    email = json['email'] as String?;
    firstName = json['first_name'] as String?;
    fullAddress = json['full_address'] as String?;
    gender = json['gender'] as int?;
    id = json['id'] as int?;
    isDeleted = json['is_deleted'] as int?;
    isblocked = json['isblocked'] as int?;
    lastName = json['last_name'] as String?;
    latitude = json['latitude'] as String?;
    longOrg = json['long_org'] as String?;
    longitude = json['longitude'] as String?;
    medicalHistory = json['medical_history'] as String?;
    nickname = json['nickname'] as String?;
    otp = json['otp'];
    otpExpiredAt = json['otpExpiredAt'];
    otpToken = json['otpToken'];
    otpVerified = json['otpVerified'] as int?;
    parentId = json['parent_id'] as int?;
    patientId = json['patient_id'] as int?;
    phoneNumber = json['phone_number'] as String?;
    pId = json['pId'] as String?;
    profilePhoto = json['profile_photo'] as String?;
    resetPasswordKey = json['resetPasswordKey'];
    roleType = json['role_type'] as int?;
    state = json['state'] as String?;
    status = json['status'] as int?;
    symptoms = json['symptoms'] as String?;
    updatedAt = json['updated_at'] as String?;
    userId = json['user_id'] as int?;
    userName = json['user_name'] as String?;
    verificationToken = json['verification_token'];
    verifyEmailSend = json['verifyEmailSend'] as int?;
    w3wAddress = json['w3w_address'] as String?;
    w3wLatitude = json['w3w_latitude'] as String?;
    w3wLongitude = json['w3w_longitude'] as String?;
    what3words = json['what3words'] as String?;
    what3wordsjson = json['what3wordsjson'] as String?;
    zipCode = json['zip_code'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['address'] = address;
    json['address2'] = address2;
    json['age'] = age;
    json['area'] = area;
    json['blood_group'] = bloodGroup;
    json['city'] = city;
    json['country'] = country;
    json['created_at'] = createdAt;
    json['date_of_birth'] = dateOfBirth;
    json['deleted_at'] = deletedAt;
    json['dob'] = dob;
    json['email'] = email;
    json['first_name'] = firstName;
    json['full_address'] = fullAddress;
    json['gender'] = gender;
    json['id'] = id;
    json['is_deleted'] = isDeleted;
    json['isblocked'] = isblocked;
    json['last_name'] = lastName;
    json['latitude'] = latitude;
    json['long_org'] = longOrg;
    json['longitude'] = longitude;
    json['medical_history'] = medicalHistory;
    json['nickname'] = nickname;
    json['otp'] = otp;
    json['otpExpiredAt'] = otpExpiredAt;
    json['otpToken'] = otpToken;
    json['otpVerified'] = otpVerified;
    json['parent_id'] = parentId;
    json['patient_id'] = patientId;
    json['phone_number'] = phoneNumber;
    json['pId'] = pId;
    json['profile_photo'] = profilePhoto;
    json['resetPasswordKey'] = resetPasswordKey;
    json['role_type'] = roleType;
    json['state'] = state;
    json['status'] = status;
    json['symptoms'] = symptoms;
    json['updated_at'] = updatedAt;
    json['user_id'] = userId;
    json['user_name'] = userName;
    json['verification_token'] = verificationToken;
    json['verifyEmailSend'] = verifyEmailSend;
    json['w3w_address'] = w3wAddress;
    json['w3w_latitude'] = w3wLatitude;
    json['w3w_longitude'] = w3wLongitude;
    json['what3words'] = what3words;
    json['what3wordsjson'] = what3wordsjson;
    json['zip_code'] = zipCode;
    return json;
  }
}

class Links {
  bool? active;
  String? label;
  dynamic url;

  Links({
    this.active,
    this.label,
    this.url,
  });

  Links.fromJson(Map<String, dynamic> json) {
    active = json['active'] as bool?;
    label = json['label'] as String?;
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['active'] = active;
    json['label'] = label;
    json['url'] = url;
    return json;
  }
}
