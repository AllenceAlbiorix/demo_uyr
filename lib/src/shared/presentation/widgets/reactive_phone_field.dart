import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

/// A reusable phone field that integrates PhoneFormField with reactive_forms
class ReactivePhoneField extends StatelessWidget {
  final FormControl<PhoneNumber> control;
  final String label;
  final IsoCode defaultCountry;
  final bool isRequired;
  final bool blockPremiumPrefixes;

  const ReactivePhoneField({
    super.key,
    required this.control,
    this.label = 'Phone Number',
    this.defaultCountry = IsoCode.US,
    this.isRequired = true,
    this.blockPremiumPrefixes = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // Align label to the start
      children: [
        if (isRequired)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: RichText(
              text: TextSpan(
                text: label,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: AppColors.primaryTextColour),
                children: [
                  TextSpan(
                    text: ' *',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: Colors.red),
                  ),
                ],
              ),
            ),
          ),
        PhoneFormField(
          initialValue: control.value,
          isCountryButtonPersistent: true,
          textInputAction: TextInputAction.done,
          validator: _getValidator(context),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          style: Theme.of(context).textTheme.labelMedium,
          inputFormatters: [LengthLimitingTextInputFormatter(15)],
          decoration: InputDecoration(
            hintText: "Phone no",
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
            favorites: [IsoCode.US, IsoCode.FR, IsoCode.GB],
            searchBoxTextStyle: Theme.of(context).textTheme.labelMedium,
            searchBoxDecoration: InputDecoration(
              filled: true,
              isDense: true,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(20),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              hintStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Colors.grey[500],
              ),
              hintText: "Search country",
            ),
          ),
          onSaved: (p) => print('saved $p'),
          onChanged: (phoneNumber) {
            control.value = phoneNumber;
            control.markAsDirty();
          },
        ),
      ],
    );
  }

  PhoneNumberInputValidator? _getValidator(BuildContext context) {
    List<PhoneNumberInputValidator> validators = [];

    validators.add(PhoneValidator.valid(context));

    return validators.isNotEmpty ? PhoneValidator.compose(validators) : null;
  }
}
