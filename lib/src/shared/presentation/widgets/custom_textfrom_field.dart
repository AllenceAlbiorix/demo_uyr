import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uuid/uuid.dart'; // ✅ Needed for sessionToken
import 'package:uyr_doctor/src/core/style/app_colors.dart';

import '../../../features/add_patient/presentation/notifier/add_patient_notifier.dart';

class CustomReactiveTextField extends StatefulWidget {
  final String formControlName;
  final String labelText;
  final String? hintText;
  final bool readonly;
  final bool isRequired;
  final Widget? prefixIcon;
  final Map<String, String Function(dynamic)> validationMessages;
  final int maxLines;
  final TextInputType? keyboardType;
  final bool notFromAddEditPatient;
  final bool isLable;
  final bool isfromContactus;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;

  const CustomReactiveTextField({
    Key? key,
    required this.formControlName,
    required this.labelText,
    this.hintText,
    this.readonly = false,
    this.prefixIcon,
    this.validationMessages = const {},
    this.maxLines = 1,
    this.notFromAddEditPatient = false,
    this.isRequired = false,
    this.isLable = false,
    this.keyboardType,
    this.isfromContactus = false,
    this.inputFormatters,
    this.textInputAction,
    this.onChanged,
  }) : super(key: key);

  @override
  State<CustomReactiveTextField> createState() =>
      _CustomReactiveTextFieldState();
}

class _CustomReactiveTextFieldState extends State<CustomReactiveTextField> {
  final String apiKey = "AIzaSyDoemwz8m5uBvjunbMetekrTyZYRyZaoH8";
  String? sessionToken;
  Timer? _debounce;

  void onSearchStarted() {
    if (sessionToken == null) {
      sessionToken = const Uuid().v4();
    }
  }

  Future<void> getSuggestions(AddPatientNotifier notifier, String input) async {
    if (input.length < 3) {
      notifier.updatePredictions([]);
      return;
    }

    onSearchStarted(); // Start session if not started

    final url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json"
        "?input=$input"
        "&key=$apiKey"
        "&sessiontoken=$sessionToken";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      notifier.updatePredictions(data["predictions"] ?? []);
    }
  }

  /// 🔹 Place Details API
  Future<void> getPlaceDetails(
      AddPatientNotifier notifier,
      FormGroup form,
      String placeId, {
        String? placeName,
      }) async {
    final url =
        "https://maps.googleapis.com/maps/api/place/details/json"
        "?place_id=$placeId"
        "&fields=address_components,geometry,formatted_address"
        "&key=$apiKey"
        "&sessiontoken=$sessionToken";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final result = data["result"];
      final location = result["geometry"]["location"];
      final description = result["formatted_address"];
      final lat = location["lat"];
      final lng = location["lng"];

      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);

      if (widget.formControlName == "Select Address") {
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          form.control('City').updateValue(place.locality ?? "");
          form.control('State').updateValue(place.administrativeArea ?? "");
          form.control('Country').updateValue(place.country ?? "");
          form.control('Zip Code').updateValue(place.postalCode ?? "");
          form.control('Address').updateValue(description ?? "");
          form.control('Select Address').updateValue(description ?? "");
          form.control("RendezVousPoint").updateValue("");
          final words = await notifier.getW3WAddress(lat, lng);
          if (words != null) {
            form.control('W3W Address').updateValue(words);
          }
        }
      } else if (widget.formControlName == "RendezVousPoint") {
        form.control('RendezVousPoint').updateValue(placeName ?? description);
        form.control('Address').updateValue(description ?? "");
        form.control('Select Address').updateValue(description ?? "");
        form.control('City').updateValue(
            placemarks.isNotEmpty ? placemarks.first.locality ?? "" : "");
        form.control('State').updateValue(
            placemarks.isNotEmpty ? placemarks.first.administrativeArea ?? "" : "");
        form.control('Country').updateValue(
            placemarks.isNotEmpty ? placemarks.first.country ?? "" : "");
        form.control('Zip Code').updateValue(
            placemarks.isNotEmpty ? placemarks.first.postalCode ?? "" : "");
        final words = await notifier.getW3WAddress(lat, lng);
        if (words != null) {
          form.control('W3W Address').updateValue(words);
        }
      }

      if (mounted) {
        final marker = Marker(
          markerId: const MarkerId('selected'),
          position: LatLng(lat, lng),
          infoWindow: InfoWindow(
              title: placeName ?? description),
        );
        notifier.updateSelectedMarker(marker);

        await notifier.moveCamera(LatLng(lat, lng));

        await notifier.fetchAndDrawW3WGrid(
          center: LatLng(lat, lng),
          notifier: notifier,
          delta: 0.0005,
          idPrefix: "w3w_grid_tf_",
        );
      }

      await notifier.getNearbyPlaces(notifier, lat, lng);
      notifier.updatePredictions([]);

      /// ✅ Clear sessionToken AFTER place details response
      sessionToken = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<AddPatientNotifier>();
    final form = ReactiveForm.of(context) as FormGroup;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.isLable)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: RichText(
              text: TextSpan(
                text: widget.labelText,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.primaryTextColour,
                ),
                children: widget.isRequired
                    ? [
                  TextSpan(
                    text: ' *',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: Colors.red),
                  ),
                ]
                    : [],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

        // 🔹 Address Autocomplete Field
        if (widget.formControlName == "Select Address") ...[
          ReactiveTextField<String>(
            formControlName: widget.formControlName,
            decoration: InputDecoration(
              hintText: widget.hintText ?? "Search address",
              prefixIcon: widget.prefixIcon ?? const Icon(Icons.location_on),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            onChanged: (control) {
              final text = control.value ?? "";
              // 🔹 Cancel previous timer if still active
              if (_debounce?.isActive ?? false) _debounce!.cancel();

              // 🔹 Start new debounce timer
              _debounce = Timer(const Duration(milliseconds: 300), () {
                getSuggestions(notifier, text);
              });
              // getSuggestions(notifier, text);
            },
          ),
          if (notifier.predictions.isNotEmpty)
            Container(
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: notifier.predictions.length,
                itemBuilder: (context, index) {
                  final p = notifier.predictions[index];
                  return ListTile(
                    leading: const Icon(Icons.place),
                    title: Text(p["description"]),
                    onTap: () async {
                      await getPlaceDetails(notifier, form, p["place_id"]);
                      notifier.updatePredictions([]);
                    },
                  );
                },
              ),
            ),
        ]

        // 🔹 Rendez-vous Point Field
        else if (widget.formControlName == "RendezVousPoint") ...[
          ReactiveTextField<String>(
            formControlName: widget.formControlName,
            decoration: InputDecoration(
              hintText: widget.hintText ?? "Search Rendez-vous Point",
              prefixIcon: widget.prefixIcon ?? const Icon(Icons.place),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            onChanged: (control) {
              final text = control.value ?? "";
              notifier.filterNearbyPlaces(text);
            },
            onTap: (control) {
              if (notifier.nearbyPlaces.isEmpty && notifier.selectedMarker != null) {
                notifier.getNearbyPlaces(
                  notifier,
                  notifier.selectedMarker!.position.latitude,
                  notifier.selectedMarker!.position.longitude,
                );
              }
            },
          ),
          if (notifier.filteredNearbyPlaces.isNotEmpty)
            Container(
              height: 200,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: notifier.filteredNearbyPlaces.length,
                itemBuilder: (context, index) {
                  final place = notifier.filteredNearbyPlaces[index];
                  return ListTile(
                    leading: const Icon(Icons.location_city),
                    title: Text(place["name"]),
                    subtitle: Text(place["vicinity"] ?? ""),
                    onTap: () async {
                      await getPlaceDetails(
                        notifier,
                        form,
                        place["place_id"],
                        placeName: place["name"],
                      );
                      notifier.filterNearbyPlaces("");
                    },
                  );
                },
              ),
            ),
        ]

        // 🔹 Default Text Field
        else
          ReactiveTextField<String>(
            formControlName: widget.formControlName,
            autofocus: false,
            maxLines: widget.maxLines,
            readOnly: widget.readonly,
            inputFormatters: widget.inputFormatters,
            textInputAction: widget.textInputAction,
            maxLength:
            (widget.formControlName == 'Phone no' && widget.isfromContactus)
                ? 12
                : (widget.formControlName == 'Phone no')
                ? 10
                : null,
            decoration: InputDecoration(
              hintText: widget.hintText,
              counterText: '',
              helperText: widget.notFromAddEditPatient ? null : '',
              contentPadding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
              hintStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors().textFieldIconColor,
              ),
              alignLabelWithHint: widget.maxLines > 1,
              prefixIcon: widget.prefixIcon,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.inputBorderColor),
                borderRadius: BorderRadius.circular(12.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.primaryLightColor),
                borderRadius: BorderRadius.circular(12.0),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.red),
                borderRadius: BorderRadius.circular(12.0),
              ),
              fillColor: Colors.white,
            ),
            style: Theme.of(context).textTheme.labelMedium,
            validationMessages: widget.validationMessages,
            keyboardType: widget.keyboardType ??
                (widget.maxLines > 1
                    ? TextInputType.multiline
                    : TextInputType.text),
            onChanged: widget.onChanged != null
                ? (control) => widget.onChanged!(control.value ?? "")
                : null,
          ),
      ],
    );
  }
}
