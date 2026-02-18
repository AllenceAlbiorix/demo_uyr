class LatestAppointmentResponseModel {
  Headers? headers;
  Original? original;
  dynamic exception;

  LatestAppointmentResponseModel({
    this.headers,
    this.original,
    this.exception,
  });

  LatestAppointmentResponseModel.fromJson(Map<String, dynamic> json) {
    headers = (json['headers'] as Map<String, dynamic>?) != null
        ? Headers.fromJson(json['headers'] as Map<String, dynamic>)
        : null;
    original = (json['original'] as Map<String, dynamic>?) != null
        ? Original.fromJson(json['original'] as Map<String, dynamic>)
        : null;
    exception = json['exception'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['headers'] = headers?.toJson();
    json['original'] = original?.toJson();
    json['exception'] = exception;
    return json;
  }
}

class Headers {
  Headers.fromJson(Map<String, dynamic> json) {}

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};

    return json;
  }
}

class Original {
  String? status;
  String? message;
  Data? data;

  Original({
    this.status,
    this.message,
    this.data,
  });

  Original.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    message = json['message'] as String?;
    data = (json['data'] as Map<String, dynamic>?) != null
        ? Data.fromJson(json['data'] as Map<String, dynamic>)
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['message'] = message;
    json['data'] = data?.toJson();
    return json;
  }
}

class Data {
  List<Doctors>? doctors;
  List<Nurses>? nurses;

  Data({
    this.doctors,
    this.nurses,
  });

  Data.fromJson(Map<String, dynamic> json) {
    doctors = (json['doctors'] as List?)
        ?.map((dynamic e) => Doctors.fromJson(e as Map<String, dynamic>))
        .toList();
    nurses = (json['nurses'] as List?)
        ?.map((dynamic e) => Nurses.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['doctors'] = doctors?.map((e) => e.toJson()).toList();
    json['nurses'] = nurses?.map((e) => e.toJson()).toList();
    return json;
  }
}

class Doctors {
  String? appointmentDate;
  String? refNo;
  String? appointmentTime;
  int? id;
  String? status;
  dynamic pdfFile;
  int? type;
  int? totalFees;
  String? amendFees;
  String? bookingType;
  String? drStatus;
  dynamic pdfToken;
  String? drFname;
  String? drLname;
  String? pFname;
  String? pLname;
  int? doctorId;
  String? partnerCode;
  String? paymentStatus;
  String? paypalStatus;
  String? paymentMode;
  double? amount;
  dynamic mdFname;
  dynamic mdLname;
  int? drUserId;
  dynamic comment;
  dynamic bloodtestreport;
  dynamic othertestreport;
  dynamic bookingID;
  String?profile_photo_url;

  Doctors({
    this.appointmentDate,
    this.refNo,
    this.appointmentTime,
    this.id,
    this.status,
    this.pdfFile,
    this.type,
    this.totalFees,
    this.amendFees,
    this.bookingType,
    this.drStatus,
    this.pdfToken,
    this.drFname,
    this.drLname,
    this.pFname,
    this.pLname,
    this.doctorId,
    this.partnerCode,
    this.paymentStatus,
    this.paypalStatus,
    this.paymentMode,
    this.amount,
    this.mdFname,
    this.mdLname,
    this.drUserId,
    this.comment,
    this.bloodtestreport,
    this.othertestreport,
    this.bookingID,
    this.profile_photo_url
  });


  Doctors.fromJson(Map<String, dynamic> json) {
    appointmentDate = json['appointment_date'] as String?;
    refNo = json['ref_no'] as String?;
    appointmentTime = json['appointment_time'] as String?;
    id = json['id'] as int?;
    status = json['status'] as String?;
    pdfFile = json['pdf_file'];
    type = json['type'] as int?;
    totalFees = (json['totalFees'] as num?)?.toInt();
    amendFees = json['amend_fees'] as String?;
    bookingType = json['booking_type'] as String?;
    drStatus = json['dr_status'] as String?;
    pdfToken = json['pdf_token'];
    drFname = json['drFname'] as String?;
    drLname = json['drLname'] as String?;
    pFname = json['pFname'] as String?;
    pLname = json['pLname'] as String?;
    doctorId = json['doctor_id'] as int?;
    partnerCode = json['partner_code'] as String?;
    paymentStatus = json['payment_status'] as String?;
    paypalStatus = json['paypal_status'] as String?;
    paymentMode = json['payment_mode'] as String?;
    amount = json['amount'] as double?;
    mdFname = json['mdFname'];
    mdLname = json['mdLname'];
    drUserId = json['dr_user_id'] as int?;
    comment = json['comment'];
    bloodtestreport = json['bloodtestreport'];
    othertestreport = json['othertestreport'];
    bookingID = json['bookingID'];
    profile_photo_url = json['profile_photo_url'];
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
    json['amend_fees'] = amendFees;
    json['booking_type'] = bookingType;
    json['dr_status'] = drStatus;
    json['pdf_token'] = pdfToken;
    json['drFname'] = drFname;
    json['drLname'] = drLname;
    json['pFname'] = pFname;
    json['pLname'] = pLname;
    json['doctor_id'] = doctorId;
    json['partner_code'] = partnerCode;
    json['payment_status'] = paymentStatus;
    json['paypal_status'] = paypalStatus;
    json['payment_mode'] = paymentMode;
    json['amount'] = amount;
    json['mdFname'] = mdFname;
    json['mdLname'] = mdLname;
    json['dr_user_id'] = drUserId;
    json['comment'] = comment;
    json['bloodtestreport'] = bloodtestreport;
    json['othertestreport'] = othertestreport;
    json['bookingID'] = bookingID;
    json['profile_photo_url'] = profile_photo_url;
    return json;
  }
}

class Nurses {
  String? appointmentDate;
  String? refNo;
  String? appointmentTime;
  int? id;
  String? status;
  dynamic pdfFile;
  int? type;
  double? totalFees;
  String? amendFees;
  String? bookingType;
  String? drStatus;
  dynamic pdfToken;
  String? drFname;
  String? drLname;
  String? pFname;
  String? pLname;
  int? doctorId;
  String? partnerCode;
  String? paymentStatus;
  String? paypalStatus;
  String? paymentMode;
  double? amount;
  String? mdFname;
  String? mdLname;
  int? drUserId;
  dynamic comment;
  dynamic bloodtestreport;
  dynamic othertestreport;
  dynamic bookingID;
  String?profile_photo_url;

  Nurses({
    this.appointmentDate,
    this.refNo,
    this.appointmentTime,
    this.id,
    this.status,
    this.pdfFile,
    this.type,
    this.totalFees,
    this.amendFees,
    this.bookingType,
    this.drStatus,
    this.pdfToken,
    this.drFname,
    this.drLname,
    this.pFname,
    this.pLname,
    this.doctorId,
    this.partnerCode,
    this.paymentStatus,
    this.paypalStatus,
    this.paymentMode,
    this.amount,
    this.mdFname,
    this.mdLname,
    this.drUserId,
    this.comment,
    this.bloodtestreport,
    this.othertestreport,
    this.bookingID,
    this.profile_photo_url
  });

  Nurses.fromJson(Map<String, dynamic> json) {
    appointmentDate = json['appointment_date'] as String?;
    refNo = json['ref_no'] as String?;
    appointmentTime = json['appointment_time'] as String?;
    id = json['id'] as int?;
    status = json['status'] as String?;
    pdfFile = json['pdf_file'];
    type = json['type'] as int?;
    totalFees = json['total_fees'] as double?;
    amendFees = json['amend_fees'] as String?;
    bookingType = json['booking_type'] as String?;
    drStatus = json['dr_status'] as String?;
    pdfToken = json['pdf_token'];
    drFname = json['drFname'] as String?;
    drLname = json['drLname'] as String?;
    pFname = json['pFname'] as String?;
    pLname = json['pLname'] as String?;
    doctorId = json['doctor_id'] as int?;
    partnerCode = json['partner_code'] as String?;
    paymentStatus = json['payment_status'] as String?;
    paypalStatus = json['paypal_status'] as String?;
    paymentMode = json['payment_mode'] as String?;
    amount = json['amount'] as double?;
    mdFname = json['mdFname'] as String?;
    mdLname = json['mdLname'] as String?;
    drUserId = json['dr_user_id'] as int?;
    comment = json['comment'];
    bloodtestreport = json['bloodtestreport'];
    othertestreport = json['othertestreport'];
    bookingID = json['bookingID'];
    profile_photo_url = json['profile_photo_url'];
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
    json['amend_fees'] = amendFees;
    json['booking_type'] = bookingType;
    json['dr_status'] = drStatus;
    json['pdf_token'] = pdfToken;
    json['drFname'] = drFname;
    json['drLname'] = drLname;
    json['pFname'] = pFname;
    json['pLname'] = pLname;
    json['doctor_id'] = doctorId;
    json['partner_code'] = partnerCode;
    json['payment_status'] = paymentStatus;
    json['paypal_status'] = paypalStatus;
    json['payment_mode'] = paymentMode;
    json['amount'] = amount;
    json['mdFname'] = mdFname;
    json['mdLname'] = mdLname;
    json['dr_user_id'] = drUserId;
    json['comment'] = comment;
    json['bloodtestreport'] = bloodtestreport;
    json['othertestreport'] = othertestreport;
    json['bookingID'] = bookingID;
    json['profile_photo_url'] = profile_photo_url;
    return json;
  }
}
