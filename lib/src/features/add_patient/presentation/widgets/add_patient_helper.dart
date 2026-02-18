import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/add_patient/presentation/notifier/add_patient_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_divider.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_radio_button.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';
// Import for the FullScreenMapDialog
import 'package:uyr_doctor/src/shared/presentation/widgets/full_screen_map_dialog.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/reactive_phone_field.dart';

class AddPatientHelper {
  // Renamed for clarity, this is for the preview map
  Completer<GoogleMapController> _previewMapControllerCompleter = Completer();
  final String w3wApiKey = "HEKP0U22"; // Replace with your W3W API Key for grid

  static final CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962), // Default location
    zoom: 14.4746,
  );

  // _selectedMarker is no longer needed here if notifier handles it fully.
  // For now, keeping it to reflect the original structure, but ideally notifier is the source of truth.

  List<String> getGender() {
    return ['Male', 'Female'];
  }

  int calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  Widget buildPersonalInfoForm(
      BuildContext context, bool isEdit, int? patientId) {
    final notifier = context.watch<AddPatientNotifier>();
    final form =
        notifier.form; // Assuming notifier.form is the correct FormGroup

    return Column(
      children: [
        20.toVSB,
        CustomDivider(text: S.of(context).personal_info, isVisible: true),
        20.toVSB,
        ReactiveForm(
          formGroup: form,
          child: Column(
            children: [
              // ... (rest of your form fields like First Name, Last Name, etc. remain unchanged)
              Row(
                children: [
                  Expanded(
                    child: CustomReactiveTextField(
                      isLable: true,
                      key: notifier.fieldKeys['First Name'],
                      formControlName: 'First Name',
                      labelText: S.of(context).first_name_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.firstNameRequired,
                      },
                      isRequired: true,
                      hintText: S.of(context).first_name_lbl,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomReactiveTextField(
                      key: notifier.fieldKeys['Last Name'],
                      formControlName: 'Last Name',
                      isLable: true,
                      labelText: S.of(context).last_name_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.lastNameRequired,
                      },
                      isRequired: true,
                      hintText: S.of(context).last_name_lbl,
                    ),
                  ),
                ],
              ),
              CustomReactiveTextField(
                formControlName: 'Name',
                isLable: true,
                labelText: S.of(context).full_name,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      AppValidations.fullNameRequire,
                },
                isRequired: false,
                hintText: S.of(context).full_name,
              ),
              CustomReactiveTextField(
                key: notifier.fieldKeys['Email'],
                formControlName: 'Email',
                isLable: true,
                labelText: S.of(context).email_lbl,
                validationMessages: {
                  ValidationMessage.pattern: (_) =>
                      AppValidations.emailRequired,
                },
                hintText: S.of(context).email_lbl,
              ),
            /*  Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            S.of(context).phone_no_lbl,
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppColors.primaryTextColour,
                            ),
                          ),
                          4.toHSB,
                          Text(
                            "*",
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.inputBorderColor,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:Consumer<AddPatientNotifier>(
                          builder: (context, notifier, _) {
                           return CountryCodePicker(
                              key: ValueKey(notifier.countryCode), // 👈 forces rebuild when code changes
                              onChanged: (country) {
                                notifier.updateCountryCode(country.dialCode ?? "+1",country.code ?? "US");
                              },
                              initialSelection: notifier.countryCode, // 👈 must be "+91" style
                              favorite: ['+91', '+1'], // better use codes you expect
                              showCountryOnly: false,
                              showOnlyCountryWhenClosed: false,
                              alignLeft: false,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  20.toHSB,
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: CustomReactiveTextField(
                        formControlName: 'Phone no',
                        isLable: false,
                        labelText: S.of(context).phone_no_lbl,
                        validationMessages: {
                          ValidationMessage.required: (_) => AppValidations.phoneRequired,
                          'invalidPhone': (_) => AppValidations.EnterValidPhoneNo,
                        },
                        onChanged: (value){
                          final dialCode = notifier.countryCode;
                          final control = form.control('Phone no');
                          final isValid = CountryUtils.validatePhoneNumber(value, dialCode);
                          if (isValid) {
                            control.removeError('invalidPhone');
                          } else {
                            control.setErrors({'invalidPhone': true});
                          }
                        },
                        keyboardType: TextInputType.number,
                        isRequired: true,
                        hintText: S.of(context).phone_no_lbl,
                      ),
                    ),
                  ),
                ],
              ),*/

              ReactivePhoneField(
                key: UniqueKey(),
                isRequired: true,
                label: 'Phone no',
                control: form.control('Phone no') as FormControl<PhoneNumber>,
              ),
              16.toVSB,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 1, // DOB takes more space
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              S.of(context).date_of_birth, // external label
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                    color: AppColors.primaryTextColour,
                                  ),
                            ),
                            4.toHSB,
                            Text("*",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(color: Colors.red)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ReactiveDatePicker<DateTime>(
                          key: notifier.fieldKeys['Dob'],
                          formControlName: 'Dob',
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          initialDate: DateTime(2000),
                          builder: (context, picker, child) {
                            final errorText =
                                picker.control.invalid && picker.control.touched
                                    ? AppValidations.dobRequired
                                    : null;
                            final selectedDate = picker.value;

                            if (selectedDate != null) {
                              final age = calculateAge(selectedDate);
                              final currentForm =
                                  ReactiveForm.of(context) as FormGroup?;
                              if (currentForm != null) {
                                final ageControl = currentForm.control('age');
                                if (ageControl.value != age.toString()) {
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) {
                                    if (ageControl.value != age.toString()) {
                                      // Check again in post frame
                                      ageControl.updateValue(age.toString());
                                    }
                                  });
                                }
                              }
                            }

                            return InkWell(
                                onTap: () async {
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: selectedDate ?? DateTime(2000),
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime.now(),
                                    builder: (context, child) {
                                      return Theme(
                                        data: Theme.of(context).copyWith(
                                          colorScheme: ColorScheme.light(
                                            primary:
                                                AppColors.primaryLightColor,
                                            onPrimary: Colors.white,
                                            onSurface:
                                                AppColors.primaryTextColor,
                                          ),
                                          dialogBackgroundColor: Colors.white,
                                        ),
                                        child: child!,
                                      );
                                    },
                                  );

                                  if (picked != null) {
                                    picker.control.updateValue(picked);
                                  }
                                },
                                child: InputDecorator(
                                  isEmpty: selectedDate == null, // 👈 important
                                  decoration: InputDecoration(
                                    labelText: "MM/DD/YYYY",
                                    errorText: errorText,
                                    border: const OutlineInputBorder(),
                                  ),
                                  child: selectedDate == null
                                      ? null
                                      : Text(
                                          DateFormat('MM-dd-yyyy')
                                              .format(selectedDate),
                                          style: TextStyle(
                                            color: AppColors.primaryTextColour,
                                          ),
                                        ),
                                ));
                          },
                        ),
                      ],
                    ),
                  ),
                  16.toHSB,
                  Expanded(
                    child: CustomReactiveTextField(
                      isLable: true,
                      // disable internal label
                      key: notifier.fieldKeys['age'],
                      formControlName: 'age',
                      hintText: S.of(context).age,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.ageRequired,
                      },
                      readonly: true,
                      labelText: 'Age',
                    ),
                  ),
                ],
              ),

              CustomReactiveRadioGroup(
                key: notifier.fieldKeys['gender'],
                formControlName: 'gender',
                labelText: 'Gender',
                validationMessages: {
                  ValidationMessage.required: (_) => 'Please select an option',
                },
                options: getGender(),
              ),
              20.toVSB,
              CustomDivider(text: S.of(context).location, isVisible: true),
              20.toVSB,
              CustomReactiveTextField(
                key: notifier.fieldKeys['Select Address'],
                formControlName: 'Select Address',
                isLable: true,
                labelText: S.of(context).select_address_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      AppValidations.selectAddress,
                },
                isRequired: true,
                hintText: S.of(context).select_address_lbl,
              ),
              CustomReactiveTextField(
                key: notifier.fieldKeys['Address'],
                formControlName: 'Address',
                isLable: true,
                readonly: true,
                labelText: S.of(context).address_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.Address,
                },
                isRequired: true,
                hintText: S.of(context).address_lbl,
              ),
              CustomReactiveTextField(
                key: notifier.fieldKeys['RendezVousPoint'],
                isLable: true,
                formControlName: 'RendezVousPoint',
                labelText: 'Select Rendez-vous Point Here',
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.w3wAddress,
                },
                hintText: 'Select Rendez-vous Point Here',
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomReactiveTextField(
                      key: notifier.fieldKeys['City'],
                      formControlName: 'City',
                      isLable: true,
                      readonly: false,
                      labelText: S.of(context).city_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) => AppValidations.city,
                      },
                      isRequired: true,
                      hintText: S.of(context).city_lbl,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomReactiveTextField(
                      key: notifier.fieldKeys['Country'],
                      formControlName: 'Country',
                      readonly: true,
                      isLable: true,
                      labelText: S.of(context).country_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.country,
                      },
                      isRequired: true,
                      hintText: S.of(context).country_lbl,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomReactiveTextField(
                      key: notifier.fieldKeys['State'],
                      formControlName: 'State',
                      isLable: true,
                      readonly: false,
                      labelText: S.of(context).state_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) => AppValidations.state,
                      },
                      isRequired: true,
                      hintText: S.of(context).state_lbl,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomReactiveTextField(
                      key: notifier.fieldKeys['Zip Code'],
                      isLable: true,
                      formControlName: 'Zip Code',
                      readonly: false,
                      labelText: S.of(context).zip_code_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.zipcode,
                      },
                      isRequired: true,
                      hintText: S.of(context).zip_code_lbl,
                    ),
                  ),
                ],
              ),
              CustomReactiveTextField(
                key: notifier.fieldKeys['W3W Address'],
                isLable: true,
                formControlName: 'W3W Address',
                labelText: S.of(context).w3w_address_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.w3wAddress,
                },
                hintText: S.of(context).w3w_address_lbl,
              ),

              30.toVSB,

              // MODIFIED SECTION FOR MAP PREVIEW AND FULLSCREEN BUTTON
              Container(
                height: 250, // Height of the map preview area
                child: Consumer<AddPatientNotifier>(
                  builder: (context, notifier, _) {
                    return Stack(
                      children: [
                        // Map Preview
                        ValueListenableBuilder<MapType>(
                          valueListenable: notifier.mapTypeNotifier,
                          builder: (context, mapType, _) {
                            return GoogleMap(
                              initialCameraPosition: _initialCameraPosition,
                              mapType: mapType,
                              myLocationEnabled: true,
                              myLocationButtonEnabled: false,
                              compassEnabled: true,
                              polylines: notifier.w3wGridPolylines,
                              markers: notifier.selectedMarker != null
                                  ? {notifier.selectedMarker!}
                                  : {},
                              onTap: (LatLng pos) async {
                                final words = await notifier.getW3WAddress(
                                  pos.latitude,
                                  pos.longitude,
                                );
                                final placemarks =
                                    await placemarkFromCoordinates(
                                        pos.latitude, pos.longitude);

                                String city = "",
                                    state = "",
                                    country = "",
                                    zipCode = "",
                                    fullAddress = "";
                                if (placemarks.isNotEmpty) {
                                  final place = placemarks.first;
                                  city = place.locality ?? "";
                                  state = place.administrativeArea ?? "";
                                  country = place.country ?? "";
                                  zipCode = place.postalCode ?? "";
                                  fullAddress = [
                                    place.name,
                                    place.street,
                                    place.subLocality,
                                    city,
                                    state,
                                    zipCode,
                                    country,
                                  ]
                                      .where((e) => e?.isNotEmpty ?? false)
                                      .join(", ");
                                }

                                if (words != null) {
                                  form
                                      .control('W3W Address')
                                      .updateValue(words);
                                  form.control('City').updateValue(city);
                                  form.control('State').updateValue(state);
                                  form.control('Country').updateValue(country);
                                  form.control('Zip Code').updateValue(zipCode);
                                  form
                                      .control('Address')
                                      .updateValue(fullAddress);
                                  form
                                      .control('Select Address')
                                      .updateValue(fullAddress);

                                  await notifier.getNearbyPlaces(
                                      notifier, pos.latitude, pos.longitude);

                                  notifier.updateSelectedMarker(
                                    Marker(
                                      markerId: const MarkerId("selected"),
                                      position: pos,
                                      infoWindow: InfoWindow(
                                        title: words,
                                        snippet: "$city, $state, $country",
                                      ),
                                    ),
                                  );

                                  // ✅ Draw grid only after marker is set
                                  await notifier.fetchAndDrawW3WGrid(
                                    center: pos,
                                    notifier: notifier,
                                    delta: 0.001,
                                    idPrefix: "w3w_grid_preview_",
                                  );
                                }
                              },
                              onMapCreated:
                                  (GoogleMapController controller) async {
                                if (!_previewMapControllerCompleter
                                    .isCompleted) {
                                  _previewMapControllerCompleter
                                      .complete(controller);
                                }
                                notifier.setMapController(controller);

                                // ✅ First-time marker at current location if none exists
                                if (notifier.selectedMarker == null) {
                                  try {
                                    final position =
                                        await notifier.getCurrentLocation();
                                    final pos = LatLng(
                                        position.latitude, position.longitude);
                                    final words = await notifier.getW3WAddress(
                                        pos.latitude, pos.longitude);
                                    final placemarks =
                                        await placemarkFromCoordinates(
                                      pos.latitude,
                                      pos.longitude,
                                    );

                                    String city = "",
                                        state = "",
                                        country = "",
                                        zipCode = "",
                                        fullAddress = "";
                                    if (placemarks.isNotEmpty) {
                                      final place = placemarks.first;
                                      city = place.locality ?? "";
                                      state = place.administrativeArea ?? "";
                                      country = place.country ?? "";
                                      zipCode = place.postalCode ?? "";
                                      fullAddress = [
                                        place.name,
                                        place.street,
                                        place.subLocality,
                                        city,
                                        state,
                                        zipCode,
                                        country,
                                      ]
                                          .where((e) => e?.isNotEmpty ?? false)
                                          .join(", ");
                                    }

                                    notifier.updateSelectedMarker(
                                      Marker(
                                        markerId: const MarkerId("selected"),
                                        position: pos,
                                        infoWindow: InfoWindow(
                                          title: words ?? "My Location",
                                          snippet: "$city, $state, $country",
                                        ),
                                      ),
                                    );

                                    await notifier.moveCamera(pos);

                                    if (words != null) {
                                      form
                                          .control('W3W Address')
                                          .updateValue(words);
                                      form.control('City').updateValue(city);
                                      form.control('State').updateValue(state);
                                      form
                                          .control('Country')
                                          .updateValue(country);
                                      form
                                          .control('Zip Code')
                                          .updateValue(zipCode);
                                      form
                                          .control('Address')
                                          .updateValue(fullAddress);
                                      form
                                          .control('Select Address')
                                          .updateValue(words);

                                      // ✅ Draw grid only after location is resolved
                                      await notifier.fetchAndDrawW3WGrid(
                                        center: pos,
                                        notifier: notifier,
                                        delta: 0.001,
                                        idPrefix: "w3w_grid_preview_",
                                      );
                                    }
                                  } catch (e) {
                                    debugPrint("Error getting location: $e");
                                  }
                                }

                              },
                              onCameraIdle: () async {
                                if (notifier.mapController != null &&
                                    notifier.selectedMarker != null) {
                                  final LatLngBounds visibleRegion =
                                      await notifier.mapController!
                                          .getVisibleRegion();
                                  final LatLng center = LatLng(
                                    (visibleRegion.northeast.latitude +
                                            visibleRegion.southwest.latitude) /
                                        2,
                                    (visibleRegion.northeast.longitude +
                                            visibleRegion.southwest.longitude) /
                                        2,
                                  );

                                  await notifier.fetchAndDrawW3WGrid(
                                    center: center,
                                    notifier: notifier,
                                    delta: 0.001,
                                    idPrefix: "w3w_grid_preview_",
                                  );
                                }
                              },
                              gestureRecognizers: <Factory<
                                  OneSequenceGestureRecognizer>>{
                                Factory<OneSequenceGestureRecognizer>(
                                  () => EagerGestureRecognizer(),
                                ),
                              },
                            );
                          },
                        ),

                        // Map/Satellite Toggle
                        Positioned(
                          left: 4,
                          top: 4,
                          child: ValueListenableBuilder<MapType>(
                            valueListenable: notifier.mapTypeNotifier,
                            builder: (context, mapType, _) {
                              return Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextButton(
                                        onPressed: () => notifier
                                            .mapTypeNotifier
                                            .value = MapType.normal,
                                        child: Text(
                                          "Map",
                                          style: TextStyle(
                                            color: mapType == MapType.normal
                                                ? Theme.of(context).primaryColor
                                                : Colors.black,
                                            fontWeight:
                                                mapType == MapType.normal
                                                    ? FontWeight.bold
                                                    : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 1,
                                        height: 30,
                                        color: Colors.grey.shade300,
                                      ),
                                      TextButton(
                                        onPressed: () => notifier
                                            .mapTypeNotifier
                                            .value = MapType.satellite,
                                        child: Text(
                                          "Satellite",
                                          style: TextStyle(
                                            color: mapType == MapType.satellite
                                                ? Theme.of(context).primaryColor
                                                : Colors.black,
                                            fontWeight:
                                                mapType == MapType.satellite
                                                    ? FontWeight.bold
                                                    : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        // Fullscreen Button
                        Positioned(
                          top: 8,
                          right: 8,
                          child: FloatingActionButton.small(
                            heroTag: 'map_preview_fullscreen_fab',
                            tooltip: 'Full Screen Map',
                            backgroundColor:
                                AppColors.primaryLightColor.withOpacity(0.8),
                            child: const Icon(Icons.fullscreen,
                                color: Colors.white),
                            onPressed: () async {
                              CameraPosition dialogInitialCameraPos =
                                  _initialCameraPosition;
                              double currentZoom = _initialCameraPosition.zoom;

                              if (_previewMapControllerCompleter.isCompleted) {
                                try {
                                  final previewController =
                                      await _previewMapControllerCompleter
                                          .future;
                                  currentZoom =
                                      await previewController.getZoomLevel();
                                  LatLngBounds visibleRegion =
                                      await previewController
                                          .getVisibleRegion();
                                  LatLng currentCenter = LatLng(
                                    (visibleRegion.northeast.latitude +
                                            visibleRegion.southwest.latitude) /
                                        2,
                                    (visibleRegion.northeast.longitude +
                                            visibleRegion.southwest.longitude) /
                                        2,
                                  );
                                  dialogInitialCameraPos = CameraPosition(
                                      target: currentCenter, zoom: currentZoom);
                                } catch (e) {
                                  debugPrint(
                                      "Error getting preview camera: $e");
                                }
                              }

                              if (notifier.selectedMarker != null) {
                                dialogInitialCameraPos = CameraPosition(
                                  target: notifier.selectedMarker!.position,
                                  zoom: currentZoom,
                                );
                              }

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  fullscreenDialog: true,
                                  builder: (dialogContext) =>
                                      FullScreenMapDialog(
                                    notifier: notifier,
                                    form: form,
                                    initialCameraPosition:
                                        dialogInitialCameraPos,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              // ... (rest of your form fields like Medical History, Submit button, etc. remain unchanged)
              20.toVSB,
              CustomDivider(
                  text: S.of(context).patient_history, isVisible: true),
              20.toVSB,
              CustomReactiveTextField(
                isLable: true,
                isRequired: false,
                formControlName: 'Medical History',
                labelText: S.of(context).medical_history_lbl,
                maxLines: 4,
                validationMessages: {
                  // ValidationMessage.required: (_) => AppValidations.medicalHistoryRequired, // Example
                },
                hintText: S.of(context).medical_history_lbl,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (isEdit) {
                      notifier.submitEditPatientForm(context, patientId!);
                    } else {
                      notifier.submitAddPatientForm(context);
                    }
                  },
                  child: Text(S.of(context).submit),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
