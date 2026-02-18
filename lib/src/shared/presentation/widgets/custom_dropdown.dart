import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

class CustomDropdownWidget<T> extends StatelessWidget {
  final String formControlName;
  final String labelText;
  final IconData? prefixIcon;
  final List<DropdownMenuItem<T>> items;
  final Map<String, String Function(dynamic)> validationMessages;
  final T? hintValue;
  final void Function(String?)? onChanged;
  final FocusNode? focusNode; // ✅ Added FocusNode parameter

  const CustomDropdownWidget({
    Key? key,
    required this.formControlName,
    required this.labelText,
    this.prefixIcon,
    required this.items,
    this.validationMessages = const {},
    this.hintValue,
    this.onChanged,
    this.focusNode, // ✅ Added to constructor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  labelText,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: AppColors.primaryTextColour),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              10.toVSB,
              Text(
                '*',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.red,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: AppColors().inputBrColor),
            color: AppColors().containerBgColor,
          ),
          child: ReactiveDropdownField<T>(
            formControlName: formControlName,
            focusNode: focusNode,
            dropdownColor: AppColors.white,
            onChanged: (control) => onChanged?.call(control.value as String?),
            isExpanded: true,
            decoration: InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              prefixIcon: prefixIcon != null
                  ? Icon(prefixIcon, color: Colors.blue)
                  : null,
              enabledBorder: InputBorder.none,
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              fillColor: Colors.white,
              filled: true,
              contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              errorStyle: const TextStyle(
                height: 0,
                color: Colors.transparent,
                fontSize: 0,
              ),
            ),
            items: items
                .map((item) => DropdownMenuItem<T>(
              value: item.value,
              child: SizedBox(
                width: double.infinity,
                child: DefaultTextStyle.merge(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  child: item.child,
                ),
              ),
            ))
                .toList(),
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.iconColour,
            ),
            style: Theme.of(context).textTheme.labelSmall,
            hint: hintValue != null
                ? Text(
              'Select $labelText',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium,
            )
                : null,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ReactiveFormConsumer(
            builder: (context, form, child) {
              final control = form.control(formControlName);
              if (control.hasErrors && control.touched) {
                final errorKey = control.errors.keys.first;
                final errorMessage =
                    validationMessages[errorKey]?.call(control.value) ??
                        'Invalid selection';
                return Padding(
                  padding: const EdgeInsets.only(left: 12.0, top: 4.0),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12.0,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
