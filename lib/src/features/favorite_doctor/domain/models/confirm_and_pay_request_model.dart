class ConfirmAndPayRequestModel {
  String? id;
  String? fname;
  String? lname;
  String? phone;
  String? email;
  String? paymentType;
  String? itemOrder;
  int? appointmentId;
  int? patientId;
  String? totalAmount;
  int? totalCost;

  ConfirmAndPayRequestModel({
    this.id,
    this.fname,
    this.lname,
    this.phone,
    this.email,
    this.paymentType,
    this.itemOrder,
    this.appointmentId,
    this.patientId,
    this.totalAmount,
    this.totalCost,
  });

  ConfirmAndPayRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String?;
    fname = json['fname'] as String?;
    lname = json['lname'] as String?;
    phone = json['phone'] as String?;
    email = json['email'] as String?;
    paymentType = json['payment_type'] as String?;
    itemOrder = json['item_order'] as String?;
    appointmentId = json['appointment_id'] as int?;
    patientId = json['patient_id'] as int?;
    totalAmount = json['totalAmount'] as String?;
    totalCost = json['totalCost'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['fname'] = fname;
    json['lname'] = lname;
    json['phone'] = phone;
    json['email'] = email;
    json['payment_type'] = paymentType;
    json['item_order'] = itemOrder;
    json['appointment_id'] = appointmentId;
    json['patient_id'] = patientId;
    json['totalAmount'] = totalAmount;
    json['totalCost'] = totalCost;
    return json;
  }
}