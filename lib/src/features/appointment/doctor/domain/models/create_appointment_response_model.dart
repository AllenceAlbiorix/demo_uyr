class CreateAppointmentResponseModel {
  String? status;
  int? id;
  String? message;

  CreateAppointmentResponseModel({
    this.status,
    this.id,
    this.message,
  });

  CreateAppointmentResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    id = json['id'] as int?;
    message = json['message'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['id'] = id;
    json['message'] = message;
    return json;
  }
}
