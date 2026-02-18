import 'dart:async'; // Import for Timer

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/search_doctor_list_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/book_appointment_notifier.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/search_doctor_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_list_items.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_dropdown.dart';

import '../../domain/models/BookingPatientDropdownDataResponse.dart';

// Assuming these classes are in separate files or at the top of this file
// if you provided them for context:
// class BookingPatientDropdownDataResponse { ... }
// class Patient { ... }
// class MasterType { ... }
// class NurseMasterType { ... }
// class MasterServices { ... }
// class NurseMasterServices { ... }


class SearchDoctorHelper {
  // Timer for debouncing navigation
  Timer? _debounce;

  FormGroup buildDoctorAppointmentForm() => FormGroup({
    'doctor type': FormControl<String>(),
    'distance': FormControl<String>(),
    'price': FormControl<String>(),
    'searchText': FormControl<String>(),
  });

  List<DropdownMenuItem<String>> getKilometerItems(BuildContext context) {
    return [
      const DropdownMenuItem(value: '5', child: Text('5 km')),
      const DropdownMenuItem(value: '10', child: Text('10 km')),
      const DropdownMenuItem(value: '15', child: Text('15 km')),
      const DropdownMenuItem(value: '20', child: Text('20 km')),
    ];
  }

  List<DropdownMenuItem<String>> getChargesItems(BuildContext context) {
    return [
      const DropdownMenuItem(value: 'price_low_to_high', child: Text('Price Low to High')),
      const DropdownMenuItem(value: 'price_high_to_low', child: Text('Price High to Low')),
    ];
  }

  Widget buildDoctorSearchForm(
      BuildContext context, String? selectedSpecialty, bool isFromNurse) {
    final filterProvider = context.watch<SearchDoctorNotifier>();
    final isAllSpecialty = selectedSpecialty?.toLowerCase() == '0';

    // Helper function to create type dropdown items with 'All'
    List<DropdownMenuItem<String>> buildTypeDropdownItems(List<MasterType>? types, List<NurseMasterType>? nurseTypes, bool isNurse) {
      final List<DropdownMenuItem<String>> items = [
        DropdownMenuItem(value: 'all', child: Text("All"),onTap: (){

        },),
      ];

      if (isNurse) {
        items.addAll(
          nurseTypes
              ?.where((item) => item.id != null && item.typeName != null)
              .map((item) => DropdownMenuItem<String>(
            value: item.id.toString(),
            child: Text(
              item.typeName ?? "",
              maxLines: 2,
            ),
          ))
              .toList() ??
              [],
        );
      } else {
        items.addAll(
          types
              ?.where((item) => item.id != null && item.typeName != null)
              .map((item) => DropdownMenuItem<String>(
            value: item.id.toString(),
            child: Text(
              item.typeName ?? "",
              maxLines: 2,

            ),
          ))
              .toList() ??
              [],
        );
      }
      return items;
    }

    return ReactiveFormBuilder(
      form: () => buildDoctorAppointmentForm(),
      builder: (context, form, child) {
        return Row(
          children: [
            Expanded(
              child: isAllSpecialty
                  ? (filterProvider.selectedFilter == 'type'
                  ? CustomDropdownWidget<String>(
                formControlName: 'doctor type',
                          labelText: isFromNurse ? "nurse" : 'doctor',
                          onChanged: (value) {
                            if (value != null) {
                    if (value == 'all') {
                      filterProvider.resetFiltersAndState();
                    } else {
                      filterProvider.updateTypeFilter(value);
                    }
                  }
                },
                items: buildTypeDropdownItems(
                  filterProvider.dropdownData?.masterType,
                  filterProvider.dropdownData?.nurseMasterType,
                  isFromNurse,
                ),
                validationMessages: {
                  ValidationMessage.required: (_) =>
                  'Select Type of Specialist',
                },
                hintValue: "specialty",
              )
                  : filterProvider.selectedFilter == 'price'
                  ? CustomDropdownWidget<String>(
                formControlName: 'price',
                labelText: 'Price',
                items: getChargesItems(context),
                onChanged: (value) {
                  if (value != null) {
                    filterProvider.updatePriceFilter(value);
                  }
                },
                validationMessages: {
                  ValidationMessage.required: (_) =>
                  'Select Price',
                },
                hintValue: "price",
              )
                  : CustomDropdownWidget<String>(
                formControlName: 'distance',
                labelText: 'Distance (km)',
                items: getKilometerItems(context),
                onChanged: (value) {
                  if (value != null) {
                    filterProvider.updateDistanceFilter(value);
                  }
                },
                validationMessages: {
                  ValidationMessage.required: (_) =>
                  'Select Distance',
                },
                hintValue: "distance",
              ))
                  : (filterProvider.selectedFilter == 'price'
                  ? CustomDropdownWidget<String>(
                formControlName: 'price',
                labelText: 'Price',
                items: getChargesItems(context),
                onChanged: (value) {
                  if (value != null) {
                    filterProvider.updatePriceFilter(value);
                  }
                },
                validationMessages: {
                  ValidationMessage.required: (_) => 'Select Price',
                },
                hintValue: "price",
              )
                  : CustomDropdownWidget<String>(
                formControlName: 'distance',
                labelText: 'Distance (km)',
                items: getKilometerItems(context),
                onChanged: (value) {
                  if (value != null) {
                    filterProvider.updateDistanceFilter(value);
                  }
                },
                validationMessages: {
                  ValidationMessage.required: (_) =>
                  'Select Distance',
                },
                hintValue: "distance",
              )),
            ),
            // Show filter button only when selectedSpecialty is "All"
            10.toHSB,
            Column(
              children: [
                24.toVSB,
                _buildFilterButton(context, isAllSpecialty, form),
              ],
            ),
          ],
        );
      },
    );
  }

  /// Builds the filter icon button with popup
  Widget _buildFilterButton(BuildContext context, bool isAllSpecialty, FormGroup form) {
    final searchNotifier = context.watch<SearchDoctorNotifier>();
    return GestureDetector(
      onTapDown: (TapDownDetails details) {
        final tapPosition = details.globalPosition;

        final List<PopupMenuEntry<String>> filterOptions = [
          PopupMenuItem<String>(
            value: "distance", // Changed to "distance" for consistency with formControlName
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(S.of(context).km),
                if (searchNotifier.selectedFilter == 'distance')
                  const Icon(Icons.check_box, color: AppColors.primaryLightColor),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: "price",
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Price"),
                if (searchNotifier.selectedFilter == 'price')
                  const Icon(Icons.check_box, color: AppColors.primaryLightColor),
              ],
            ),
          ),
          if (isAllSpecialty)
            PopupMenuItem<String>(
              value: "type", // Changed to "type" for consistency with formControlName
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(S.of(context).type),
                  if (searchNotifier.selectedFilter == 'type')
                    const Icon(Icons.check_box, color: AppColors.primaryLightColor),
                ],
              ),
            ),
          PopupMenuItem<String>(
            value: "clear", // Added Clear option, use a consistent value
            child: Text("Clear"),
          ),
        ];

        showMenu<String>(
          context: context,
          position: RelativeRect.fromLTRB(
            tapPosition.dx,
            tapPosition.dy,
            tapPosition.dx,
            tapPosition.dy,
          ),
          items: filterOptions,
        ).then((value) {
          if (value != null) {
            final searchNotifier = context.read<SearchDoctorNotifier>();
            if (value == "clear") {
              // Clear all filters and trigger API call
              form.control('doctor type').updateValue(null);
              form.control('distance').updateValue(null);
              form.control('price').updateValue(null);
              searchNotifier.resetFiltersAndState();
              searchNotifier.updateSelectedFilter(''); // Reset to default filter for dropdown
              searchNotifier.updateHint('Search by'); // Reset hint
            } else {
              searchNotifier.updateSelectedFilter(value);
              // Update hint only if not clearing
              if (value == 'distance') { // Updated 'km' to 'distance'
                searchNotifier.updateHint('Search by ${S.of(context).km}');
              } else if (value == 'price') {
                searchNotifier.updateHint('Search by Price');
              } else if (value == 'type') {
                searchNotifier.updateHint('Search by ${S.of(context).type}');
              }
            }
          }
        });
      },
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: AppColors.primaryLightColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.tune_rounded, color: AppColors.white),
      ),
    );
  }

  Widget buildFavoriteDoctorList(BuildContext context, int patientId,
      bool isFromNurse, bool isFromEditAppointment, String? appointmentType) {
    final searchNotifier = context.watch<SearchDoctorNotifier>();

    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        if (!searchNotifier.isFetchingMore &&
            searchNotifier.hasMore &&
            scrollInfo.metrics.pixels >=
                scrollInfo.metrics.maxScrollExtent - 200) {
          searchNotifier.loadMoreDoctors(
            role: searchNotifier.bookingfor ?? searchNotifier.selectedRole,
            patientId: searchNotifier.PatientId!,
            bookingRequestId: searchNotifier.bookingRequestId!,
            typeSpecialist: searchNotifier.speciality,
            appointmentBookingType: searchNotifier.bookingtype,
          );
        }
        return false;
      },
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: CommonListView<Data>(
          items: searchNotifier.searchDoctorListItems,
          /*  onTap: (doctors, index) {
            context.router.push(FavoriteDoctorDetailRoute());
          },*/
          contentBuilder: (context, doctorProfile, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                5.toVSB,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: CachedImageWidget(
                            imageUrl: doctorProfile.profilePhotoUrl,
                            fit: BoxFit.fill,
                            radius: 5,
                            forceRefresh: true,
                          ),
                        ),
                        16.toHSB,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("${doctorProfile.firstName}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                  fontWeight: FontWeight.bold,
                                )),
                            5.toVSB,
                            Text("${doctorProfile.typeName}",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                )),
                            5.toVSB,
                            Row(
                              children: [
                                Text("${doctorProfile.distance}Km",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                    )),
                                20.toHSB,
                                Text(
                                  "${doctorProfile.charge != null ? '$euro${doctorProfile.charge}' : ''}",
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
                            5.toVSB,
                            Row(
                              children: [
                                RatingBarIndicator(
                                  rating: double.tryParse(doctorProfile
                                      .averageRating
                                      ?.toString() ??
                                      '0.0') ??
                                      0.0,
                                  itemBuilder: (context, index) => const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                  itemCount: 5,
                                  itemSize: 18.0,
                                  direction: Axis.horizontal,
                                ),
                                /*const SizedBox(width: 8),*/
                                /* Text(
                                  "${doctorProfile.averageRating ?? '0.0'}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary,
                                  ),
                                ),*/
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        searchNotifier.isFavoriteDoctor(
                            index,
                            doctorProfile.id!,
                            patientId,
                            doctorProfile.isFavoriteDoctor ?? 0);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: doctorProfile.isFavoriteDoctor == 1?AppColors.white:AppColors.primaryLightColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          doctorProfile.isFavoriteDoctor == 1
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: doctorProfile.isFavoriteDoctor == 1 ? AppColors.redColor : Colors.white,
                          size: 20,
                        ),
                      ),
                    )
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
                        doctorProfile.address ?? '',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                    )
                  ],
                ),
                10.toVSB,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: (doctorProfile.charge != null &&
                                        doctorProfile.isAvailable_timeslot == 1)
                                    ? AppColors.primaryLightColor
                                    : Colors.transparent,
                                // remove shadow when disabled
                                blurRadius: 0,
                                offset: const Offset(1, 1),
                              ),
                            ],
                            color: (doctorProfile.charge != null &&
                                    doctorProfile.isAvailable_timeslot == 1)
                                ? AppColors.primaryLightColor
                                : AppColors.lightGray,
                            // disabled background color
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: (doctorProfile.charge != null &&
                                      doctorProfile.isAvailable_timeslot == 1)
                                  ? AppColors.primaryLightColor
                                  : AppColors.lightGray,
                              // disabled border color
                              width: 1,
                            )),
                        child: TextButton.icon(
                          onPressed: (doctorProfile.charge != null &&
                                  doctorProfile.isAvailable_timeslot == 1)
                              ? () {
                                  // Implement debounce here
                                  if (_debounce?.isActive ?? false)
                                    _debounce!.cancel();
                                  _debounce =
                                      Timer(const Duration(milliseconds: 500),
                                          () async {
                                    final notifier =
                                        context.read<BookAppointmentNotifier>();

                                    final doctorId = doctorProfile.id ?? 0;
                              final doctorCharge = doctorProfile.charge ?? 0;

                                    await notifier.bookAppointment(
                                        doctorId, isFromNurse);

                                    if (notifier.errorMessage != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(notifier.errorMessage!)),
                                );
                              } else {
                                context.router.push(
                                  FavoriteDoctorDetailRoute(
                                    isFromSearch: true,
                                    FavoriteDoctorData:
                                    notifier.doctorListResponse,
                                    charge: doctorCharge,
                                    patientId: patientId,
                                    isFromEditAppointment:
                                    isFromEditAppointment,
                                    isFromEditAppointmentNurse: isFromNurse,
                                    isFavorite: searchNotifier
                                        .searchDoctorListItems[index]
                                        .isFavoriteDoctor ==
                                        1,
                                    appointmentType: appointmentType,
                                  ),
                                );
                              }
                            });
                          }
                              : null,
                          // disables the button when condition fails
                          icon: const SizedBox.shrink(),
                          label: Text(
                            S.of(context).view_profile,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: (doctorProfile.charge != null &&
                                          doctorProfile.isAvailable_timeslot ==
                                              1)
                                      ? AppColors.white
                                      : AppColors
                                          .primaryLightColor, // text slightly faded when disabled
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}