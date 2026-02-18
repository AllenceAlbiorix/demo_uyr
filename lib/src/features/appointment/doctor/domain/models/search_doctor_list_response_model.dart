class SearchDoctorListResponseModel {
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
  int? totalCharge;
  int? typeSpecialist;

  SearchDoctorListResponseModel({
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
    this.totalCharge,
    this.typeSpecialist,
  });

  SearchDoctorListResponseModel.fromJson(Map<String, dynamic> json) {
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
    totalCharge = json['total_charge'] as int?;
    typeSpecialist = json['type_specialist'] as int?;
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
    json['total_charge'] = totalCharge;
    json['type_specialist'] = typeSpecialist;
    return json;
  }
}

class Data {
  int? id;
  String? status;
  dynamic profilePhoto;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  int? type;
  int? feesAmount;
  int? userId;
  String? partnerReferenceCode;
  String? latitude;
  String? longitude;
  String? address;
  int? serveAsEmergencyDoctor;
  double? distance;
  int? reviewCount;
  int? averageRating;
  String? typeName;
  String? profilePhotoUrl;
  dynamic charge;
  String? appointmentBookingType;
  int? isFavoriteDoctor;
  int? isAvailable_timeslot;

  Data({
    this.id,
    this.status,
    this.profilePhoto,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.type,
    this.feesAmount,
    this.userId,
    this.partnerReferenceCode,
    this.latitude,
    this.longitude,
    this.address,
    this.serveAsEmergencyDoctor,
    this.distance,
    this.reviewCount,
    this.averageRating,
    this.typeName,
    this.profilePhotoUrl,
    this.charge,
    this.appointmentBookingType,
    this.isFavoriteDoctor,
      this.isAvailable_timeslot});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    status = json['status'] as String?;
    profilePhoto = json['profile_photo'];
    firstName = json['first_name'] as String?;
    lastName = json['last_name'] as String?;
    phoneNumber = json['phone_number'] as String?;
    type = json['type'] as int?;
    feesAmount = json['fees_amount'] as int?;
    userId = json['user_id'] as int?;
    partnerReferenceCode = json['partner_reference_code'] as String?;
    latitude = json['latitude'] as String?;
    longitude = json['longitude'] as String?;
    address = json['address'] as String?;
    serveAsEmergencyDoctor = json['serve_as_emergency_doctor'] as int?;
    distance = (json['distance'] as num?)?.toDouble();
    reviewCount = json['review_count'] as int?;
    averageRating = (json['average_rating'] as num?)?.toInt();
    typeName = json['type_name'] as String?;
    profilePhotoUrl = json['profile_photo_url'] as String?;
    charge = json['charge'];
    appointmentBookingType = json['appointment_booking_type'] as String?;
    isFavoriteDoctor = json['isFavoriteDoctor'] as int?;
    isAvailable_timeslot = json['isAvailable_timeslot'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['status'] = status;
    json['profile_photo'] = profilePhoto;
    json['first_name'] = firstName;
    json['last_name'] = lastName;
    json['phone_number'] = phoneNumber;
    json['type'] = type;
    json['fees_amount'] = feesAmount;
    json['user_id'] = userId;
    json['partner_reference_code'] = partnerReferenceCode;
    json['latitude'] = latitude;
    json['longitude'] = longitude;
    json['address'] = address;
    json['serve_as_emergency_doctor'] = serveAsEmergencyDoctor;
    json['distance'] = distance;
    json['review_count'] = reviewCount;
    json['average_rating'] = averageRating;
    json['type_name'] = typeName;
    json['profile_photo_url'] = profilePhotoUrl;
    json['charge'] = charge;
    json['appointment_booking_type'] = appointmentBookingType;
    json['isFavoriteDoctor'] = isFavoriteDoctor;
    json['isAvailable_timeslot'] = isAvailable_timeslot;
    return json;
  }
}

class Links {
  dynamic url;
  String? label;
  bool? active;

  Links({
    this.url,
    this.label,
    this.active,
  });

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'] as String?;
    active = json['active'] as bool?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['url'] = url;
    json['label'] = label;
    json['active'] = active;
    return json;
  }
}