class ConfirmAndPayResponseModel {
  String? status;
  String? url;

  ConfirmAndPayResponseModel({
    this.status,
    this.url,
  });

  ConfirmAndPayResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    url = json['url'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['url'] = url;
    return json;
  }
}