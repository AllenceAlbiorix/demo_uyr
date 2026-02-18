class DoctorAppointmentListDetailResponseModel {
  DoctorData? doctorData;
  AppointmentData? appointmentData;
  String? status;

  DoctorAppointmentListDetailResponseModel({
    this.doctorData,
    this.appointmentData,
    this.status,
  });

  DoctorAppointmentListDetailResponseModel.fromJson(Map<String, dynamic> json) {
    doctorData = (json['doctorData'] as Map<String, dynamic>?) != null
        ? DoctorData.fromJson(json['doctorData'] as Map<String, dynamic>)
        : null;
    appointmentData = (json['appointmentData'] as Map<String, dynamic>?) != null
        ? AppointmentData.fromJson(
            json['appointmentData'] as Map<String, dynamic>)
        : null;
    status = json['status'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['doctorData'] = doctorData?.toJson();
    json['appointmentData'] = appointmentData?.toJson();
    json['status'] = status;
    return json;
  }
}

class DoctorData {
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
  dynamic profileToken;
  dynamic linkSentAt;
  dynamic languages;
  dynamic tokenExpirationTime;
  dynamic partnerReferenceCode;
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
  String? profilePhotoUrl;

  DoctorData({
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
    this.profilePhotoUrl,
  });

  DoctorData.fromJson(Map<String, dynamic> json) {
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
    certificateAwardingUniversity =
        json['certificate_awarding_university'] as String?;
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
    profileToken = json['profile_token'];
    linkSentAt = json['link_sent_at'];
    languages = json['languages'];
    tokenExpirationTime = json['token_expiration_time'];
    partnerReferenceCode = json['partner_reference_code'];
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
    profilePhotoUrl = json['profile_photo_url'] as String?;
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
    json['profile_photo_url'] = profilePhotoUrl;
    return json;
  }
}

class AppointmentData {
  int? id;
  String? status;
  int? patientId;
  String? appointmentDate;
  String? appointmentTime;
  int? doctorId;
  String? userName;

  AppointmentData({
    this.id,
    this.status,
    this.patientId,
    this.appointmentDate,
    this.appointmentTime,
    this.doctorId,
    this.userName,
  });

  AppointmentData.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    status = json['status'] as String?;
    patientId = json['patient_id'] as int?;
    appointmentDate = json['appointment_date'] as String?;
    appointmentTime = json['appointment_time'] as String?;
    doctorId = json['doctor_id'] as int?;
    userName = json['user_name'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['status'] = status;
    json['patient_id'] = patientId;
    json['appointment_date'] = appointmentDate;
    json['appointment_time'] = appointmentTime;
    json['doctor_id'] = doctorId;
    json['user_name'] = userName;
    return json;
  }
}
