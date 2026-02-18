import 'package:uyr_doctor/src/core/helper/helper.dart';

const String svgPath = "assets/svg_images/";
const String imagePath = "assets/images/";
const String defaultStr = "-";
const String appName = "UYR Doctors";
const String defaultpatient = "default.png";
const String logo = "uyr_logo.png";
const String google_icon = "google_icon.svg";
const String apple_icon = "apple_icon.svg";
const String facebook_icon = "facebook_icon.svg";
const String friend1 = "friend-1.png";
const String friend2 = "friend2.png";
const String doctor_boy = "doctor_boy.png";
const String doctor_girl = "doctor_girl.png";
const String euro = "€";
const String second_slider = "third_slider.png";
const String third_slider = "slider_two.png";
const String favorite_one = "favorite_one.jpg";
const String doctor_about = "doctor_about.png";
const String splash_bg = "splashbg.png";
const String doctor_bg = "doctorBG.png";
const String doctor_icon = "doctor_icon.png";
const String nurse_icon = "nurse_icon.png";
const String medical_appointment = "medical-appointment.png";
const String bottom_profile = "bottom_profile.png";
const String bottom_patient = "botoom_patient.png";
const String bottom_Home = "home.png";
const String about_us = "about_us.jpg";
const String fav = "fav.png";
const String banner1 = "banner1.jpg";
const String banner2 = "banner2.jpg";
const String banner3 = "banner3.jpg";
const String error = "error";
const String google_map_api = "AIzaSyDoemwz8m5uBvjunbMetekrTyZYRyZaoH8";

final List<Map<String, String>> patients = [
  {
    'id': 'P00152',
    'name': 'Mambol Muma',
    'email': 'MMuma@gmail.com',
    'phone': '7954 323422',
    'status': 'Active',
    'Dob': '1977-02-12',
    'age': '48',
    'address': 'Ahmedabad, Gujarat',
    "image": Helper.getImagePath(friend1)
  },
  {
    'id': 'P00151',
    'name': 'Ngang Muma',
    'email': 'Nmuma@gmail.com',
    'phone': '234-567-8956',
    'status': 'Active',
    'Dob': '1980-02-12',
    'age': '52',
    'address': 'Sanand, Gujarat',
    "image": Helper.getImagePath(friend2)
  },
];
const String fontFamily = "Poppins";

final PatientViewTabTitles = ['Appointment', 'Prescriptions', 'Medical Report'];
final AppointmentStatusTitles = ['Accept', 'Reject', 'Pending', 'completed'];

final List<Map<String, String>> PatientViewAppointment = [
  {
    'Date': '02 May,2025',
    'Time': '7:18 AM',
    'Doctor Name': 'Dr herry piter',
    'Fees': '500',
    'Status': 'Pending',
    "image": Helper.getImagePath(doctor_boy),
    "first Name": 'Dr herry',
    "last Name": "piter",
    "user Name": "Herry Piter",
    "Email": "herry@yopmail.com",
    "Phone No": "7874482517",
    "Age": "18",
    "Gender": "Male",
    "Address": "sanand,gujrat",
    "Address2": "gujrat",
    "Area": "Sanand, Gujarat",
    "City": "Sanand",
    "State": "Gujrat",
    "Country": "IN",
    "Zip Code": "380050",
    "Latitude": "22.991955",
    "Longitude": "72.377299",
    "Type": "1",
    "Date of Registration": "20024-04-17",
    "Years of Experience": "12",
    "clinic/hospital": "U.N.Mehhta",
    "Doctors availability": "",
    "Service provided": "",
    "Equipment": "",
    "serve as": "",
    "Area Coverage": ""
  },
  {
    'Date': '28 April,2025',
    'Time': '10:34 AM',
    'Doctor Name': 'demo Nurse',
    'Fees': '5000',
    'Status': 'Pending',
    "image": Helper.getImagePath(doctor_girl),
    "first Name": 'demo',
    "last Name": "Nurse",
    "user Name": "demo Nurse",
    "Email": "Nurse@yopmail.com",
    "Phone No": "7874482517",
    "Age": "20",
    "Gender": "FeMale",
    "Address": "sanand,gujrat",
    "Address2": "gujrat",
    "Area": "Sanand, Gujarat",
    "City": "Sanand",
    "State": "Gujrat",
    "Contry": "IN",
    "Zip Code": "380050",
    "Latitude": "22.991955",
    "Longitude": "72.377299",
    "Type": "1",
    "Date of Registration": "20024-04-17",
    "Years of Experience": "12",
    "clinic/hospital": "U.N.Mehhta",
    "Doctors availability": "",
    "Service provided": "",
    "Equipment": "",
    "serve as": "",
    "Area Coverage": ""
  },
];

final List<String> bannerItems = [
  Helper.getImagePath(banner1),
  Helper.getImagePath(banner2),
  Helper.getImagePath(banner3),
];

final List<Map<String, String>> appointmentList = [
  {
    "image": Helper.getImagePath(doctor_girl),
    'Appointment id': '338',
    'Date': '15 May,2025',
    'Appointment Time': '9:30 AM',
    'Doctor Name': 'Dr Peter Mancho',
    'patient Name': 'Mambo1 Muma',
    'charges': '116.03 €',
    'Booking Type': 'Normal',
    'status': 'Pending',
    'payment status': 'COMPLETED'
  },
  {
    "image": Helper.getImagePath(doctor_boy),
    'Appointment id': '340',
    'Date': '14 May,2025',
    'Appointment Time': '6:58 AM',
    'Doctor Name': 'Dr Peter Mancho',
    'patient Name': 'Mambo1 Muma',
    'charges': '264.53 €',
    'Booking Type': 'Emergency',
    'status': 'Completed',
    'payment status': 'PENDING'
  },
  {
    "image": Helper.getImagePath(doctor_girl),
    'Appointment id': '342',
    'Date': '25 April,2025',
    'Appointment Time': '10:00 AM',
    'Doctor Name': '	Dr herry piter',
    'patient Name': 'Ngang Muma',
    'charges': '111.74 €',
    'Booking Type': 'Emergency',
    'status': 'Accept',
    'payment status': 'PENDING'
  },
  {
    "image": Helper.getImagePath(doctor_boy),
    'Appointment id': '344',
    'Date': '23 April,2025',
    'Appointment Time': '12:00 AM',
    'Doctor Name': '	Dr jack piter',
    'patient Name': 'jacky mumba',
    'charges': '120.74 €',
    'Booking Type': 'Normal',
    'status': 'Reject',
    'payment status': 'PENDING'
  },
];

final List<Map<String, String>> nurseAppointmentList = [
  {
    "image": Helper.getImagePath(doctor_girl),
    'Appointment id': '340',
    'Date': '15 May,2025',
    'Appointment Time': '9:30 AM',
    'Doctor Name': 'Dr Rectal Mancho',
    'patient Name': 'Mambo1 Muma',
    'charges': '116.03 €',
    'Booking Type': 'Normal',
    'status': 'Pending',
    'payment status': 'COMPLETED'
  },
  {
    "image": Helper.getImagePath(doctor_girl),
    'Appointment id': '345',
    'Date': '14 May,2025',
    'Appointment Time': '6:58 AM',
    'Doctor Name': 'Dr zoyi Mancho',
    'patient Name': 'Mambo1 Muma',
    'charges': '264.53 €',
    'Booking Type': 'Emergency',
    'status': 'Completed',
    'payment status': 'PENDING'
  },
  {
    "image": Helper.getImagePath(doctor_girl),
    'Appointment id': '348',
    'Date': '25 April,2025',
    'Appointment Time': '10:00 AM',
    'Doctor Name': '	Dr kathrin piter',
    'patient Name': 'Ngang Muma',
    'charges': '111.74 €',
    'Booking Type': 'Emergency',
    'status': 'Accept',
    'payment status': 'PENDING'
  },
  {
    "image": Helper.getImagePath(doctor_girl),
    'Appointment id': '3',
    'Date': '23 April,2025',
    'Appointment Time': '12:00 AM',
    'Doctor Name': '	Dr laxy piter',
    'patient Name': 'jacky mumba',
    'charges': '120.74 €',
    'Booking Type': 'Normal',
    'status': 'Reject',
    'payment status': 'PENDING'
  },
];

final List<Map<String, String>> AppointmentData = [
  {
    'Date': '02 May,2025',
    'Appointment Date': '14 May,2016',
    'Appointment Time': '12:34 AM',
    'Doctor Name': 'demo Nurse'
  },
  {
    'Date': '4 April,2025',
    'Appointment Date': '16 May,2025',
    'Appointment Time': '01:30 PM',
    'Doctor Name': 'Dr herry pite'
  },
];
final List<Map<String, dynamic>> tabletPrescriptions = [
  {
    'name': 'Paracetamol',
    'quantity': '10',
    'days': '5',
    'morning': true,
    'afternoon': false,
    'evening': true,
    'night': false,
    /* 'another':false*/
  },
  {
    'name': 'Amoxicillin',
    'quantity': '20',
    'days': '7',
    'morning': true,
    'afternoon': true,
    'evening': false,
    'night': false,
  },
  {
    'name': 'Ibuprofen',
    'quantity': '15',
    'days': '3',
    'morning': false,
    'afternoon': false,
    'evening': true,
    'night': true,
  },
  {
    'name': 'Vitamin C',
    'quantity': '30',
    'days': '10',
    'morning': true,
    'afternoon': true,
    'evening': true,
    'night': true,
  },
  {
    'name': 'Ibuprofen',
    'quantity': '15',
    'days': '3',
    'morning': false,
    'afternoon': false,
    'evening': true,
    'night': true,
  },
  {
    'name': 'Vitamin C',
    'quantity': '30',
    'days': '10',
    'morning': true,
    'afternoon': true,
    'evening': true,
    'night': true,
  },
];

final List<Map<String, String>> PatientMedicalReport = [
  {
    'Date': '02 May,2025',
    'Description': 'nothing to say now',
    'Created': '12:34 AM',
    /*'Doctor Name':'demo Nurse'*/
  },
  {
    'Date': '4 April,2025',
    'Description': 'nothing to say now',
    'Created': '01:30 PM',
    /*'Doctor Name':'Dr herry pite'*/
  },
];
final List<Map<String, String>> favoriteDoctor = [
  {
    'name': 'Dr herry piter',
    'Patient name': 'sophie peter',
    'type': 'General Practitioner (GP)',
    'charges': '50 €',
    'available for': 'Normal & Emergency Services',
    'km away': '0.00',
    'language': "Spanish",
    "image": Helper.getImagePath(favorite_one),
    "Age": "28",
    "Gender": "Male",
    "Address": "surat,gujrat",
    "rating": "4",
    "Area": "surat, Gujarat",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "18",
    "clinic/hospital": "Apollo",
    "Doctors availability": "Yes",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Emergency",
    "full address":
        "304, Cedar Point Square, Finch Ave W, opposite Holiday Inn, Emery Village, Toronto, Ontario M9M 2Y1",
  },
  {
    'name': 'Gladys Alambi',
    'Patient name': 'peter jackson',
    'type': 'General Practitioner (GP)',
    'charges': '100€',
    'available for': 'Normal & Emergency Services',
    'km away': '100.00',
    'language': "French",
    "image": Helper.getImagePath(doctor_girl),
    "Age": "30",
    "rating": "4.5",
    "Gender": "Male",
    "Address": "ahmedabad,gujrat",
    "Area": "ahmedabad, Gujarat",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "18",
    "clinic/hospital": "Apollo",
    "Doctors availability": "Yes",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Emergency",
    "full address":
        "89, Silver Creek Heights, Richmond Rd, beside Marriott Hotel, West End, Ottawa, Ontario K2B 6R1",
  },
  {
    'name': ' rockey Mancho',
    'Patient name': 'Ngang Muma',
    'type': ' ',
    'charges': '1000€',
    'available for': '  Normal Services',
    'km away': '7578.31 ',
    'language': "English",
    "image": Helper.getImagePath(doctor_boy),
    "Age": "32",
    "rating": "3",
    "Gender": "Male",
    "Address": "gandhinagar,gujrat",
    "Area": "gandhinagar, Gujarat",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "16",
    "clinic/hospital": "U.N.Mehhta",
    "Doctors availability": "No",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Normal",
    "full address":
        "712 Maple Ridge Plaza, Bayview Ave, near Hilton Garden Inn, Downtown District, Toronto, Ontario M4N 2M9",
  },
];

final List<Map<String, String>> favoriteNurse = [
  {
    'name': 'Dr lexy piter',
    'Patient name': 'sophie peter',
    'type': 'General Practitioner (GP)',
    'charges': '50 €',
    'available for': 'Normal & Emergency Services',
    'km away': '0.00',
    'language': "English",
    "image": Helper.getImagePath(doctor_girl),
    "Age": "28",
    "Gender": "Male",
    "rating": "3.5",
    "Address": "surat,gujrat",
    "Area": "surat, Gujarat",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "18",
    "clinic/hospital": "Apollo",
    "Doctors availability": "Yes",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Emergency",
    "full address":
        "304, Cedar Point Square, Finch Ave W, opposite Holiday Inn, Emery Village, Toronto, Ontario M9M 2Y1",
  },
  {
    'name': 'Gladys Alambi',
    'Patient name': 'peter jackson',
    'type': 'General Practitioner (GP)',
    'charges': '200€',
    'available for': 'Normal & Emergency Services',
    'km away': '100.00',
    'language': "Spanish",
    "image": Helper.getImagePath(doctor_girl),
    "Age": "30",
    "Gender": "Male",
    "rating": "4",
    "Address": "ahmedabad,gujrat",
    "Area": "ahmedabad, Gujarat",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "18",
    "clinic/hospital": "Apollo",
    "Doctors availability": "Yes",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Emergency",
    "full address":
        "89, Silver Creek Heights, Richmond Rd, beside Marriott Hotel, West End, Ottawa, Ontario K2B 6R1",
  },
  {
    'name': ' moni Mancho',
    'Patient name': 'Ngang Muma',
    'type': ' ',
    'charges': '100€',
    'available for': '  Normal Services',
    'km away': '7578.31',
    'language': "French",
    "image": Helper.getImagePath(doctor_girl),
    "Age": "32",
    "Gender": "Male",
    "rating": "2",
    "Address": "gandhinagar,gujrat",
    "Area": "gandhinagar, Gujarat",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "16",
    "clinic/hospital": "U.N.Mehhta",
    "Doctors availability": "No",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Normal",
    "full address":
        "712 Maple Ridge Plaza, Bayview Ave, near Hilton Garden Inn, Downtown District, Toronto, Ontario M4N 2M9",
  },
];

final List<Map<String, String>> doctorProfileDetail = [
  {
    'name': 'Dr herry piter',
    'Patient name': 'sophie peter',
    'type': 'neurologist',
    'charges': '50 €',
    'available for': 'Normal & Emergency Services',
    'km away': '100.0',
    'language': "Spanish",
    "image": Helper.getImagePath(favorite_one),
    "first Name": 'Dr herry',
    "rating": "3.2",
    "last Name": "piter",
    "user Name": "Herry Piter",
    "Email": "herry@yopmail.com",
    "Phone No": "7874482517",
    "Age": "22",
    "Gender": "Male",
    "Address": "sanand,gujrat",
    "Address2": "gujrat",
    "Area": "Sanand, Gujarat",
    "City": "Sanand",
    "State": "Gujrat",
    "Country": "IN",
    "Zip Code": "380050",
    "Latitude": "22.991955",
    "Longitude": "72.377299",
    "Type": "1",
    "Date of Registration": "20024-04-17",
    "Years of Experience": "10",
    "clinic/hospital": "Apollo",
    "Doctors availability": "not",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "23 May,2025",
    "Time": "5:30 PM",
    "Booking Type": "Emergency",
    "full address":
        "712 Maple Ridge Plaza, Bayview Ave, near Hilton Garden Inn, Downtown District, Toronto, Ontario M4N 2M"
  },
  {
    'name': 'Gladys Alambi',
    'Patient name': 'peter jackson',
    'type': 'neurologist',
    'charges': '200€',
    'available for': 'Normal & Emergency Services',
    'km away': '70.0',
    'language': "Hindi",
    "image": Helper.getImagePath(doctor_girl),
    "first Name": 'Dr Gladys',
    "last Name": "Alambi",
    "user Name": "Gladys Alambi",
    "Email": "glady@yopmail.com",
    "Phone No": "7974582515",
    "Age": "24",
    "Gender": "FeMale",
    "Address": "ahmedabad,gujrat",
    "Address2": "gujrat",
    "rating": "3.5",
    "Area": "ahmedabad, Gujarat",
    "City": "ahmedabad",
    "State": "Gujrat",
    "Country": "IN",
    "Zip Code": "380055",
    "Latitude": "22.991955",
    "Longitude": "72.377299",
    "Type": "1",
    "Date of Registration": "20024-04-24",
    "Years of Experience": "10",
    "clinic/hospital": "U.N.Mehhta",
    "Doctors availability": "",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "22 May,2025",
    "Time": "6:30 PM",
    "Booking Type": "Normal",
    "full address":
        "712 Maple Ridge Plaza, Bayview Ave, near Hilton Garden Inn, Downtown District, Toronto, Ontario M4N 2M9"
  },
  {
    'name': ' rockey Mancho',
    'Patient name': 'Ngang Muma',
    'type': 'General Practitioner (GP) ',
    'charges': '1000€',
    'available for': '  Normal Services',
    'km away': '80',
    'language': "English",
    "image": Helper.getImagePath(doctor_boy),
    "first Name": 'Dr rockey',
    "last Name": "Mancho",
    "user Name": "rockey Mancho",
    "Email": "rocky@yopmail.com",
    "Phone No": "7874482517",
    "Age": "28",
    "rating": "4.5",
    "Gender": "Male",
    "Address": "gandhinagar,gujrat",
    "Address2": "gujrat",
    "Area": "gandhinagar, Gujarat",
    "City": "gandhinagar",
    "State": "Gujrat",
    "Country": "IN",
    "Zip Code": "380058",
    "Latitude": "22.991955",
    "Longitude": "72.377299",
    "Type": "2",
    "Date of Registration": "20024-04-20",
    "Years of Experience": "16",
    "clinic/hospital": "Civil",
    "Doctors availability": "",
    "Service provided": "",
    "Equipment": "",
    "serve as": "N/A",
    "Area Coverage": "N/A",
    "Date": "20 May,2025",
    "Time": "7:30 PM",
    "Booking Type": "Normal",
    "full address":
        "89, Silver Creek Heights, Richmond Rd, beside Marriott Hotel, West End, Ottawa, Ontario K2B 6R1"
  },
];

enum AppointmentStatus {
  Pending,
  Completed,
  Accept,
  Reject,
  Cancelled,
  Refunded
}

String statusToString(AppointmentStatus status) {
  switch (status) {
    case AppointmentStatus.Pending:
      return 'Pending';
    case AppointmentStatus.Completed:
      return 'Completed';
    case AppointmentStatus.Accept:
      return 'Accept';
    case AppointmentStatus.Reject:
      return 'Reject';
    case AppointmentStatus.Cancelled:
      return 'Cancelled';
    case AppointmentStatus.Refunded:
      return 'Refunded';
  }
}

final List<Map<String, String>> doctor = [
  {
    'id': 'P00152',
    'name': 'Mambol Muma',
    'email': 'MMuma@gmail.com',
    'phone': '+44 7954 323422',
    'status': 'Active',
  },
  {
    'id': 'P00151',
    'name': 'Ngang Muma',
    'email': 'Nmuma@gmail.com',
    'phone': '234-567-8956',
    'status': 'Active',
  },
  {
    'id': 'P00151',
    'name': 'Ngang Muma',
    'email': 'Nmuma@gmail.com',
    'phone': '234-567-8956',
    'status': 'Active',
  },
];
