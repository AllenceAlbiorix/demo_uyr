import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';

class RemoveItemDialog {
  static Future<void> show({
    required BuildContext context,
    required String itemName,
    required VoidCallback onConfirm,
    String? title,
    String? confirmText,
    String? cancelText,
  }) {
    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.warning_amber_rounded,
                    size: 48, color: AppColors.primaryLightColor),
                16.toVSB,
                Text(title ?? S.of(context).confirm_deletion,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontWeight: FontWeight.bold)),
                12.toVSB,
                Text(
                  'Are you sure you want to remove "$itemName"?',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: AppColors.secondaryTextColour),
                ),
                24.toVSB,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primaryLightColor,
                          side: BorderSide(color: AppColors.primaryLightColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          cancelText ?? S.of(context).cancel_txt,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontSize: 14,
                              color: AppColors
                                  .primaryLightColor /*Theme.of(context)
                              .colorScheme
                              .onPrimary,*/
                              ),
                        ),
                      ),
                    ),
                    12.toHSB,
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(dialogContext).pop();
                          onConfirm();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.redColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14),
                        ),
                        /*   icon: Icon(Icons.delete,size: 18,),*/
                        label: Text(
                          confirmText ?? S.of(context).delete,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontSize: 14, color: AppColors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
