

enum AppRouteEnum {
  OnBoardingScreen,
  SplashScreen,
  SignUpScreen,
  SignInScreen,
  DoctorAppointment,
  ForgotPasswordScreen,
  PatientListScreen,
  PatientListViewScreen,
  OtpVerificationScreen,
  DashboardScreen,
  DoctorListScreen,
  AddPatientScreen,
  DoctorAppointmentDetailScreen,
  FavoriteDoctorScreen,
  FavoriteDoctorDetailScreen,
  AppointmentListScreen,
  SearchDoctorScreen,
  FavoriteDoctorMoreDetails,
  CheckoutScreen,
  MainProfilePagScreen,
  EditProfileScreen,
  ProfileDetailsScreen,
  ChangePassswordScreen,
  AboutUsScreen,
  CareersScreen,
  ContactUsScreen,
  ArticlesScreen,
  TermsConditionsScreen,
  SummaryDetailScreen,
  ResetPasswordScreen,
}


extension AppRouteExtension on AppRouteEnum {
  String get path {
    switch (this) {
      case AppRouteEnum.SplashScreen:;
      return "/SplashScreen";
      case AppRouteEnum.OnBoardingScreen:;
      return "/OnBoardingScreen";
      case AppRouteEnum.SignUpScreen:;
      return "/SignUpScreen";
      case AppRouteEnum.SignInScreen:;
      return "/SignInScreen";
      case AppRouteEnum.DoctorAppointment:;
      return "/DoctorAppointment";
      case AppRouteEnum.ForgotPasswordScreen:
        return "/ForgotPasswordScreen";
      case AppRouteEnum.PatientListScreen:
        return "/PatientListScreen";
      case AppRouteEnum.PatientListViewScreen:
        return "/PatientListViewScreen";
      case AppRouteEnum.OtpVerificationScreen:
        return "/OtpVerificationScreen";
      case AppRouteEnum.DashboardScreen:
        return "/DashboardScreen";
      case AppRouteEnum.DoctorListScreen:
        return"/DoctorListScreen";
      case AppRouteEnum.AddPatientScreen:
        return "/AddPatientScreen";
      case AppRouteEnum.DoctorAppointmentDetailScreen:
        return "/DoctorAppointmentDetailScreen";
      case AppRouteEnum.FavoriteDoctorScreen:
        return "/FavoriteDoctorScreen";
      case AppRouteEnum.FavoriteDoctorDetailScreen:
        return "/FavoriteDoctorDetailScreen";
      case AppRouteEnum.AppointmentListScreen:
        return "/AppointmentListScreen";
      case AppRouteEnum.SearchDoctorScreen:
        return "/SearchDoctorScreen";
      case AppRouteEnum.FavoriteDoctorMoreDetails:
        return "/FavoriteDoctorMoreDetails";
      case AppRouteEnum.CheckoutScreen:
        return "/CheckoutScreen";
      case AppRouteEnum.MainProfilePagScreen:
        return "/MainProfilePagScreen";
      case AppRouteEnum.EditProfileScreen:
        return "/EditProfileScreen";
      case AppRouteEnum.ProfileDetailsScreen:
        return "/ProfileDetailsScreen";
      case AppRouteEnum.ChangePassswordScreen:
        return "/ChangePassswordScreen";
      case AppRouteEnum.AboutUsScreen:
        return "/AboutUsScreen";
      case AppRouteEnum.CareersScreen:
        return "/CareersScreen";
      case AppRouteEnum.ContactUsScreen:
        return "/ContactUsScreen";
      case AppRouteEnum.ArticlesScreen:
        return "/ArticlesScreen";
      case AppRouteEnum.TermsConditionsScreen:
        return "/TermsConditionsScreen";
      case AppRouteEnum.SummaryDetailScreen:
        return "/SummaryDetailScreen";
      case AppRouteEnum.ResetPasswordScreen:
        return "/ResetPasswordScreen";
    }
  }
}
