import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/config/environment_config.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response_entity.dart';
import 'package:uyr_doctor/src/shared/domain/repositories/abstract_get_user_repository.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
// Assuming you're using service locator

class GetUserDetailNotifier extends ChangeNotifier {
  final AbstractGetUserRepository repository = sl<AbstractGetUserRepository>();

  GetUserDetailResponse? _userDetail;
  String? _errorMessage;
  bool _isLoading = false;

  GetUserDetailResponse? get userDetail => _userDetail;

  String? get errorMessage => _errorMessage;

  bool get isLoading => _isLoading;

  Future<void> fetchUserDetail(BuildContext context) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final objectBox = sl<ObjectBoxService>();
      final savedEnvUrl = objectBox.getEnvUrl();
      final currentEnvUrl = EnvironmentConfig.baseUrl;

      if (savedEnvUrl != null && savedEnvUrl != currentEnvUrl) {
        debugPrint(
            "⚠️ Environment URL changed: old=$savedEnvUrl, new=$currentEnvUrl");
        context.router.replaceAll([SignInRoute()]);
        await objectBox.clearAll();
        /*try {
          sl<ObjectBoxService>().saveEnvUrl(currentEnvUrl);
          debugPrint("✅ Saved current base URL to ObjectBox: $currentEnvUrl");
        } catch (e) {
          debugPrint("⚠️ Failed to save base URL: $e");
        }*/
        return; // Exit early since we logged out
      }
      final result = await repository.getUserDetail();

      result.fold(
        (failure) {
          _errorMessage = failure.errorMessage;
        },
        (response) {
          _userDetail = response;
          final entity = mapToEntity(response);
          objectBox.saveUser(entity);
          final saved = objectBox.getUser();
          debugPrint("✅ Saved user: ${saved?.email}");
        },
      );
    } catch (e) {
      _errorMessage = "Unexpected error: $e";
      debugPrint("❌ fetchUserDetail error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  GetUserDetailResponseEntity mapToEntity(GetUserDetailResponse response) {
    final entity = GetUserDetailResponseEntity()
      ..id = 0
      ..parentId = response.parentId
      ..firstName = response.firstName
      ..lastName = response.lastName
      ..userName = response.userName
      ..email = response.email
      ..phoneNumber = response.phoneNumber
      ..age = response.age
      ..dob = response.dob?.toString()
      ..gender = response.gender
      ..roleType = response.roleType
      ..profilePhoto = response.profilePhoto?.toString()
      ..status = response.status
      ..isDeleted = response.isDeleted
      ..isblocked = response.isblocked
      ..resetPasswordKey = response.resetPasswordKey
      ..verifyEmailSend = response.verifyEmailSend
      ..verificationToken = response.verificationToken?.toString()
      ..otp = response.otp?.toString()
      ..otpExpiredAt = response.otpExpiredAt?.toString()
      ..otpToken = response.otpToken?.toString()
      ..otpVerified = response.otpVerified
      ..createdAt = response.createdAt?.toString()
      ..updatedAt = response.updatedAt?.toString()
      ..deletedAt = response.deletedAt?.toString()
      ..title = response.title
      ..userId = response.id?.toString()
      ..referenceCode = response.referenceCode?.toString()
      ..fullAddress = response.fullAddress?.toString()
      ..address = response.address?.toString()
      ..address2 = response.address2?.toString()
      ..area = response.area?.toString()
      ..city = response.city?.toString()
      ..country = response.country?.toString()
      ..state = response.state?.toString()
      ..zipCode = response.zipCode?.toString()
      ..longitude = response.longitude?.toString()
      ..latitude = response.latitude?.toString()
      ..longOrg = response.longOrg?.toString()
      ..roleid = response.roleid
      ..doctor = response.doctor?.toString()
      ..countryIsoCode=response.countryIsoCode
      ..countryCode=response.countryCode
      ..profilePhotoUrl = response.profilePhotoUrl;

    // Add RoleEntity list from response.role
    if (response.role != null) {
      for (final r in response.role!) {
        final roleEntity = RoleEntity()
          ..id = 0
          ..title = r.title
          ..status = r.status
          ..createdAt = r.createdAt
          ..updatedAt = r.updatedAt;

        // Link back to user
        roleEntity.userDetail.target = entity;

        // Link PivotEntity
        if (r.pivot != null) {
          final pivotEntity = PivotEntity()
            ..id = 0
            ..userId = r.pivot?.userId
            ..roleId = r.pivot?.roleId;

          roleEntity.pivot.target = pivotEntity;
        }

        entity.role.add(roleEntity);
      }
    }
    return entity;
  }
}
