class FavoriteDoctorResponseModel {
  int? currentPage;
  List<FavoriteData>? data;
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

  FavoriteDoctorResponseModel({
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

  FavoriteDoctorResponseModel.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'] as int?;
    data = (json['data'] as List?)
        ?.map((dynamic e) => FavoriteData.fromJson(e as Map<String, dynamic>))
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

class FavoriteData {
  String? bookingType;
  int? doctorAddrId;
  int? doctorId;
  String? doctorLatitude;
  String? doctorLongitude;
  int? feeAmount;
  String? firstName;
  int? id;
  String? lastName;
  int? patientId;
  List<PatientArr>? patientArr;
  List<dynamic>? patients;
  String? profilePhoto;
  String? profilePhotoUrl;
  int? serveAsEmergencyDoctor;
  int? type;
  String? typeName;
  int? userId;
  int? isFavoriteDoctor;
  String? doctor_address;
  String? doctor_address2;
  String? brief_summary;
  String? languages;
  dynamic fee_amount_normal;
  dynamic fee_amount_emergency;

  FavoriteData({
    this.bookingType,
    this.doctorAddrId,
    this.doctorId,
    this.doctorLatitude,
    this.doctorLongitude,
    this.feeAmount,
    this.firstName,
    this.id,
    this.lastName,
    this.patientId,
    this.patientArr,
    this.patients,
    this.profilePhoto,
    this.profilePhotoUrl,
    this.serveAsEmergencyDoctor,
    this.type,
    this.typeName,
    this.userId,
    this.isFavoriteDoctor,
    this.doctor_address,
    this.doctor_address2,
    this.brief_summary,
      this.languages,
      this.fee_amount_normal,
      this.fee_amount_emergency});

  FavoriteData.fromJson(Map<String, dynamic> json) {
    bookingType = json['booking_type'] as String?;
    doctorAddrId = json['doctor_addr_id'] as int?;
    doctorId = json['doctor_id'] as int?;
    doctorLatitude = json['doctor_latitude'] as String?;
    doctorLongitude = json['doctor_longitude'] as String?;
    feeAmount = (json['fee_amount'] as num?)?.toInt();
    firstName = json['first_name'] as String?;
    id = json['id'] as int?;
    lastName = json['last_name'] as String?;
    patientId = json['patient_id'] as int?;
    patientArr = (json['patientArr'] as List?)
        ?.map((dynamic e) => PatientArr.fromJson(e as Map<String, dynamic>))
        .toList();
    patients = json['patients'] as List?;
    profilePhoto = json['profile_photo'] as String?;
    profilePhotoUrl = json['profile_photo_url'] as String?;
    serveAsEmergencyDoctor = json['serve_as_emergency_doctor'] as int?;
    type = json['type'] as int?;
    typeName = json['type_name'] as String?;
    doctor_address = json['doctor_address'] as String?;
    doctor_address2 = json['doctor_address2'] as String?;
    brief_summary = json['brief_summary'] as String?;
    languages = json['languages'] as String?;
    fee_amount_normal = json['fee_amount_normal'];
    fee_amount_emergency = json['fee_amount_emergency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['booking_type'] = bookingType;
    json['doctor_addr_id'] = doctorAddrId;
    json['doctor_id'] = doctorId;
    json['doctor_latitude'] = doctorLatitude;
    json['doctor_longitude'] = doctorLongitude;
    json['fee_amount'] = feeAmount;
    json['first_name'] = firstName;
    json['id'] = id;
    json['last_name'] = lastName;
    json['patient_id'] = patientId;
    json['patientArr'] = patientArr?.map((e) => e.toJson()).toList();
    json['patients'] = patients;
    json['profile_photo'] = profilePhoto;
    json['profile_photo_url'] = profilePhotoUrl;
    json['serve_as_emergency_doctor'] = serveAsEmergencyDoctor;
    json['type'] = type;
    json['type_name'] = typeName;
    json['user_id'] = userId;
    json['is_favorite_doctor'] = isFavoriteDoctor;
    json['doctor_address'] = doctor_address;
    json['doctor_address2'] = doctor_address2;
    json['brief_summary'] = brief_summary;
    json['languages'] = languages;
    json['fee_amount_normal'] = fee_amount_normal;
    json['fee_amount_emergency'] = fee_amount_emergency;
    return json;
  }
}

class PatientArr {
  double? distance;
  String? firstName;
  String? lastName;
  int? patientId;
  String? patientLatitude;
  String? patientLongitude;
  int? userId;

  PatientArr({
    this.distance,
    this.firstName,
    this.lastName,
    this.patientId,
    this.patientLatitude,
    this.patientLongitude,
    this.userId,
  });

  PatientArr.fromJson(Map<String, dynamic> json) {
    distance = (json['distance'] as num?)?.toDouble();
    firstName = json['first_name'] as String?;
    lastName = json['last_name'] as String?;
    patientId = json['patient_id'] as int?;
    patientLatitude = json['patient_latitude'] as String?;
    patientLongitude = json['patient_longitude'] as String?;
    userId = json['user_id'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['distance'] = distance;
    json['first_name'] = firstName;
    json['last_name'] = lastName;
    json['patient_id'] = patientId;
    json['patient_latitude'] = patientLatitude;
    json['patient_longitude'] = patientLongitude;
    json['user_id'] = userId;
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
