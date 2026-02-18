import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

class CustomReactiveRadioGroup extends StatelessWidget {
  final String formControlName;
  final String labelText;
  final List<String> options;
  final Map<String, String Function(dynamic)> validationMessages;

  const CustomReactiveRadioGroup({
    Key? key,
    required this.formControlName,
    required this.labelText,
    required this.options,
    this.validationMessages = const {},
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                // Add this to allow wrapping
                child: Text(
                  labelText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: AppColors.primaryTextColour),
                ),
              ),
              10.toVSB,
              Text(
                '*',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.red),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: AppColors().inputBrColor),
            color: AppColors().containerBgColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: options.map((option) {
                    return SizedBox(
                      width: 120,
                      child: ReactiveRadioListTile<String>(
                        formControlName: formControlName,
                        visualDensity: VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        contentPadding: EdgeInsets.zero,
                        value: option,
                        title: Transform.translate(
                          offset: const Offset(-12, 0),
                          child: Text(
                            option,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: AppColors.primaryTextColour),
                          ),
                        ),
                        dense: true,
                        fillColor: WidgetStateProperty.resolveWith((states) {
                          if (states.contains(WidgetState.selected)) {
                            return AppColors
                                .primaryTextColour; // Selected circle fill
                          }
                          return AppColors
                              .primaryTextColour; // Unselected circle fill
                        }),
                        activeColor: AppColors.primaryTextColour,
                      ),
                    );
                  }).toList(),
                ),
              ),
              // Display validation errors
              ReactiveFormConsumer(
                builder: (context, form, child) {
                  final control = form.control(formControlName);
                  final errors = control.errors;

                  if (errors.isNotEmpty && control.touched) {
                    final firstKey = errors.keys.first;

                    final errorText = validationMessages[firstKey]?.call(errors[firstKey]) ??
                        errors[firstKey].toString();

                    return Padding(
                      padding: const EdgeInsets.only(left: 12.0, top: 4.0),
                      child: Text(
                        errorText,
                        style: const TextStyle(color: Colors.red, fontSize: 12.0),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
