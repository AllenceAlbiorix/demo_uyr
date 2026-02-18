import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

class CustomDivider extends StatelessWidget {
  final String text;
  final bool isVisible;

  const CustomDivider({
    Key? key,
    required this.text, required this.isVisible,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return isVisible ?Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      decoration: BoxDecoration(
        color: AppColors.primaryLightColor, // Adjust the shade as needed
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.bold
        ),
      ),
    ): SizedBox.shrink();
  }
}