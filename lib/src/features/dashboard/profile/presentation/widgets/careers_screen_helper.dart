import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/careers_screen_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_divider.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_radio_button.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/reactive_phone_field.dart';

class CareersScreenHelper {

  List<String> getGender() {
    return ['Male', 'Female'];
  }

  /// 🔁 Accept the `FormGroup` as a parameter from the notifier
  Widget buildCarrersInfoForm(BuildContext context, FormGroup form,CareersScreenNotifier careersScreenNotifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.toVSB,
        CustomDivider(
          text: S.of(context).personal_information,
          isVisible: true,
        ),
        20.toVSB,
        ReactiveForm(
          formGroup: form,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomReactiveTextField(
                      key: careersScreenNotifier.fieldKeys['First Name'],
                      formControlName: 'First Name',
                      labelText: S.of(context).first_name_lbl,
                      isRequired: true,
                      isLable: true,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.firstNameRequired,
                      },
                      hintText: S.of(context).first_name_lbl,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomReactiveTextField(
                      key: careersScreenNotifier.fieldKeys['Last Name'],
                      formControlName: 'Last Name',
                      isRequired: true,
                      isLable: true,
                      labelText: S.of(context).last_name_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.lastNameRequired,
                      },
                      hintText: S.of(context).last_name_lbl,
                    ),
                  ),
                ],
              ),
              CustomReactiveTextField(
                key:careersScreenNotifier. fieldKeys['Email'],
                formControlName: 'Email',
                labelText: S.of(context).email_lbl,
                isRequired: true,
                isLable: true,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                  "Enter Your Email",
                  ValidationMessage.pattern: (_) =>
                  AppValidations.emailRequired,
                },
                hintText: S.of(context).email_lbl,
              ),
     /*         CustomReactiveTextField(
                formControlName: 'Phone no',
                isRequired: true,
                isLable: true,
                isfromContactus: true,
                labelText: S.of(context).phone_no_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.phoneRequired,
                  ValidationMessage.pattern: (_) => AppValidations.EnterValidPhoneNo,
                },
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly, // only digits
                  UnderscorePhoneFormatter(),              // format as 123_456_7890
                ],
                hintText: S.of(context).phone_no_lbl,
              ),*/

              ReactivePhoneField(
                key: careersScreenNotifier.fieldKeys['Phone no'],
                label: S.current.phone_no_lbl,
                control: form.control('Phone no') as FormControl<PhoneNumber>,
              ),
              20.toVSB,
              CustomReactiveTextField(
                key: careersScreenNotifier.fieldKeys['age'],
                formControlName: 'age',
                labelText: S.of(context).age,
                isRequired: true,
                isLable: true,
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.ageRequired,
                },
                hintText: S.of(context).age,
                keyboardType: TextInputType.number,
              ),
              CustomReactiveRadioGroup(
                key: careersScreenNotifier.fieldKeys['gender'],
                formControlName: 'gender',
                labelText: 'Gender',

                validationMessages: {
                  ValidationMessage.required: (_) => 'Please select an option',
                },
                options: getGender(),
              ),
              20.toVSB,
              CustomReactiveTextField(
                key: careersScreenNotifier.fieldKeys['Address'],
                formControlName: 'Address',
                labelText: S.of(context).address_lbl,
                isRequired: true,
                isLable: true,
                maxLines: 4,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      AppValidations.Address,
                },
                hintText: S.of(context).address_lbl,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
