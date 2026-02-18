class GetEditAppointmentResponseData {
  int? id;
  int? patientId;
  int? userId;
  int? typeSpecialist;
  String? dateOfSuggest;
  String? toTime;
  String? fromTime;
  String? healthSpecialist;
  int? visitType;
  int? medicalRecommendation;
  String? medicalReportAttachment;
  String? reason;
  String? medicalHistory;
  String? description;
  String? appointmentsStatus;
  String? bookingType;
  String? bookingFor;
  String? appointmentBookingType;
  String? createdAt;
  String? updatedAt;
  String? medicalReport;

  GetEditAppointmentResponseData({
    this.id,
    this.patientId,
    this.userId,
    this.typeSpecialist,
    this.dateOfSuggest,
    this.toTime,
    this.fromTime,
    this.healthSpecialist,
    this.visitType,
    this.medicalRecommendation,
    this.medicalReportAttachment,
    this.reason,
    this.medicalHistory,
    this.description,
    this.appointmentsStatus,
    this.bookingType,
    this.bookingFor,
    this.appointmentBookingType,
    this.createdAt,
    this.updatedAt,
      this.medicalReport});

  GetEditAppointmentResponseData.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    patientId = json['patient_id'] as int?;
    userId = json['user_id'] as int?;
    typeSpecialist = json['type_specialist'] as int?;
    dateOfSuggest = json['date_of_suggest'] as String?;
    toTime = json['to_time'] as String?;
    fromTime = json['from_time'] as String?;
    healthSpecialist = json['health_specialist'] as String?;
    visitType = json['visit_type'] as int?;
    medicalRecommendation = json['medical_recommendation'] as int?;
    medicalReportAttachment = json['medical_report_attachment'] as String?;
    reason = json['reason'] as String?;
    medicalHistory = json['medical_history'] as String?;
    description = json['description'] as String?;
    appointmentsStatus = json['appointments_status'] as String?;
    bookingType = json['booking_type'] as String?;
    bookingFor = json['booking_for'] as String?;
    appointmentBookingType = json['appointment_booking_type'] as String?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    medicalReport = json['medicalReport'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['patient_id'] = patientId;
    json['user_id'] = userId;
    json['type_specialist'] = typeSpecialist;
    json['date_of_suggest'] = dateOfSuggest;
    json['to_time'] = toTime;
    json['from_time'] = fromTime;
    json['health_specialist'] = healthSpecialist;
    json['visit_type'] = visitType;
    json['medical_recommendation'] = medicalRecommendation;
    json['medical_report_attachment'] = medicalReportAttachment;
    json['reason'] = reason;
    json['medical_history'] = medicalHistory;
    json['description'] = description;
    json['appointments_status'] = appointmentsStatus;
    json['booking_type'] = bookingType;
    json['booking_for'] = bookingFor;
    json['appointment_booking_type'] = appointmentBookingType;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['medicalReport'] = medicalReport;
    return json;
  }
}