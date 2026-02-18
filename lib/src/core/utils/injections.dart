import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uyr_doctor/src/features/add_patient/presentation/pages/add_patient_injection.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/pages/get_search_doctor_injection.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/reset_password_injections.dart';
import 'package:uyr_doctor/src/features/auth/signin/signin_injections.dart';
import 'package:uyr_doctor/src/features/auth/signup/signup_injection.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/pages/get_appointment_list_injection.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/pages/edit_profile_injection.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/pages/get_favorite_doctor_list_injection.dart';
import 'package:uyr_doctor/src/shared/presentation/get_user_detail_injection.dart';

import '../../../main.dart';
import '../../features/auth/forgot_password/presentation/pages/forget_password_injection.dart';
import '../../features/auth/otp_verification/presentation/pages/verify_otp_injection.dart';
import '../../features/dashboard/patient_list/presentation/pages/get_patient_list_injection.dart';
import '../../shared/app_injections.dart';
import '../network/dio_network.dart';
import '../network/web_service.dart';
import 'log/app_logger.dart';

typedef DependencyOverride = T Function<T>();

Future<void> initInjections({DependencyOverride? override}) async {
  sl.registerSingleton<CacheManager>(CacheManager(
    Config(
      'customCacheKey', // Unique cache key
      stalePeriod: const Duration(days: 3),
      maxNrOfCacheObjects: 20,
    ),
  ));
  await initSharedPrefsInjections();
  await initAppInjections();
  await initDioInjections(override: override);
  await signInInjection();
  await SignUpInjection();
  await GetUserInjection();
  await GetPatientListInjection();
  await EditProfileInjection();
  await GetAppointmentListInjection();
  await addPatientInjection();
  await ForgetPasswordInjection();
  await ResetPasswordInjection();
  await VerifyOtpInjection();
  await GetFavoriteDoctorListInjection();
  await GetSearchDoctorListInjection();

  /*
  await initNewsInjections();*/
  // await initArticlesInjections();
}

initSharedPrefsInjections() async {
  sl.registerSingletonAsync<SharedPreferences>(() async {
    return await SharedPreferences.getInstance();
  });
  await sl.isReady<SharedPreferences>();
}

Future<void> initDioInjections({DependencyOverride? override}) async {
  initRootLogger();
  sl.registerSingleton<DioNetwork>(override?.call<DioNetwork>() ?? DioNetwork());
  sl.registerSingleton<ApiService>(ApiService(dio: sl<DioNetwork>()));
  // DioNetwork.initDio();
}
