import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/auth/signup/presentation/notifier/signup_form_notifier.dart';

class SignUpHelper {
  // Build the header widget

  Widget buildHeader(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            S.of(context).create_acoount,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        12.toVSB,
        Center(
          child: Text(
            S.of(context).sign_up_subtitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.normal),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  // Build the form widget
  Widget buildForm(SignUpFormNotifier formNotifier, BuildContext context) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      /*    Row(
            children: [
              Radio<UserType>(
                value: UserType.user,
                groupValue: formNotifier.userType,
                onChanged: (value) {
                  FocusScope.of(context).unfocus();
                  formNotifier.clearAllFields();
                  formNotifier.clearAllErrorMessage();
                  formNotifier.setUserType(value!);
                },
              ),
              Text('User'),
              Radio<UserType>(
                value: UserType.medicalProfessional,
                groupValue: formNotifier.userType,
                onChanged: (value) {
                  FocusScope.of(context).unfocus();
                  formNotifier.clearAllFields();
                  formNotifier.clearAllErrorMessage();
                  formNotifier.setUserType(value!);
                },
              ),
              Text('Medical Professional'),
            ],
          ),*/
          Text(
            S.of(context).first_name_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.firstnameController,
            maxLength: 20,
            textInputAction: TextInputAction.next,
            inputFormatters: [
              FilteringTextInputFormatter.allow(AppValidations.textRegx),
            ],
            decoration: InputDecoration(
                hintText: S.of(context).first_name_lbl,
                errorText: formNotifier.firstNameError,
                counterText: ''),
            onChanged: (_) => formNotifier.validateFirstName(),
            keyboardType: TextInputType.text,
          ),
          12.toVSB,
          Text(
            S.of(context).last_name_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.lastnameController,
            textInputAction: TextInputAction.next,
            maxLength: 20,
            decoration: InputDecoration(
                hintText: S.of(context).last_name_lbl,
                errorText: formNotifier.lastNameError,
                counterText: ''),
            onChanged: (_) => formNotifier.validateLastName(),
            keyboardType: TextInputType.text,
            inputFormatters: [
              FilteringTextInputFormatter.allow(AppValidations.textRegx),
            ],
          ),
          12.toVSB,
          Text(
            S.of(context).email_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.emailController,
            textInputAction: TextInputAction.next,
            maxLength: 30,
            decoration: InputDecoration(
                hintText: S.of(context).email_lbl,
                errorText: formNotifier.emailError,
                counterText: ''),
            onChanged: (_) => formNotifier.validateEmail(),
            keyboardType: TextInputType.emailAddress,
          ),
          12.toVSB,
          Text(
            S.of(context).phone_no_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
        /*  Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.inputBorderColor,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: CountryCodePicker(
                  onChanged: (country) {
                    formNotifier.countryCode = country.dialCode ?? '+1';
                    formNotifier.countryIsoCode = country.code ?? 'US';
                  },
                  initialSelection: 'US',
                  favorite: ['US'],
                  showCountryOnly: false,
                  showOnlyCountryWhenClosed: false,
                  alignLeft: false,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: formNotifier.phoneNoController,
                  maxLength: 10,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: S.of(context).phone_no_lbl,
                      errorText: formNotifier.phoneError,
                      counterText: ''),
                  onChanged: (_) => formNotifier.validatePhone(),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        AppValidations.numberRegExp),
                  ],
                ),
              ),
            ],
          ),*/

          PhoneFormField(


            isCountryButtonPersistent: true,
controller: formNotifier.phoneController,
            textInputAction: TextInputAction.done,
            validator:  PhoneValidator.compose([PhoneValidator.valid(context) , PhoneValidator.required(context)]),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: Theme.of(context).textTheme.labelMedium,
            inputFormatters: [LengthLimitingTextInputFormatter(15)],
            autocorrect: true,

            decoration: InputDecoration(
              hintText: "Phone no",
              errorText: formNotifier.phoneError,
              hintStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors().textFieldIconColor,
              ),
              counterText: '',
              contentPadding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.inputBorderColor),
                borderRadius: BorderRadius.circular(12.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.primaryLightColor),
                borderRadius: BorderRadius.circular(12.0),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.red),
                borderRadius: BorderRadius.circular(12.0),
              ),
              fillColor: Colors.white,
            ),
            enabled: true,
            countrySelectorNavigator: CountrySelectorNavigator.modalBottomSheet(
              searchBoxTextStyle: Theme.of(context).textTheme.labelMedium,
              favorites: [
                IsoCode.US,
                IsoCode.FR,
                IsoCode.GB
              ],
              searchBoxDecoration: InputDecoration(
                  filled: true,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignLabelWithHint: true,
                  maintainHintSize: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey[500],
                  ),
                  hintText: "Search country"),
            ),
            // ignore: avoid_print
            onSaved: (p) => print('saved $p'),
            // ignore: avoid_print

            onChanged: (phoneNumber) {
              print('changed $phoneNumber');
              formNotifier.validatePhone();

            },
          ),

 /*         if(formNotifier.isMedicalProfessional)...[
            12.toVSB,
            TextFormField(
              controller: formNotifier.doctorReferenceCode,
              maxLength: 12,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                  labelText: text.Ref_code_lbl,
                  errorText: formNotifier.refCodeError,
                  counterText: ''),
              onChanged: (_) => formNotifier.validRefCode(),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              ],
              keyboardType: TextInputType.text,
            ),
            12.toVSB,
           DropdownButtonFormField<String>(
             dropdownColor: AppColors.white,
              value: formNotifier.medicalRole,
              decoration: InputDecoration(
                labelText: 'Select Role',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              items: const [
                DropdownMenuItem(value: 'Doctor', child: Text('Doctor')),
                DropdownMenuItem(value: 'Nurse', child: Text('Nurse')),
              ],
              onChanged: (value) {
                formNotifier.setMedicalRole(value);
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select a role';
                }
                return null;
              },
            ),
          ],*/
          12.toVSB,
          Text(
            S.of(context).password_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.passwordController,
            obscureText: formNotifier.obscurePassword,
            maxLength: 25,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: S.of(context).password_lbl,
              errorText: formNotifier.passwordError,
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  color: AppColors.inputTextColor,
                  formNotifier.obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: formNotifier.togglePasswordVisibility,
              ),
            ),
            onChanged: (_) => formNotifier.validatePassword(),
            keyboardType: TextInputType.text,
          ),
          12.toVSB,
          Text(
            S.of(context).confirm_password_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            textInputAction: TextInputAction.done,
            maxLength: 25,
            controller: formNotifier.confirmPasswordController,
            obscureText: formNotifier.obscureConfirmPassword,
            decoration: InputDecoration(
              hintText: S.of(context).confirm_password_lbl,
              errorText: formNotifier.confirmPasswordError,
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  color: AppColors.inputTextColor,
                  formNotifier.obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: formNotifier.toggleConfirmPasswordVisibility,
              ),
            ),
            onChanged: (_) => formNotifier.validateConfirmPassword(),
            keyboardType: TextInputType.text,
          ),
       /*   12.toVSB,
          Row(
            children: [
              Checkbox(
                value: formNotifier.rememberMe,
                onChanged: formNotifier.toggleRememberMe,
                activeColor: Theme.of(context).colorScheme.primary,
              ),
              GestureDetector(
                onTap: () => formNotifier.toggleRememberMe(!formNotifier.rememberMe),
                child: Text(
                  "Remember Password",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  ),
                ),
              ),
            ],
          ),*/
          24.toVSB,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: formNotifier.isLoading
                  ? null // disable button when loading
                  : () {
                formNotifier.signUpUser(context);
              },
              child: formNotifier.isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white, // keeps text color consistent
                ),
              )
                  : Text(S.of(context).SignUp),
            ),
          ),

        ],
      ),
    );
  }

  Widget buildFooter(BuildContext context) {
    return GestureDetector(
        onTap: () {
          context.router.replaceAll([SignInRoute()]);
        },
        child: Center(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: S
                      .of(context)
                      .already_have_account, // "Already have an account?"
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface, // Default text color
                      ),
                ),
                TextSpan(
                  text: S
                      .of(context)
                      .SignIn, // "Sign In" text with different color
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .primary, // Different color for "Sign In"
                        fontWeight: FontWeight.normal,
                      ),
                ),
                TextSpan(
                  text: S.of(context).here,
                  style: TextStyle(
                      color:
                          Theme.of(context).colorScheme.onSurface), // optional
                ),
              ],
            ),
          ),
        ));
  }
}
