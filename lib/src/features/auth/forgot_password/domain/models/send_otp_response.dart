class SendOtpResponse {
  String? status;
  String? message;
  String? resetPasswordKey;

  SendOtpResponse({
    this.status,
    this.message,
    this.resetPasswordKey,
  });

  SendOtpResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    message = json['message'] as String?;
    resetPasswordKey = json['resetPasswordKey'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['message'] = message;
    json['resetPasswordKey'] = resetPasswordKey;
    return json;
  }
}