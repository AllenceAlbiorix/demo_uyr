import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

class FavoritDoctorDetailsHelper {
  Widget infoBox(
      IconData icon, String title, String value, BuildContext context) {
    final textStyle = Theme.of(context)
        .textTheme
        .titleSmall
        ?.copyWith(color: AppColors.white);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Measure text height to decide alignment
        final textPainter = TextPainter(
          text: TextSpan(text: value, style: textStyle),
          textDirection: TextDirection.ltr,
          maxLines: 3,
        )..layout(maxWidth: constraints.maxWidth - 40);

        // Calculate number of lines
        final numLines =
            (textPainter.size.height / textPainter.preferredLineHeight).ceil();

        // Align text depending on line count
        final crossAxisAlignment = numLines > 1
            ? CrossAxisAlignment.start // top-aligned if 2+ lines
            : CrossAxisAlignment.center; // center-aligned if 1 line

        return Row(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.secondaryLightColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(
                icon,
                color: AppColors.primaryLightColor,
                size: 20,
              ),
            ),
            10.toHSB,
            Expanded(
              child: Text(
                value,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: textStyle,
              ),
            ),
          ],
        );
      },
    );
  }
}
