import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart' as Constants;
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/edit_profile_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/edit_profile_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response_entity.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class ProfileDetailsNotifier extends ChangeNotifier {
  final AbstractProfileRepository profileRepository;

  late final FormGroup form;
  EditProfileResponseModel? editProfileResponseModel;
  bool isSubmitting = false;

  String _countryCode = "+1";
  String _countryIsoCode = "US";
  String get countryCode => _countryCode;
  String get countryIsoCode => _countryIsoCode;

  ProfileDetailsNotifier(this.profileRepository) {
    final getUserDetail = sl<ObjectBoxService>().getUser();

    String? fullPhone = getUserDetail?.phoneNumber;

    if (fullPhone != null && fullPhone.isNotEmpty) {
      final rawPhone = fullPhone.replaceAll(" ", "");
      try {
        _countryCode = getUserDetail?.countryCode ?? "+1";
        _countryIsoCode = getUserDetail?.countryIsoCode ?? "US";
        fullPhone = rawPhone.replaceAll(getUserDetail?.countryCode ?? "+1", "");
      } on Exception catch (e) {
        _countryCode = "+1";
        _countryIsoCode = "US";
        fullPhone = rawPhone;
      }
    }

    form = FormGroup({
      'First Name': FormControl<String>(
        value: getUserDetail?.firstName,
        validators: [Validators.required],
      ),
      'Last Name': FormControl<String>(
        value: getUserDetail?.lastName,
        validators: [Validators.required],
      ),
      'Email': FormControl<String>(
        value: getUserDetail?.email,
        validators: [Validators.required],
      ),
      'Phone no': FormControl<PhoneNumber>(
          value: PhoneNumber(
              isoCode: IsoCode.values.firstWhere((test) => test.name == _countryIsoCode,
                  orElse: () => IsoCode.US),
              nsn: fullPhone ?? "")),
    });
  }

  void updateCountryCode(String code, String countryIso) {
    _countryCode = code;
    _countryIsoCode = countryIso;
    notifyListeners();
  }

  Future<void> submitProfileForm(BuildContext context) async {
    if (!form.valid) {
      form.markAllAsTouched();
      return;
    }

    final phone = (form.control('Phone no').value as PhoneNumber);
    // final fullPhoneNumber = "$_countryCode${phone.trim()}"; // same as AddPatientNotifier

    isSubmitting = true;
    notifyListeners();

    final request = editProfileRequestModel(
        first_name: form.control('First Name').value,
        last_name: form.control('Last Name').value,
        email: form.control('Email').value,
        phone_number: phone.international,
        country_code: "+${phone.countryCode}",
        country_iso_code: phone.isoCode.name);

    final result = await profileRepository.editProfile(request);

    isSubmitting = false;
    notifyListeners();

    result.fold((failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.errorMessage)),
      );
    }, (response) async {
      editProfileResponseModel = response;
      if (response.status?.contains(Constants.error) ?? false) {
        context.router.replace(ProfileDetailsRoute());
      } else {
        if (response.updatedRequest != null) {
          final entity = mapToEntityFromEditProfile(response);
          await sl<ObjectBoxService>().saveUser(entity);

          final saved = sl<ObjectBoxService>().getUser();
          print("✅ Updated user saved: ${saved?.email}");
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile updated successfully")),
        );
        Navigator.pop(context);
      }
    });
  }

  GetUserDetailResponseEntity mapToEntityFromEditProfile(
      EditProfileResponseModel response) {
    final updated = response.updatedRequest;

    return GetUserDetailResponseEntity()
      ..id = 0
      ..firstName = updated?.firstName
      ..lastName = updated?.lastName
      ..email = updated?.email
      ..countryCode = updated?.countryCode
      ..countryIsoCode = updated?.countryIsoCode
      ..phoneNumber = updated?.phoneNumber;
  }
}
