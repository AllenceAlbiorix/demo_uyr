class PaymentTypeResponseModel {
  String? status;
  Data? data;

  PaymentTypeResponseModel({
    this.status,
    this.data,
  });

  PaymentTypeResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    data = (json['data'] as Map<String,dynamic>?) != null ? Data.fromJson(json['data'] as Map<String,dynamic>) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['status'] = status;
    json['data'] = data?.toJson();
    return json;
  }
}

class Data {
  String? charge;
  String? platformCharge;

  Data({
    this.charge,
    this.platformCharge,
  });

  Data.fromJson(Map<String, dynamic> json) {
    charge = json['charge'] as String?;
    platformCharge = json['platform_charge'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['charge'] = charge;
    json['platform_charge'] = platformCharge;
    return json;
  }
}