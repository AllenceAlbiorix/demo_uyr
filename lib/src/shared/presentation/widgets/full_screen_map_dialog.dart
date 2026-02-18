import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart'; // Ensure AddPatientNotifier uses this or similar for context.watch
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart'; // Assuming AppColors is used
import 'package:uyr_doctor/src/features/add_patient/presentation/notifier/add_patient_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';

class FullScreenMapDialog extends StatefulWidget {
  final AddPatientNotifier notifier;
  final FormGroup form;
  final CameraPosition initialCameraPosition; // Pass this from AddPatientHelper

  const FullScreenMapDialog({
    Key? key,
    required this.notifier,
    required this.form,
    required this.initialCameraPosition,
  }) : super(key: key);

  @override
  _FullScreenMapDialogState createState() => _FullScreenMapDialogState();
}

class _FullScreenMapDialogState extends State<FullScreenMapDialog> {
  late Completer<GoogleMapController> _fullScreenMapControllerCompleter;

  @override
  void initState() {
    super.initState();
    _fullScreenMapControllerCompleter = Completer<GoogleMapController>();
  }

  @override
  Widget build(BuildContext context) {
    // widget.notifier is used for method calls and ValueListenable for mapType.
    // final AddPatientNotifier notifier = widget.notifier; // This line is implicitly used via widget.notifier
    final FormGroup form = widget.form;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Location'),
        backgroundColor: AppColors.primaryLightColor, // Example color
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ReactiveForm(
        formGroup: form,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomReactiveTextField(
                isLable: true,
                formControlName: 'RendezVousPoint',
                labelText: 'Select Rendez-vous Point Here',
                validationMessages: {
                  ValidationMessage.required: (_) => AppValidations.w3wAddress,
                },
                hintText: 'Select Rendez-vous Point Here',
              ),
            ),
            Expanded(
              child: ValueListenableBuilder<MapType>(
                valueListenable: widget.notifier.mapTypeNotifier,
                builder: (context, mapType, _) {
                  // Use context.watch for properties that trigger rebuilds from ChangeNotifier
                  final AddPatientNotifier listenedNotifier = context.watch<AddPatientNotifier>();

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Stack(
                      children: [
                        GoogleMap(
                          initialCameraPosition: widget.initialCameraPosition,
                          mapType: mapType, // From ValueListenableBuilder
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          compassEnabled: true,
                          polylines: listenedNotifier.w3wGridPolylines, // Use listenedNotifier
                          markers: listenedNotifier.selectedMarker != null // Use listenedNotifier
                              ? {listenedNotifier.selectedMarker!}
                              : {},
                          onTap: (LatLng pos) async {
                            final words = await widget.notifier.getW3WAddress(pos.latitude, pos.longitude);
                            final placemarks = await placemarkFromCoordinates(pos.latitude, pos.longitude);

                            String city = "";
                            String state = "";
                            String country = "";
                            String zipCode = "";
                            String fullAddress = "";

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
                              ].where((e) => e?.isNotEmpty ?? false).join(", ");
                            }

                            if (words != null) {
                              form.control('W3W Address').updateValue(words);
                              form.control('City').updateValue(city);
                              form.control('State').updateValue(state);
                              form.control('Country').updateValue(country);
                              form.control('Zip Code').updateValue(zipCode);
                              form.control('Address').updateValue(fullAddress);
                              form.control('Select Address').updateValue(words);

                              await widget.notifier.getNearbyPlaces(widget.notifier, pos.latitude, pos.longitude);
                              widget.notifier.updateSelectedMarker( // This call will trigger rebuild via listenedNotifier
                                Marker(
                                  markerId: const MarkerId("selected"),
                                  position: pos,
                                  infoWindow: InfoWindow(
                                    title: words,
                                    snippet: "$city, $state, $country",
                                  ),
                                ),
                              );
                              await widget.notifier.fetchAndDrawW3WGrid(
                                center: pos,
                                notifier: widget.notifier,
                                delta: 0.001,
                                idPrefix: "w3w_grid_",
                              );
                            }
                          },
                          onMapCreated: (GoogleMapController controller) {
                            if (!_fullScreenMapControllerCompleter.isCompleted) {
                              _fullScreenMapControllerCompleter.complete(controller);
                            }
                       /*     widget.notifier.fetchAndDrawW3WGrid(
                              center: widget.initialCameraPosition.target,
                              notifier: widget.notifier,
                              delta: 0.001,
                              idPrefix: "w3w_grid_fullscreen_",
                            );*/
                          },
                          onCameraIdle: () async {
                            if (!_fullScreenMapControllerCompleter.isCompleted) return; // Guard clause
                            final GoogleMapController controller = await _fullScreenMapControllerCompleter.future;
                            final LatLngBounds visibleRegion = await controller.getVisibleRegion();
                            final LatLng center = LatLng(
                              (visibleRegion.northeast.latitude + visibleRegion.southwest.latitude) / 2,
                              (visibleRegion.northeast.longitude + visibleRegion.southwest.longitude) / 2,
                            );
                            await widget.notifier.fetchAndDrawW3WGrid(
                              center: center,
                              notifier: widget.notifier,
                              delta: 0.001,
                              idPrefix: "w3w_grid_fullscreen_",
                            );
                          },
                          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                            Factory<OneSequenceGestureRecognizer>(
                                  () => EagerGestureRecognizer(),
                            ),
                          },
                        ),
                        Positioned(
                          left: 10,
                          top: 10,
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextButton(
                                    onPressed: () => widget.notifier.mapTypeNotifier.value = MapType.normal,
                                    child: Text(
                                      "Map",
                                      style: TextStyle(
                                        color: mapType == MapType.normal ? Theme.of(context).primaryColor : Colors.black,
                                        fontWeight: mapType == MapType.normal ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                  Container(width: 1, height: 30, color: Colors.grey.shade300),
                                  TextButton(
                                    onPressed: () => widget.notifier.mapTypeNotifier.value = MapType.satellite,
                                    child: Text(
                                      "Satellite",
                                      style: TextStyle(
                                        color: mapType == MapType.satellite ? Theme.of(context).primaryColor : Colors.black,
                                        fontWeight: mapType == MapType.satellite ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
