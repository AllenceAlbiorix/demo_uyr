import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/about_us_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/contact_us_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/reactive_phone_field.dart';

class ContactUsHelper {
  Widget buildContactUsForm(BuildContext context) {
    final notifier = context.watch<ContactUsNotifier>();
    final form = notifier.form;

    return Column(
      children: [
        20.toVSB,
        ReactiveForm(
          formGroup: form,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomReactiveTextField(
                      formControlName: 'First Name',
                      labelText: S.of(context).first_name_lbl,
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
                      formControlName: 'Last Name',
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
                formControlName: 'Email',
                labelText: S.of(context).email_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) => "Enter Your Email",
                  ValidationMessage.pattern: (_) => AppValidations.emailRequired,
                },
                hintText: S.of(context).email_lbl,
              ),
              ReactiveValueListenableBuilder<PhoneNumber>(
                formControlName: 'Phone no',
                builder: (context, control, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReactivePhoneField(
                        control: form.control('Phone no') as FormControl<PhoneNumber>,
                        isRequired: true,
                      ),
                      if (control.invalid && control.touched)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 12.0),
                          child: Text(
                            'Phone number is required.',
                            style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12),
                          ),
                        ),
                    ],
                  );
                },
              ),
              SizedBox(height: 20),
              /* CustomReactiveTextField(
                formControlName: 'Phone no',
                isfromContactus: true,
                labelText: S.of(context).phone_no_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.phoneRequired,
                  ValidationMessage.pattern: (_) => AppValidations.EnterValidPhoneNo,
                },
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly, // only digits
                  UnderscorePhoneFormatter(), // format as 123_456_7890
                ],
                hintText: S.of(context).phone_no_lbl,
              ),
             */
              CustomReactiveTextField(
                formControlName: 'Message',
                labelText: S.of(context).message,
                maxLines: 4,
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.messageRequired,
                },
                hintText: S.of(context).message,
              ),
              SizedBox(height: 20),
              SizedBox(
                width: context.mSize.width,
                child: ElevatedButton(
                  onPressed: notifier.isSubmitting
                      ? null
                      : () => notifier.submitContactForm(context),
                  child: Text(S.of(context).submit),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildContactUsHeader(BuildContext context) {
    final contactus = context.watch<AboutUsNotifier>();
    return Card(
      margin: EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Circular border
      ),
      color: AppColors.primaryLightColor,
      // Blue backgroundOptional margin around card
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(S.of(context).get_in_touch,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: AppColors.white, fontWeight: FontWeight.bold)),
            16.toVSB,

            // First contact block
            _contactRow(
                Icons.location_on,
                contactus.aboutUsResponse?.contact?.firstOrNull?.address ?? "",
                context),
            _contactRow(
                Icons.phone,
                contactus.aboutUsResponse?.contact?.firstOrNull?.contactno ??
                    "",
                context),
            _contactRow(Icons.email,
                contactus.aboutUsResponse?.contact?.firstOrNull?.email ?? "",
                context),
            _divider(),

            16.toVSB,

            // Social media row
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: const [
                FaIcon(FontAwesomeIcons.instagram, color: Colors.white, size: 20),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.twitter, color: Colors.white, size: 20),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.facebookF, color: Colors.white, size: 20),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.linkedinIn, color: Colors.white, size: 20),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.youtube, color: Colors.white, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactRow(IconData icon, String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          12.toHSB,
          Expanded(
            child: Text(text,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.white)),
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(color: Colors.white38, thickness: 0.5);
}
