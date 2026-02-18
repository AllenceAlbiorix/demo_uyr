import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:uyr_doctor/app_notifier.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/add_patient/data/data_sources/remote/add_patient_impl_api.dart';
import 'package:uyr_doctor/src/features/add_patient/data/repositories/add_patient_repo.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/repositories/abstract_add_patient_repository.dart';
import 'package:uyr_doctor/src/features/add_patient/presentation/notifier/add_patient_notifier.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/data/data_sources/remote/get_search_doctor_list_impl_api.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/data/repositories/get_search_doctor_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/repositories/abstract_get_search_doctor_list_repository.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/book_appointment_notifier.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/search_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/auth/signup/data/data_sources/remote/signup_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/signup/data/repositories/signup_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/reposirories/abstract_signup_repository.dart';
import 'package:uyr_doctor/src/features/auth/terms_and_condition/presentation/notifier/terms_and_condition_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/data/data_sources/remote/get_appointment_list_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/data/repositories/get_appointment_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/repositories/abstract_get_appointment_list_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/home/notifier/bottom_navigation_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/data/repositories/get_patient_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/repositories/abstract_get_patient_list_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/notifier/patient_list_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/about_us_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/articles_screen_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/change_password_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/checkout_screen_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/logout_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/data/data_sources/get_favorite_doctor_list_impl_api.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/data/repositories/get_favorite_doctor_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/repositories/abstract_get_favorite_doctor_list_repository.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/time_sloat_notifier.dart';
import 'package:uyr_doctor/src/features/onboarding/presentation/notifier/onboarding_notifier.dart';
import 'package:uyr_doctor/src/features/splash/notifier/splash_notifier.dart';
import 'package:uyr_doctor/src/shared/data/data_sources/remote/get_user_impl_api.dart';
import 'package:uyr_doctor/src/shared/data/repositories/get_user_impl_repo.dart';
import 'package:uyr_doctor/src/shared/domain/repositories/abstract_get_user_repository.dart';
import 'package:uyr_doctor/src/shared/presentation/notifier/get_user_detail_notifier.dart';

import '../features/dashboard/patient_list/data/data_sources/remote/get_patient_list_impl_api.dart';

List<SingleChildWidget> getAppProviders() {
  return [
    Provider<ApiService>(
      create: (_) => ApiService(),
    ),
    Provider<SignupImplApi>(
      create: (context) => SignupImplApi(context.read<ApiService>()),
    ),
    Provider<AbstractSignUpRepository>(
      create: (context) => SignupRepoImpl(context.read<SignupImplApi>()),
    ),
    Provider<GetUserDetailImplApi>(
      create: (context) => GetUserDetailImplApi(context.read<ApiService>()),
    ),
    Provider<AbstractGetUserRepository>(
      create: (context) =>
          getUserImplRepo(context.read<GetUserDetailImplApi>()),
    ),
    Provider<GetPatientListImplApi>(
      create: (context) => GetPatientListImplApi(context.read<ApiService>()),
    ),
    Provider<AbstractGetPatientListRepository>(
      create: (context) =>
          getPatientListImplRepo(context.read<GetPatientListImplApi>()),
    ),
    Provider<GetAppointmentListImplApi>(
      create: (context) =>
          GetAppointmentListImplApi(context.read<ApiService>()),
    ),
    Provider<GetFavoriteDoctorListImplApi>(
      create: (context) =>
          GetFavoriteDoctorListImplApi(context.read<ApiService>()),
    ),
    Provider<AbstractGetAppointmentListRepository>(
      create: (context) =>
          GetAppointmentListImplRepo(context.read<GetAppointmentListImplApi>()),
    ),
    Provider<AddPatientImplApi>(
      create: (context) => AddPatientImplApi(context.read<ApiService>()),
    ),
    Provider<AbstractAddPatientRepository>(
      create: (context) =>
          AddPatientImplRepo(context.read<AddPatientImplApi>()),
    ),
    Provider<AbstractGetFavoriteDoctorListReository>(
      create: (context) => GetFavoriteDoctorListImplRepo(
          context.read<GetFavoriteDoctorListImplApi>()),
    ),
    Provider<getSearchDoctorListImplApi>(
      create: (context) =>
          getSearchDoctorListImplApi(context.read<ApiService>()),
    ),
    Provider<AbstractGetSearchDoctorListRepository>(
      create: (context) => GetSearchDoctorListImplRepo(
          context.read<getSearchDoctorListImplApi>()),
    ),
    ChangeNotifierProvider(create: (_) => GetUserDetailNotifier()),
    ChangeNotifierProvider(create: (_) => AppNotifier()),
    ChangeNotifierProvider(create: (_) => PatientListNotifier()),
    ChangeNotifierProvider(create: (_) => OnboardingNotifier()),
    ChangeNotifierProvider(create: (_) => BottomNavProvider()),
    ChangeNotifierProvider(create: (_) => FavoriteDoctorNotifier()),
    ChangeNotifierProvider(create: (_) => AppointmentNotifier()),
    ChangeNotifierProvider(create: (_) => SearchDoctorNotifier()),
    ChangeNotifierProvider(create: (_) => BookAppointmentNotifier()),
    ChangeNotifierProvider(create: (_) => TimeSloatApi()),
    ChangeNotifierProvider(
        create: (_) => ChangePasswordNotifier(sl<AbstractProfileRepository>())),
    ChangeNotifierProvider(create: (_) => ArticlesNotifier()),
    ChangeNotifierProvider(create: (_) => TermsAndConditionNotifier()),
    ChangeNotifierProvider(create: (_) => SplashNotifier()),
    ChangeNotifierProvider(create: (_) => CheckOutNotifier()),
    ChangeNotifierProvider(create: (_) => LogoutNotifier()),
    ChangeNotifierProvider(create: (_) => AboutUsNotifier()),
    ChangeNotifierProvider(create: (_) => FavoriteDoctorMoreNotifier()),
    ChangeNotifierProvider(
        create: (_) => AddPatientNotifier(sl<AbstractAddPatientRepository>()))
  ];
}
