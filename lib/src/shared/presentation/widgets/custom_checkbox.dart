import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

class CustomReactiveCheckboxGroup extends StatelessWidget {
  final String formControlName;
  final String labelText;
  final List<String> conditions;
  final Map<String, String Function(dynamic)> validationMessages;
  final ValueChanged<List<String>?>? onChanged;

  const CustomReactiveCheckboxGroup({
    Key? key,
    required this.formControlName,
    required this.labelText,
    required this.conditions,
    this.validationMessages = const {},
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // We will get the enabled status from the form control itself inside the builder
    return ReactiveFormField<List<String>, List<String>>(
      formControlName: formControlName,
      validationMessages: validationMessages,
      builder: (field) {
        final control = field.control;
        // --- 1. Get the enabled state directly from the control ---
        final bool isEnabled = control.enabled;
        final selectedConditions = control.value ?? [];

        // Define disabled colors for better visual feedback
        final disabledColor = Theme.of(context).disabledColor;
        final disabledContainerColor = Colors.grey.shade200;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4.0, top: 8.0, bottom: 0),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: labelText,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        // --- 2. Change label color when disabled ---
                        color: isEnabled ? AppColors.primaryTextColour : disabledColor,
                      ),
                    ),
                    TextSpan(
                      text: " *",
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: isEnabled ? Colors.red : disabledColor, // Also disable the asterisk color
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            10.toVSB,
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              decoration: BoxDecoration(
                // --- 3. Change container style when disabled ---
                border: Border.all(color: isEnabled ? AppColors().inputBrColor : disabledColor),
                color: isEnabled ? AppColors().containerBgColor : disabledContainerColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(top: 0, left: 20, bottom: 20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 4,
                      crossAxisSpacing: 1.0,
                      mainAxisSpacing: 4.0,
                    ),
                    itemCount: conditions.length,
                    itemBuilder: (context, index) {
                      final condition = conditions[index];
                      final isChecked = selectedConditions.contains(condition);

                      return CheckboxListTile(
                        value: isChecked,
                        title: Transform.translate(
                          offset: const Offset(-12, 0),
                          child: Text(
                            condition,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 2.0),
                        activeColor: AppColors.primaryLightColor,
                        checkColor: Colors.white,
                        checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: const BorderSide(color: AppColors.primaryLightColor),
                        ),
                        // --- 4. Set onChanged to null to disable the checkbox ---
                        onChanged: isEnabled
                            ? (bool? newValue) {
                          List<String> newSelectedConditions;
                          if (newValue == true) {
                            newSelectedConditions = [...selectedConditions, condition];
                          } else {
                            newSelectedConditions = selectedConditions
                                .where((item) => item != condition)
                                .toList();
                          }
                          control.value = newSelectedConditions;
                          control.markAsTouched();
                          onChanged?.call(newSelectedConditions);
                        }
                            : null, // Setting onChanged to null disables the tile
                      );
                    },
                  ),
                  // Display validation errors (only if enabled and has errors)
                  if (isEnabled && field.control.hasErrors && field.control.touched)
                    Padding(
                      padding: const EdgeInsets.only(left: 12.0, top: 4.0),
                      child: Text(
                        field.errorText ?? 'Validation error',
                        style: const TextStyle(color: Colors.red, fontSize: 12.0),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}