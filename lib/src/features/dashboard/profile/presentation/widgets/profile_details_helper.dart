import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/profile_details_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_divider.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/reactive_phone_field.dart';

class ProfileDetailsHelper {
  Widget buildInfoForm(BuildContext context) {
    final notifier = context.watch<ProfileDetailsNotifier>();

    return ReactiveForm(
      formGroup: notifier.form,
      child: Column(
        children: [
          20.toVSB,
          CustomDivider(text: S.of(context).profile_detail, isVisible: true),
          20.toVSB,

          /// First + Last name row
          Row(
            children: [
              Expanded(
                child: CustomReactiveTextField(
                  formControlName: 'First Name',
                  labelText: S.of(context).first_name_lbl,
                  validationMessages: {
                    ValidationMessage.required: (_) => AppValidations.firstNameRequired,
                  },
                  hintText: S.of(context).first_name_lbl,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomReactiveTextField(
                  formControlName: 'Last Name',
                  labelText: S.of(context).last_name_lbl,
                  validationMessages: {
                    ValidationMessage.required: (_) => AppValidations.lastNameRequired,
                  },
                  hintText: S.of(context).last_name_lbl,
                ),
              ),
            ],
          ),

          /// Email
          CustomReactiveTextField(
            formControlName: 'Email',
            labelText: S.of(context).email_lbl,
            validationMessages: {
              ValidationMessage.required: (_) => AppValidations.emailRequired,
            },
            hintText: S.of(context).email_lbl,
          ),

          /// Country Code + Phone Row
          /* Row(
            children: [
              /// Country picker
              Flexible(
                flex: 4,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.inputBorderColor,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Consumer<ProfileDetailsNotifier>(
                    builder: (context, notifier, _) {
                      return CountryCodePicker(
                        onChanged: (country) {
                          notifier.updateCountryCode(
                              country.dialCode ?? "+1", country.code ?? "US");
                        },
                        initialSelection: notifier.countryIsoCode,
                        favorite: const ['+1', '+91'],
                        showCountryOnly: false,
                        showOnlyCountryWhenClosed: false,
                        alignLeft: false,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),

              /// Phone number field
              Flexible(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: ReactivePhoneField(
                    control:
                        notifier.form.control('Phone no') as FormControl<PhoneNumber>,
                  ),
                  // CustomReactiveTextField(
                  //   formControlName: 'Phone no',
                  //   isLable: false,
                  //   labelText: S.of(context).phone_no_lbl,
                  //   validationMessages: {
                  //     ValidationMessage.required: (_) =>
                  //     AppValidations.phoneRequired,
                  //     ValidationMessage.pattern: (_) =>
                  //     AppValidations.EnterValidPhoneNo,
                  //   },
                  //   onChanged: (v){
                  //
                  //   },
                  //   hintText: S.of(context).phone_no_lbl,
                  //   keyboardType: TextInputType.number,
                  // ),
                ),
              ),
            ],
          ),*/

          ReactivePhoneField(
            control: notifier.form.control('Phone no') as FormControl<PhoneNumber>,
          ),
        ],
      ),
    );
  }
}
