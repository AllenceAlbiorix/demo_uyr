class AppointmentListResponseModel {
  int? currentPage;
  List<Data>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  AppointmentListResponseModel({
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

  AppointmentListResponseModel.fromJson(Map<String, dynamic> json) {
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
    nextPageUrl = json['next_page_url'] as String?;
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
  String? appointmentDate;
  String? refNo;
  String? appointmentTime;
  int? id;
  String? status;
  String? pdfFile;
  int? type;
  double? totalFees;
  double? amount;
  dynamic amendFees;
  String? bookingType;
  String? drStatus;
  String? drFname;
  String? drLname;
  String? pFname;
  String? pLname;
  int? doctorId;
  dynamic partnerCode;
  String? paymentStatus;
  String? paypalStatus;
  String? mdFname;
  String? mdLname;
  String? doctortype;
  String? doctorName;
  String? patientName;
  String? mediatorDoctorName;
  String? filePath;
  String? bloodtestreport_url;
  String? othertestreport_url;
  String? bloodtestreport;
  String? othertestreport;
  String? comment;
  String? profile_photo_url;

  String? pdfToken;

  Data({
    this.appointmentDate,
    this.refNo,
    this.appointmentTime,
    this.id,
    this.status,
    this.pdfFile,
    this.type,
    this.totalFees,
    this.amount,
    this.amendFees,
    this.bookingType,
    this.drStatus,
    this.drFname,
    this.drLname,
    this.pFname,
    this.pLname,
    this.doctorId,
    this.partnerCode,
    this.paymentStatus,
    this.paypalStatus,
    this.mdFname,
    this.mdLname,
    this.doctortype,
    this.doctorName,
    this.patientName,
    this.mediatorDoctorName,
    this.filePath,
    this.pdfToken,
    this.bloodtestreport_url,
    this.othertestreport_url,
    this.bloodtestreport,
    this.othertestreport,
    this.comment,
    this.profile_photo_url
  });

  Data.fromJson(Map<String, dynamic> json) {
    appointmentDate = json['appointment_date'] as String?;
    refNo = json['ref_no'] as String?;
    appointmentTime = json['appointment_time'] as String?;
    id = json['id'] as int?;
    status = json['status'] as String?;
    pdfFile = json['pdf_file'] as String?;
    type = json['type'] as int?;
    totalFees = (json['total_fees'] as num?)?.toDouble();
    amount = (json['amount'] as num?)?.toDouble();
    amendFees = (json['amend_fees'] as num?)?.toDouble();
    bookingType = json['booking_type'] as String?;
    drStatus = json['dr_status'] as String?;
    drFname = json['drFname'] as String?;
    drLname = json['drLname'] as String?;
    pFname = json['pFname'] as String?;
    pLname = json['pLname'] as String?;
    doctorId = json['doctor_id'] as int?;
    partnerCode = json['partner_code'];
    paymentStatus = json['payment_status'] as String?;
    paypalStatus = json['paypal_status'] as String?;
    mdFname = json['mdFname'] as String?;
    mdLname = json['mdLname'] as String?;
    doctortype = json['doctortype'] as String?;
    doctorName = json['doctorName'] as String?;
    patientName = json['patientName'] as String?;
    mediatorDoctorName = json['mediatorDoctorName'] as String?;
    filePath = json['file_path'] as String?;
    bloodtestreport_url = json['bloodtestreport_url'] as String?;
    othertestreport_url = json['othertestreport_url'] as String?;
    bloodtestreport = json['bloodtestreport'] as String?;
    othertestreport = json['othertestreport'] as String?;
    pdfToken = json['pdf_token'] as String?;
    comment = json['comment'] as String?;
    profile_photo_url = json['profile_photo_url'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['appointment_date'] = appointmentDate;
    json['ref_no'] = refNo;
    json['appointment_time'] = appointmentTime;
    json['id'] = id;
    json['status'] = status;
    json['pdf_file'] = pdfFile;
    json['type'] = type;
    json['total_fees'] = totalFees;
    json['amount'] = amount;
    json['amend_fees'] = amendFees;
    json['booking_type'] = bookingType;
    json['dr_status'] = drStatus;
    json['drFname'] = drFname;
    json['drLname'] = drLname;
    json['pFname'] = pFname;
    json['pLname'] = pLname;
    json['doctor_id'] = doctorId;
    json['partner_code'] = partnerCode;
    json['payment_status'] = paymentStatus;
    json['paypal_status'] = paypalStatus;
    json['mdFname'] = mdFname;
    json['mdLname'] = mdLname;
    json['doctortype'] = doctortype;
    json['doctorName'] = doctorName;
    json['patientName'] = patientName;
    json['mediatorDoctorName'] = mediatorDoctorName;
    json['file_path'] = filePath;
    json['bloodtestreport_url'] = bloodtestreport_url;
    json['othertestreport_url'] = othertestreport_url;
    json['bloodtestreport'] = bloodtestreport;
    json['othertestreport'] = othertestreport;
    json['pdf_token'] = pdfToken;
    json['comment'] = comment;
    json['profile_photo_url'] = profile_photo_url;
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
