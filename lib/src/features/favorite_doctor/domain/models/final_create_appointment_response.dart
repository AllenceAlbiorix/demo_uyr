class FinalCreateAppointmentResponse {
  int? appointmentId;
  int? pId;
  String? status;
  String? message;

  FinalCreateAppointmentResponse({
    this.appointmentId,
    this.pId,
    this.status,
    this.message,
  });

  FinalCreateAppointmentResponse.fromJson(Map<String, dynamic> json) {
    appointmentId = json['appointment_id'] as int?;
    pId = json['pId'] as int?;
    status = json['status'] as String?;
    message = json['message'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['appointment_id'] = appointmentId;
    json['pId'] = pId;
    json['status'] = status;
    json['message'] = message;
    return json;
  }
}