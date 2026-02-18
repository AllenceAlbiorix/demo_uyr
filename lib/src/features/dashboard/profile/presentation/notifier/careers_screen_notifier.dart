import 'package:auto_route/auto_route.dart';
import 'package:cross_file/cross_file.dart'; // XFile
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart'
    as Constants;
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/careers_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';

class CareersScreenNotifier extends ChangeNotifier {
  String? _fileName;
  final Map<String, GlobalKey> fieldKeys = {};

  String get fileName => _fileName ?? 'No file chosen';

  final AbstractProfileRepository profileRepository;
  late final FormGroup form;
  bool isSubmitting = false;

  XFile? _selectedFile;

  XFile? get selectedFile => _selectedFile;

  final ImagePicker _picker = ImagePicker();

  CareersScreenNotifier(this.profileRepository) {
    form = FormGroup({
      'First Name': FormControl<String>(validators: [Validators.required]),
      'Last Name': FormControl<String>(validators: [Validators.required]),
      'Email': FormControl<String>(validators: [
        Validators.required,
        Validators.pattern(AppValidations.emailRegex)
      ]),
      'Phone no': FormControl<PhoneNumber>(),
      'age': FormControl<String>(validators: [Validators.required]),
      'gender': FormControl<String>(validators: [Validators.required]),
      'Address': FormControl<String>(validators: [Validators.required]),
    });
    _initializeKeys();
  }


  void _initializeKeys() {
    fieldKeys['First Name'] = GlobalKey();
    fieldKeys['Last Name'] = GlobalKey();
    fieldKeys['Email'] = GlobalKey();
    fieldKeys['Phone no'] = GlobalKey();
    fieldKeys['age'] = GlobalKey();
    fieldKeys['gender'] = GlobalKey();
    fieldKeys['Address'] = GlobalKey();
  }

  void scrollToFirstError(FormGroup form) {
    for (var key in fieldKeys.keys) {
      if (form.control(key).invalid) {
        final fieldKey = fieldKeys[key];
        if (fieldKey?.currentContext != null) {
          Scrollable.ensureVisible(
            fieldKey!.currentContext!,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            alignment: 0.3, // Align the field slightly below the top of the viewport
          );
          break; // Stop after scrolling to the first error
        }
      }
    }
  }

  Future<void> submitCareerForm(BuildContext context , CareersScreenNotifier careersScreenNotifier) async {
    if (!form.valid) {
      form.markAllAsTouched();
      careersScreenNotifier.scrollToFirstError(form);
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

    final request = CareersRequestModel(
      first_name: form.control('First Name').value,
      last_name: form.control('Last Name').value,
      email: form.control('Email').value,
      phone_number: formattedPhoneNumber,
      age: form.control('age').value,
      gender: form.control('gender').value,
      address: form.control('Address').value,
    );

    // File is optional here
    final result = await profileRepository.careers(request, selectedFile);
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
          context.router.replace(CareersRoute());
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message ?? "")),
          );
          Navigator.pop(context);
        }
      },
    );
  }

  Future<void> pickFile() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery, // or ImageSource.camera
        imageQuality: 80,
      );

      if (pickedFile != null) {
        _selectedFile = pickedFile;
        _fileName = pickedFile.name;
      } else {
        // User did not pick a file → optional
        _selectedFile = null;
        _fileName = 'No file chosen';
      }
    } catch (e) {
      _selectedFile = null;
      _fileName = 'Failed to pick file';
      if (kDebugMode) {
        print('Error picking file: $e');
      }
    }
    notifyListeners();
  }
}
