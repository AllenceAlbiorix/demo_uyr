import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';

import '../../../features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';

class CommonSegmentButton<T extends RoleNotifier> extends StatelessWidget {
  const CommonSegmentButton({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<T>();

    // Set default role to Doctor if empty (only once)
    if (notifier.selectedRole.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifier.setRole(S.of(context).doctor);
      });
    }

    return SegmentedButton<String>(
      segments: <ButtonSegment<String>>[
        ButtonSegment(
          value: S.of(context).doctor,
          label: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Image.asset(
                  Helper.getImagePath(doctor_icon),
                  height: 24,
                  width: 24,
                  color: notifier.selectedRole == S.of(context).doctor
                      ? AppColors.redColor // selected → white
                      : AppColors.primaryLightColor, // not selected → primary
                ),
                10.toHSB,
                Text(
                  S.of(context).doctor,
                  style: TextStyle(
                    color: notifier.selectedRole == S.of(context).doctor
                        ? AppColors.redColor
                        : AppColors.primaryLightColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        ButtonSegment(
          value: S.of(context).nurse,
          label: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Image.asset(
                  Helper.getImagePath(nurse_icon),
                  height: 24,
                  width: 24,
                  color: notifier.selectedRole == S.of(context).nurse
                      ?AppColors.redColor
                      : AppColors.primaryLightColor,
                ),
                10.toHSB,
                Text(
                  S.of(context).nurse,
                  style: TextStyle(
                    color: notifier.selectedRole == S.of(context).nurse
                        ?AppColors.redColor
                        : AppColors.primaryLightColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      selected: notifier.selectedRole.isEmpty
          ? <String>{S.of(context).doctor}
          : <String>{notifier.selectedRole},
      onSelectionChanged: (Set<String> newSelection) {
        final role = newSelection.first;
        notifier.setRole(role);

        // IMPORTANT: Don't set filterType to role (Doctor/Nurse),
        // instead reset or keep filterType valid:
        if (notifier is AppointmentNotifier) {
          // Option 1: Reset filterType to default, e.g. "Normal"
          notifier.setFilterType("");

          // Option 2: Or just keep previous filterType (if you track it)
          // Just don't set it to role!
        }
      },
      showSelectedIcon: false,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return Colors.white;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          return AppColors.primaryLightColor;
        }),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        side: WidgetStateProperty.resolveWith<BorderSide>(
              (states) {
            if (states.contains(WidgetState.selected)) {
              return const BorderSide(color: AppColors.redColor, width: 2); // selected → black
            }
            return const BorderSide(color:AppColors.redColor, width: 1); // not selected → grey (or your theme)
          },
        ),
      ),
    );
  }
}

abstract class RoleNotifier extends ChangeNotifier {
  String get selectedRole;

  void setRole(String role);
}
