import 'package:auto_route/auto_route.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';

import 'app_route_enum.dart';

@AutoRouterConfig()
class AppAutoRouter extends $AppAutoRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          path: AppRouteEnum.SplashScreen.path,
          page: SplashRoute.page,
          initial: true,
        ),
        AutoRoute(path: AppRouteEnum.SignUpScreen.path, page: SignUpRoute.page),
        AutoRoute(
            path: AppRouteEnum.TermsConditionsScreen.path,
            page: TermsConditionsRoute.page),
        AutoRoute(path: AppRouteEnum.SignInScreen.path, page: SignInRoute.page),
        AutoRoute(
          path: AppRouteEnum.OnBoardingScreen.path,
          page: OnboardingRoute.page,
        ),
        AutoRoute(
            path: AppRouteEnum.DashboardScreen.path, page: DashboardRoute.page),
        AutoRoute(
          path: AppRouteEnum.DoctorAppointment.path,
          page: DoctorAppointment.page,
        ),
        AutoRoute(
          path: AppRouteEnum.ForgotPasswordScreen.path,
          page: ForgotPasswordRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.ForgotPasswordScreen.path,
          page: ForgotPasswordRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.PatientListScreen.path,
          page: PatientListRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.PatientListViewScreen.path,
          page: PatientListViewRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.OtpVerificationScreen.path,
          page: OtpVerificationRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.DoctorListScreen.path,
          page: DoctorListRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.AddPatientScreen.path,
          page: AddPatientRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.DoctorAppointmentDetailScreen.path,
          page: DoctorAppointmentDetailRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.FavoriteDoctorScreen.path,
          page: FavoriteDoctorRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.FavoriteDoctorDetailScreen.path,
          page: FavoriteDoctorDetailRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.AppointmentListScreen.path,
          page: AppointmentListRoute.page,
        ),
        AutoRoute(
          path: AppRouteEnum.SearchDoctorScreen.path,
          page: SearchDoctorRoute.page,
        ),
        AutoRoute(
            path: AppRouteEnum.FavoriteDoctorMoreDetails.path,
            page: FavoriteDoctorMoreDetails.page),
        AutoRoute(
            path: AppRouteEnum.CheckoutScreen.path, page: CheckoutRoute.page),
        AutoRoute(
            path: AppRouteEnum.MainProfilePagScreen.path,
            page: MainProfilePagRoute.page),
        AutoRoute(
            path: AppRouteEnum.EditProfileScreen.path,
            page: EditProfileRoute.page),
        AutoRoute(
            path: AppRouteEnum.ProfileDetailsScreen.path,
            page: ProfileDetailsRoute.page),
        AutoRoute(
            path: AppRouteEnum.ChangePassswordScreen.path,
            page: ChangePassswordRoute.page),
        AutoRoute(
            path: AppRouteEnum.AboutUsScreen.path, page: AboutUsRoute.page),
        AutoRoute(
            path: AppRouteEnum.CareersScreen.path, page: CareersRoute.page),
        AutoRoute(
            path: AppRouteEnum.ContactUsScreen.path, page: ContactUsRoute.page),
        AutoRoute(
            path: AppRouteEnum.ArticlesScreen.path, page: ArticlesRoute.page),
        AutoRoute(
            path: AppRouteEnum.SummaryDetailScreen.path,
            page: SummaryDetailRoute.page),
    AutoRoute(
        path: AppRouteEnum.ResetPasswordScreen.path,
        page: ResetPasswordRoute.page),
      ];
}
