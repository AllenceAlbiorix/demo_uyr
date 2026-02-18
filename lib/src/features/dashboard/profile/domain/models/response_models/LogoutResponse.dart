class LogoutResponse {
  String? message;

  LogoutResponse({
    this.message,
  });

  LogoutResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['message'] = message;
    return json;
  }
}