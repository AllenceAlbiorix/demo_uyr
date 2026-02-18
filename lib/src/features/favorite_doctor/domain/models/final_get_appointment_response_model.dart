class FinalGetAppointmentResponseModel {
  AppointmentData? appointmentData;
  String? status;

  FinalGetAppointmentResponseModel({
    this.appointmentData,
    this.status,
  });

  FinalGetAppointmentResponseModel.fromJson(Map<String, dynamic> json) {
    appointmentData = (json['appointmentData'] as Map<String,dynamic>?) != null ? AppointmentData.fromJson(json['appointmentData'] as Map<String,dynamic>) : null;
    status = json['status'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['appointmentData'] = appointmentData?.toJson();
    json['status'] = status;
    return json;
  }
}

class AppointmentData {
  String? doctortype;
  String? patientName;
  String? appointmentDate;
  String? appointmentTime;
  int? feesAmount;
  String? doctorName;
  int? id;
  int? doctorInformationID;
  int? patientID;
  int? doctorSuggestId;
  String? bookingType;
  String? doctorAddress;
  String? patientAddress;
  String? typeSpecialist;
  String? visitType;
  String? reason;
  String? medicalHistory;
  String? description;
  String? appointmentBookingType;
  int? medicalRecommendation;

  AppointmentData({
    this.doctortype,
    this.patientName,
    this.appointmentDate,
    this.appointmentTime,
    this.feesAmount,
    this.doctorName,
    this.id,
    this.doctorInformationID,
    this.patientID,
    this.doctorSuggestId,
    this.bookingType,
    this.doctorAddress,
    this.patientAddress,
    this.typeSpecialist,
    this.visitType,
    this.reason,
    this.medicalHistory,
    this.description,
    this.appointmentBookingType,
    this.medicalRecommendation,
  });

  AppointmentData.fromJson(Map<String, dynamic> json) {
    doctortype = json['doctortype'] as String?;
    patientName = json['patientName'] as String?;
    appointmentDate = json['appointment_date'] as String?;
    appointmentTime = json['appointment_time'] as String?;
    feesAmount = (json['fees_amount'] as num).toInt();
    doctorName = json['doctorName'] as String?;
    id = json['id'] as int?;
    doctorInformationID = json['doctor_informationID'] as int?;
    patientID = json['patientID'] as int?;
    doctorSuggestId = json['doctor_suggest_id'] as int?;
    bookingType = json['booking_type'] as String?;
    doctorAddress = json['doctor_address'] as String?;
    patientAddress = json['patient_address'] as String?;
    typeSpecialist = json['type_specialist'] as String?;
    visitType = json['visit_type'] as String?;
    reason = json['reason'] as String?;
    medicalHistory = json['medical_history'] as String?;
    description = json['description'] as String?;
    appointmentBookingType = json['appointment_booking_type'] as String?;
    medicalRecommendation = json['medical_recommendation'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['doctortype'] = doctortype;
    json['patientName'] = patientName;
    json['appointment_date'] = appointmentDate;
    json['appointment_time'] = appointmentTime;
    json['fees_amount'] = feesAmount;
    json['doctorName'] = doctorName;
    json['id'] = id;
    json['doctor_informationID'] = doctorInformationID;
    json['patientID'] = patientID;
    json['doctor_suggest_id'] = doctorSuggestId;
    json['booking_type'] = bookingType;
    json['doctor_address'] = doctorAddress;
    json['patient_address'] = patientAddress;
    json['type_specialist'] = typeSpecialist;
    json['visit_type'] = visitType;
    json['reason'] = reason;
    json['medical_history'] = medicalHistory;
    json['description'] = description;
    json['appointment_booking_type'] = appointmentBookingType;
    json['medical_recommendation'] = medicalRecommendation;
    return json;
  }
}