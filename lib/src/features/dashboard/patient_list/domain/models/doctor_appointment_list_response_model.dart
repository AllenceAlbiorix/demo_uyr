class DoctorAppointmentListResponseModel {
  List<dynamic>? medicalReportsData;
  PatientData? patientData;
  List<AppointmentData>? appointmentData;
  List<dynamic>? patientPrescriptions;
  String? status;

  DoctorAppointmentListResponseModel({
    this.medicalReportsData,
    this.patientData,
    this.appointmentData,
    this.patientPrescriptions,
    this.status,
  });

  DoctorAppointmentListResponseModel.fromJson(Map<String, dynamic> json) {
    medicalReportsData = json['medicalReportsData'] as List?;
    patientData = (json['patientData'] as Map<String, dynamic>?) != null
        ? PatientData.fromJson(json['patientData'] as Map<String, dynamic>)
        : null;
    appointmentData = (json['appointmentData'] as List?)
        ?.map(
            (dynamic e) => AppointmentData.fromJson(e as Map<String, dynamic>))
        .toList();
    patientPrescriptions = json['patientPrescriptions'] as List?;
    status = json['status'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['medicalReportsData'] = medicalReportsData;
    json['patientData'] = patientData?.toJson();
    json['appointmentData'] = appointmentData?.map((e) => e.toJson()).toList();
    json['patientPrescriptions'] = patientPrescriptions;
    json['status'] = status;
    return json;
  }
}

class PatientData {
  String? fullName;
  String? email;
  String? phoneNumber;
  int? age;
  String? address;
  int? patientId;
  String? dateOfBirth;

  PatientData({
    this.fullName,
    this.email,
    this.phoneNumber,
    this.age,
    this.address,
    this.patientId,
    this.dateOfBirth,
  });

  PatientData.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'] as String?;
    email = json['email'] as String?;
    phoneNumber = json['phone_number'] as String?;
    age = json['age'] as int?;
    address = json['address'] as String?;
    patientId = json['patient_id'] as int?;
    dateOfBirth = json['date_of_birth'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['full_name'] = fullName;
    json['email'] = email;
    json['phone_number'] = phoneNumber;
    json['age'] = age;
    json['address'] = address;
    json['patient_id'] = patientId;
    json['date_of_birth'] = dateOfBirth;
    return json;
  }
}

class AppointmentData {
  String? appointmentDate;
  String? appointmentTime;
  int? feesAmount;
  String? bookingFor;
  String? doctortype;
  String? doctorName;
  int? doctorId;
  String? status;
  int? id;
  String? profile_photo_url;
  String? ref_no;

  AppointmentData({
    this.appointmentDate,
    this.appointmentTime,
    this.feesAmount,
    this.bookingFor,
    this.doctortype,
    this.doctorName,
    this.doctorId,
    this.status,
    this.id,
      this.profile_photo_url,
      this.ref_no});

  AppointmentData.fromJson(Map<String, dynamic> json) {
    appointmentDate = json['appointment_date'] as String?;
    appointmentTime = json['appointment_time'] as String?;
    feesAmount = (json['fees_amount'] as num?)?.toInt();
    ;
    bookingFor = json['booking_for'] as String?;
    doctortype = json['doctortype'] as String?;
    doctorName = json['doctorName'] as String?;
    doctorId = json['doctor_id'] as int?;
    status = json['status'] as String?;
    id = json['id'] as int?;
    profile_photo_url = json['profile_photo_url'] as String?;
    ref_no = json['ref_no'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['appointment_date'] = appointmentDate;
    json['appointment_time'] = appointmentTime;
    json['fees_amount'] = feesAmount;
    json['booking_for'] = bookingFor;
    json['doctortype'] = doctortype;
    json['doctorName'] = doctorName;
    json['doctor_id'] = doctorId;
    json['status'] = status;
    json['id'] = id;
    json['profile_photo_url'] = profile_photo_url;
    json['ref_no'] = ref_no;
    return json;
  }
}
