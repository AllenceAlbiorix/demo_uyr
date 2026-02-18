class BookAppointmentResponse {
  int? id;
  int? parentId;
  String? firstName;
  String? lastName;
  String? userName;
  String? email;
  String? phoneNumber;
  int? age;
  String? dob;
  int? gender;
  int? roleType;
  String? profilePhoto;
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
  int? userId;
  int? drType;
  int? type;
  String? certificateAwardingUniversity;
  String? specialityDiploma;
  String? copyOfRegistration;
  String? medicalLicenseNumber;
  String? dateOfRegistration;
  String? registrationNo;
  String? experience;
  int? feesAmount;
  String? availabilityTimeFrom;
  String? areaOfCoverage;
  String? currentClinicHospital;
  String? willingToServeAs;
  int? serveAsEmergencyDoctor;
  String? equipment;
  String? briefSummary;
  String? termsAndConditions;
  String? profileToken;
  String? linkSentAt;
  String? languages;
  int? tokenExpirationTime;
  String? partnerReferenceCode;
  int? doctorInformationId;
  String? w3wLatitude;
  String? w3wLongitude;
  String? w3wAddress;
  String? fullAddress;
  String? address;
  String? address2;
  String? area;
  String? city;
  String? country;
  String? state;
  String? latitude;
  String? longitude;
  String? longOrg;
  String? what3words;
  String? what3wordsjson;
  String? zipCode;
  String? serviceName;
  String? description;
  String? imageName;
  int? isactive;
  int? isdeleted;
  int? userStatus;
  List<EquipmentArr>? equipmentArr;
  String? profilePhotoUrl;
  PaymentMethodList? paymentMethodList;
  String? typeName;
  List<PaymentMethods>? paymentMethods;
  String? certificateUrl;
  dynamic specialtyfileUrl;
  dynamic registrationfileUrl;
  String? showStatus;
  String? appointmentDate;

  BookAppointmentResponse({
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
    this.drType,
    this.type,
    this.certificateAwardingUniversity,
    this.specialityDiploma,
    this.copyOfRegistration,
    this.medicalLicenseNumber,
    this.dateOfRegistration,
    this.registrationNo,
    this.experience,
    this.feesAmount,
    this.availabilityTimeFrom,
    this.areaOfCoverage,
    this.currentClinicHospital,
    this.willingToServeAs,
    this.serveAsEmergencyDoctor,
    this.equipment,
    this.briefSummary,
    this.termsAndConditions,
    this.profileToken,
    this.linkSentAt,
    this.languages,
    this.tokenExpirationTime,
    this.partnerReferenceCode,
    this.doctorInformationId,
    this.w3wLatitude,
    this.w3wLongitude,
    this.w3wAddress,
    this.fullAddress,
    this.address,
    this.address2,
    this.area,
    this.city,
    this.country,
    this.state,
    this.latitude,
    this.longitude,
    this.longOrg,
    this.what3words,
    this.what3wordsjson,
    this.zipCode,
    this.serviceName,
    this.description,
    this.imageName,
    this.isactive,
    this.isdeleted,
    this.userStatus,
    this.equipmentArr,
    this.profilePhotoUrl,
    this.paymentMethodList,
    this.typeName,
    this.paymentMethods,
    this.certificateUrl,
    this.specialtyfileUrl,
    this.registrationfileUrl,
    this.showStatus,
    this.appointmentDate,
  });

  BookAppointmentResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    parentId = json['parent_id'] as int?;
    firstName = json['first_name'] as String?;
    lastName = json['last_name'] as String?;
    userName = json['user_name'] as String?;
    email = json['email'] as String?;
    phoneNumber = json['phone_number'] as String?;
    age = json['age'] as int?;
    dob = json['dob'] as String?;
    gender = json['gender'] as int?;
    roleType = json['role_type'] as int?;
    profilePhoto = json['profile_photo'] as String?;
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
    userId = json['user_id'] as int?;
    drType = json['dr_type'] as int?;
    type = json['type'] as int?;
    certificateAwardingUniversity = json['certificate_awarding_university'] as String?;
    specialityDiploma = json['speciality_diploma'] as String?;
    copyOfRegistration = json['copy_of_registration'] as String?;
    medicalLicenseNumber = json['medical_license_number'] as String?;
    dateOfRegistration = json['date_of_registration'] as String?;
    registrationNo = json['registration_no'] as String?;
    experience = json['experience'] as String?;
    feesAmount = json['fees_amount'] as int?;
    availabilityTimeFrom = json['availability_time_from'] as String?;
    areaOfCoverage = json['area_of_coverage'] as String?;
    currentClinicHospital = json['current_clinic_hospital'] as String?;
    willingToServeAs = json['willing_to_serve_as'] as String?;
    serveAsEmergencyDoctor = json['serve_as_emergency_doctor'] as int?;
    equipment = json['equipment'] as String?;
    briefSummary = json['brief_summary'] as String?;
    termsAndConditions = json['terms_and_conditions'] as String?;
    profileToken = json['profile_token'] as String?;
    linkSentAt = json['link_sent_at'] as String?;
    languages = json['languages'] as String?;
    tokenExpirationTime = json['token_expiration_time'] as int?;
    partnerReferenceCode = json['partner_reference_code'] as String?;
    doctorInformationId = json['doctor_information_id'] as int?;
    w3wLatitude = json['w3w_latitude'] as String?;
    w3wLongitude = json['w3w_longitude'] as String?;
    w3wAddress = json['w3w_address'] as String?;
    fullAddress = json['full_address'] as String?;
    address = json['address'] as String?;
    address2 = json['address2'] as String?;
    area = json['area'] as String?;
    city = json['city'] as String?;
    country = json['country'] as String?;
    state = json['state'] as String?;
    latitude = json['latitude'] as String?;
    longitude = json['longitude'] as String?;
    longOrg = json['long_org'] as String?;
    what3words = json['what3words'] as String?;
    what3wordsjson = json['what3wordsjson'] as String?;
    zipCode = json['zip_code'] as String?;
    serviceName = json['service_name'] as String?;
    description = json['description'] as String?;
    imageName = json['image_name'] as String?;
    isactive = json['isactive'] as int?;
    isdeleted = json['isdeleted'] as int?;
    userStatus = json['userStatus'] as int?;
    equipmentArr = (json['equipmentArr'] as List?)?.map((dynamic e) => EquipmentArr.fromJson(e as Map<String,dynamic>)).toList();
    profilePhotoUrl = json['profile_photo_url'] as String?;
    paymentMethodList = (json['paymentMethodList'] as Map<String,dynamic>?) != null ? PaymentMethodList.fromJson(json['paymentMethodList'] as Map<String,dynamic>) : null;
    typeName = json['type_name'] as String?;
    paymentMethods = (json['paymentMethods'] as List?)?.map((dynamic e) => PaymentMethods.fromJson(e as Map<String,dynamic>)).toList();
    certificateUrl = json['certificate_url'] as String?;
    specialtyfileUrl = json['specialtyfile_url'];
    registrationfileUrl = json['registrationfile_url'];
    showStatus = json['showStatus'] as String?;
    appointmentDate = json['appointment_date'] as String?;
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
    json['dr_type'] = drType;
    json['type'] = type;
    json['certificate_awarding_university'] = certificateAwardingUniversity;
    json['speciality_diploma'] = specialityDiploma;
    json['copy_of_registration'] = copyOfRegistration;
    json['medical_license_number'] = medicalLicenseNumber;
    json['date_of_registration'] = dateOfRegistration;
    json['registration_no'] = registrationNo;
    json['experience'] = experience;
    json['fees_amount'] = feesAmount;
    json['availability_time_from'] = availabilityTimeFrom;
    json['area_of_coverage'] = areaOfCoverage;
    json['current_clinic_hospital'] = currentClinicHospital;
    json['willing_to_serve_as'] = willingToServeAs;
    json['serve_as_emergency_doctor'] = serveAsEmergencyDoctor;
    json['equipment'] = equipment;
    json['brief_summary'] = briefSummary;
    json['terms_and_conditions'] = termsAndConditions;
    json['profile_token'] = profileToken;
    json['link_sent_at'] = linkSentAt;
    json['languages'] = languages;
    json['token_expiration_time'] = tokenExpirationTime;
    json['partner_reference_code'] = partnerReferenceCode;
    json['doctor_information_id'] = doctorInformationId;
    json['w3w_latitude'] = w3wLatitude;
    json['w3w_longitude'] = w3wLongitude;
    json['w3w_address'] = w3wAddress;
    json['full_address'] = fullAddress;
    json['address'] = address;
    json['address2'] = address2;
    json['area'] = area;
    json['city'] = city;
    json['country'] = country;
    json['state'] = state;
    json['latitude'] = latitude;
    json['longitude'] = longitude;
    json['long_org'] = longOrg;
    json['what3words'] = what3words;
    json['what3wordsjson'] = what3wordsjson;
    json['zip_code'] = zipCode;
    json['service_name'] = serviceName;
    json['description'] = description;
    json['image_name'] = imageName;
    json['isactive'] = isactive;
    json['isdeleted'] = isdeleted;
    json['userStatus'] = userStatus;
    json['equipmentArr'] = equipmentArr?.map((e) => e.toJson()).toList();
    json['profile_photo_url'] = profilePhotoUrl;
    json['paymentMethodList'] = paymentMethodList?.toJson();
    json['type_name'] = typeName;
    json['paymentMethods'] = paymentMethods?.map((e) => e.toJson()).toList();
    json['certificate_url'] = certificateUrl;
    json['specialtyfile_url'] = specialtyfileUrl;
    json['registrationfile_url'] = registrationfileUrl;
    json['showStatus'] = showStatus;
    json['appointment_date'] = appointmentDate;
    return json;
  }
}

class EquipmentArr {
  int? id;
  String? equipmentName;

  EquipmentArr({
    this.id,
    this.equipmentName,
  });

  EquipmentArr.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    equipmentName = json['equipment_name'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['equipment_name'] = equipmentName;
    return json;
  }
}

class PaymentMethodList {
  dynamic bankDetails;
  dynamic cardDetails;
  NumberDetails? numberDetails;
  dynamic upiDetails;

  PaymentMethodList({
    this.bankDetails,
    this.cardDetails,
    this.numberDetails,
    this.upiDetails,
  });

  PaymentMethodList.fromJson(Map<String, dynamic> json) {
    bankDetails = json['bankDetails'];
    cardDetails = json['cardDetails'];
    numberDetails = (json['numberDetails'] as Map<String,dynamic>?) != null ? NumberDetails.fromJson(json['numberDetails'] as Map<String,dynamic>) : null;
    upiDetails = json['upiDetails'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['bankDetails'] = bankDetails;
    json['cardDetails'] = cardDetails;
    json['numberDetails'] = numberDetails?.toJson();
    json['upiDetails'] = upiDetails;
    return json;
  }
}

class NumberDetails {
  int? id;
  int? userId;
  int? paymentMethodId;
  String? mobileNumber;
  int? isdeleted;
  int? isDefault;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  NumberDetails({
    this.id,
    this.userId,
    this.paymentMethodId,
    this.mobileNumber,
    this.isdeleted,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  NumberDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    userId = json['user_id'] as int?;
    paymentMethodId = json['payment_method_id'] as int?;
    mobileNumber = json['mobile_number'] as String?;
    isdeleted = json['isdeleted'] as int?;
    isDefault = json['is_default'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['user_id'] = userId;
    json['payment_method_id'] = paymentMethodId;
    json['mobile_number'] = mobileNumber;
    json['isdeleted'] = isdeleted;
    json['is_default'] = isDefault;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['deleted_at'] = deletedAt;
    return json;
  }
}

class PaymentMethods {
  int? id;
  String? paymentMethodType;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  PaymentMethods({
    this.id,
    this.paymentMethodType,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  PaymentMethods.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    paymentMethodType = json['payment_method_type'] as String?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['payment_method_type'] = paymentMethodType;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['deleted_at'] = deletedAt;
    return json;
  }
}