import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';

class ChooseRoleDialog extends StatelessWidget {
  const ChooseRoleDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 30),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.of(context).make_an_appointment,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold),
            ),
            8.toVSB,
            Text(
              'Please choose a doctor or a nurse to book an appointment',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(color: AppColors.secondaryTextColour),
              textAlign: TextAlign.center,
            ),
            24.toVSB,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    appRouteConfig.push(DoctorAppointment(fromDashboard: true));
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundColor: Color(0xFFCBD2FF),
                        child: ClipOval(
                          child: SizedBox(
                            child: Center(
                              child: Image.asset(
                                Helper.getImagePath(doctor_icon),
                                color: Colors.black,
                                fit: BoxFit.cover,
                                width: 70,
                                height: 70,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(S.of(context).doctor,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontSize: 14,
                                  color: AppColors.secondaryTextColour,
                                  fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    context.router.push(DoctorAppointment(
                        fromDashboard: true, isFromNurse: true));
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundColor: Color(0xFFCBD2FF),
                        child: ClipOval(
                          child: SizedBox(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Image.asset(
                                  Helper.getImagePath(nurse_icon),
                                  color: AppColors.black,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      8.toVSB,
                      Text(S.of(context).nurse,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontSize: 14,
                                  color: AppColors.secondaryTextColour,
                                  fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
