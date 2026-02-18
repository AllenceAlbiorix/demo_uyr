import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/book_appointment_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_list_items.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/remove_item_dialog.dart';

import '../../domain/models/favorite_doctor_response_model.dart';

class FavoriteDoctorHelper {
  Widget buildFavoriteDoctorList(
      FavoriteDoctorNotifier favoritDoctorListNotifier, BuildContext context) {
    return Consumer<FavoriteDoctorNotifier>(builder: (context, notifier, _) {
      if (favoritDoctorListNotifier.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      return NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          if (!notifier.isFetchingMore &&
              notifier.hasMore &&
              scrollInfo.metrics.pixels >=
                  scrollInfo.metrics.maxScrollExtent - 100) {
            notifier
                .loadMoreDoctorList(); // Trigger pagination when near the bottom
          }
          return false;
        },
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: CommonListView<FavoriteData>(
            items: favoritDoctorListNotifier.filteredDoctorList,
            // Use filtered list here
            contentBuilder: (context, favoritdoctor, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  5.toVSB,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CachedImageWidget(
                          imageUrl: favoritdoctor.profilePhotoUrl,
                          height: 160,
                          width: 110,
                          radius: 5),
                      16.toHSB,
                      Expanded(
                        // Use Expanded to prevent overflow
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${favoritdoctor.firstName} ${favoritdoctor.lastName}",
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            5.toVSB,
                            Text(
                                "P. Name: ${favoritdoctor.patientArr?.first.firstName ?? 'N/A'}", // Handle null
                                overflow: TextOverflow.ellipsis, // Add overflow
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                    )),
                            5.toVSB,
                            Text(
                              "${favoritdoctor.typeName}",
                              overflow: TextOverflow.ellipsis, // Add overflow
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                            ),
                            Text(
                              "${favoritdoctor.patientArr?.first.distance?.toStringAsFixed(2) ?? "0.0"} Km",
                              overflow: TextOverflow.ellipsis, // Add overflow
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                            ),
                            Text(
                              maxLines: 2,
                              "Normal Service Charges: $euro${favoritdoctor.fee_amount_normal ?? "0"}",
                              overflow: TextOverflow.ellipsis, // Add overflow
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                            ),
                            5.toVSB,
                            Text(
                              maxLines: 2,
                              "Emergency Service Charges: $euro${favoritdoctor.fee_amount_emergency ?? "0"}",
                              overflow: TextOverflow.ellipsis, // Add overflow
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                            ),
                            5.toVSB,
                            Row(
                              children: [
                                RatingBarIndicator(
                                  rating: 5.0,
                                  itemBuilder: (context, index) => const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                  itemCount: 5,
                                  itemSize: 18.0,
                                  direction: Axis.horizontal,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "5.0",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  10.toVSB,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 18,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          favoritDoctorListNotifier
                              .getDoctorAddress(favoritdoctor.id.toString()),
                          overflow: TextOverflow.ellipsis, // Add overflow
                          maxLines: 2, // Limit to 2 lines
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                        ),
                      ),
                    ],
                  ),
                  10.toVSB,
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.primaryLightColor,
                                blurRadius: 0,
                                offset: Offset(1, 1),
                              ),
                            ],
                            color: AppColors.primaryLightColor,
                            borderRadius: BorderRadius.circular(8),
                            border:
                                Border.all(color: AppColors.primaryLightColor),
                          ),
                          child: TextButton.icon(
                            onPressed: () async {
                              final notifier =
                                  context.read<BookAppointmentNotifier>();
                              final isFromNurse =
                                  favoritDoctorListNotifier.selectedRole !=
                                      FavoriteDoctorNotifier.roleDoctor;
                              final doctorId = favoritdoctor.doctorId ?? 0;

                              await notifier.bookAppointment(
                                  doctorId, isFromNurse);

                              if (notifier.errorMessage != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(notifier.errorMessage!)),
                                );
                              } else {
                                context.router.push(
                                  DoctorAppointment(
                                    fromDashboard: true,
                                    isFromNurse: favoritDoctorListNotifier
                                            .selectedRole !=
                                        FavoriteDoctorNotifier.roleDoctor,
                                    favoriteDoctorIndex: index,
                                    FavoriteDoctorData: favoritdoctor,
                                  ),
                                );
                              }
                            },
                            icon: const SizedBox.shrink(),
                            // prevents null error
                            label: Text(
                              S.of(context).book_aapointment,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: AppColors.white, fontSize: 10),
                            ),
                          ),
                        ),
                      ),
                      8.toHSB,
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.red, width: 1),
                          ),
                          child: TextButton.icon(
                            onPressed: () => RemoveItemDialog.show(
                                context: context,
                                itemName: favoritdoctor.firstName ?? "",
                                onConfirm: () {
                                  favoritDoctorListNotifier.deleteFavoritDoctor(
                                      context,
                                      index,
                                      favoritdoctor.doctorId!,
                                      favoritdoctor
                                              .patientArr?.first.patientId ??
                                          0,
                                      1);
                                }),
                            icon: null,
                            label: Text(S.of(context).remove,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(color: AppColors.red)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      );
    });
  }
}
