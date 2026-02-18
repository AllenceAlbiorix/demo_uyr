
class CreateAppointmentRequestModel {
  final int typeSpecialist;
  final String? dateOfSuggest;
  final String toTime;
  final String fromTime;
  final String healthSpecialist;
  final int visitType;
  final String reason;
  final List<String> medicalHistory;
  final String description;
  final int medicalRecommendation;
  final int patientId;
  final String bookingFor;
  final String bookingType;
  final String appointmentBookingType;
  final bool serveAsEmergencyDoctor; // new key

  CreateAppointmentRequestModel({
    required this.typeSpecialist,
    required this.dateOfSuggest,
    required this.toTime,
    required this.fromTime,
    required this.healthSpecialist,
    required this.visitType,
    required this.reason,
    required this.medicalHistory,
    required this.description,
    required this.medicalRecommendation,
    required this.patientId,
    required this.bookingFor,
    required this.bookingType,
    required this.appointmentBookingType,
    this.serveAsEmergencyDoctor = false, // default false
  });

  Map<String, dynamic> toFormData() {
    return {
      "type_specialist": typeSpecialist,
      "date_of_suggest": dateOfSuggest,
      "to_time": toTime,
      "from_time": fromTime,
      "health_specialist": healthSpecialist,
      "visit_type": visitType,
      "reason": reason,
      "medical_history": medicalHistory,
      "description": description,
      "medical_recommendation": medicalRecommendation,
      "patient_id": patientId,
      "booking_for": bookingFor,
      "booking_type": bookingType,
      "appointment_booking_type": appointmentBookingType,
      "serve_as_emergency_doctor": serveAsEmergencyDoctor, // included in request
    };
  }
}