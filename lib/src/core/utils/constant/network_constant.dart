/*const String baseApiUrl = "https://kite.kagi.com/";*/



/*final String baseApiUrl = "${EnvironmentConfig.baseUrl}";*/

String postSignInApi() => "api/login";

String postSignUpApi() => "api/registerDoctor";

String postForgetPasswordApi() => "api/forgotPassword";

String sendOtpApi() => "api/sendOtp";

String verifyOtApi() => "api/verifyOtp";

String getUserApi() => "api/get_user";

String resetPasswordApi() => "api/resetPassword";

String getPatientListApi() => "api/patients";

String getDoctorAppointmentListApi(int patientId) =>
    "/api/patients/details/$patientId";

String getDoctorAppointmentListDetailApi(
    int appointmentId, String bookingFor) =>
    "api/patients/$bookingFor/$appointmentId";

String DeletePatientListItemApi(int? patientId) => "/api/patients/$patientId";

String getPatientDetailApi(int patientId) =>
    "/api/patients/$patientId";


String getAppointmentListApi(int pageNo) => "api/appointment/patientDoctorAppointment/status?page=$pageNo";

String getNurseAppointmentListApi(int pageNo) =>
    "api/appointment/patientNurseAppointment/status?page=$pageNo";

String addPatientApi() => "api/patients";

String editPatient(int patientId) => "api/patients/updatePatients/$patientId";

String logoutApi() => "api/logout";

String aboutUSApi() => "api/front/gethomePageData";

String PostEditProfileApi() => "api/settings/save_profile";

String ChangePasswordApi(int userId) => "api/users/changePassword/$userId";

String PostContactUsApi() => "api/front/insertContactus";

String PostCareersApi() => "api/front/insertCareerForm";

String getBookingListDropdownDetail() => "api/getPatientsList";

String PostBookingRequestApi() => "api/patients/bookingRequest";

String getSearchDoctorApi() => "api/patient/searchDoctor";

String getSearchNurseApi() => "api/patient/searchNurse";

String deleteFavoriteDoctor(int doctorId, int patientId, String action) =>
    "api/favoriteStatusChange?doctor_id=$doctorId&patient_id=$patientId&action=$action&appointment_booking_type=undefined";

String getFavoriteDoctorListApi() => "api/getFavoriteDoctorList";

String BookAppointmentDoctor(int doctorId)=>"api/doctor/$doctorId";

String BookAppointmentNurse(int doctorId)=>"api/nurse/$doctorId";

String timesloatApi() => "api/doctors/doctor_booking_slot";

String finalCreateAppointmentData() => "api/appointment/create_appointment";

String getFavoriteNurseListApi() => "api/getFavoriteNurseList";

String getFinalAppointmentDetailApi(int createAppointmentId) => "api/appointment/getBookingData/$createAppointmentId";

String confirmAndPayApi() => "api/payment/order_payment?isMobile=1";

String getEditappointmentData(int appointmentId) => "api/patient/getbookingRequest/$appointmentId";


String paymentTypeApi(String paymentType)  => "api/manageWebsite/payment/charges/$paymentType";

doPaymentApi() => "api/doPayment";

doStripPaymentApi() => "api/stripeSuccess";

String getAppointmentFiveData() => "api/appointments/latest";

String getEmergencyPolicyApi() => "api/manageWebsite/emergencyBookingPolicyedit/7";








