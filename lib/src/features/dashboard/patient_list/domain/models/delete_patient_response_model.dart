class DeletePatientResponseModel {
  String? status;
  String? message;

  DeletePatientResponseModel({
    this.status,
    this.message,
  });

  DeletePatientResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    message = json['message'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['message'] = message;
    return json;
  }
}
