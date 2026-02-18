import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart' as Constants;
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/contact_us_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';

class ContactUsNotifier extends ChangeNotifier {
  final AbstractProfileRepository profileRepository;

  /// Reactive Form
  late final FormGroup form;

  bool isSubmitting = false;

  ContactUsNotifier(this.profileRepository) {
    form = FormGroup({
      'First Name': FormControl<String>(validators: [Validators.required]),
      'Last Name': FormControl<String>(validators: [Validators.required]),
      'Email': FormControl<String>(validators: [
        Validators.required,
        Validators.pattern(AppValidations.emailRegex)
      ]),
      // 'Phone no': FormControl<String>(
      //     validators: [Validators.required, Validators.pattern(r'^\d{3}_\d{3}_\d{4}$')]),
      'Phone no': FormControl<PhoneNumber>(validators: [Validators.required]),
      'Message': FormControl<String>(validators: [Validators.required]),
    });
  }

  Future<void> submitContactForm(BuildContext context) async {
    if (!form.valid) {
      form.markAllAsTouched();
      notifyListeners();
      return;
    }

    isSubmitting = true;
    notifyListeners();
    final phoneNumberObject = form.control('Phone no').value as PhoneNumber?;
    String formattedPhoneNumber = '';

    if (phoneNumberObject != null) {
      final formatter = MaskTextInputFormatter(
        mask: '###-###-####',
        filter: {"#": RegExp(r'[0-9]')},
      );
      formattedPhoneNumber = formatter.maskText(phoneNumberObject.nsn);
    }

    final request = ContactUsRequestModel(
      first_name: form.control('First Name').value,
      last_name: form.control('Last Name').value,
      email: form.control('Email').value,
      phone_number: formattedPhoneNumber ?? "",
      message: form.control('Message').value,
    );

    final result = await profileRepository.contactUs(request);

    isSubmitting = false;
    notifyListeners();

    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.errorMessage)),
        );
      },
      (response) {
        if (response.status?.contains(Constants.error) ?? false) {
          context.router.replace(ContactUsRoute());
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message ?? 'Message sent successfully')),
          );
          Navigator.pop(context);
        }
      },
    );
  }
}
