import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/style/app_text_style.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/widgets/favorite_doctor_helper.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_segment_button.dart';

@RoutePage()
class FavoriteDoctorScreen extends StatelessWidget {
  FavoriteDoctorScreen({super.key});

  final FavoriteDoctorHelper favoriteDoctor = FavoriteDoctorHelper();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<FavoriteDoctorNotifier>();
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              bottom: 12,
            ),
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff2c44a4),
                  Color(0xFF3B53AF),
                  Color(0xFF4A62BA),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [
                  0.5,
                  0.8,
                  1.0,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      notifier.selectedRole == 'Nurse'
                          ? S.of(context).fav_nurse
                          : S.of(context).fav_doctor,
                      style: AppTextStyle.xxxLargeBlack.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: notifier.searchController,
                    autofocus: false,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.only(left: 16),
                      hintText: notifier.selectedRole == 'Nurse'
                          ? S.of(context).search_nurse
                          : S.of(context).search_doctor,
                      border: InputBorder.none,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    style: const TextStyle(
                      color: AppColors.primaryTextColour,
                      fontSize: 12,
                    ),
                    onChanged: (text) {
                      notifier.updateSearchText(text); // Update search text and filter
                    },
                  ),
                ),
              ],
            ),
          ),
          10.toVSB,
          Selector<FavoriteDoctorNotifier, String>(
            selector: (_, notifier) => notifier.selectedRole,
            builder: (context, selectedRole, _) {
              return const CommonSegmentButton<FavoriteDoctorNotifier>();
            },
          ),
          Expanded(
            child:notifier.filteredDoctorList.isEmpty?Center(
              child: Text(S.current.data_not_found),
            ): favoriteDoctor.buildFavoriteDoctorList(notifier, context),
          ),
        ],
      ),
    );
  }
}