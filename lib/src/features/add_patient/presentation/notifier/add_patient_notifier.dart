import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_request_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/repositories/abstract_add_patient_repository.dart';

import '../../../dashboard/patient_list/presentation/notifier/patient_list_notifier.dart';

class AddPatientNotifier extends ChangeNotifier {
  final AbstractAddPatientRepository patientRepository;

  /// Reactive Form
  late final FormGroup form;
  List<dynamic> predictions = [];
  Marker? selectedMarker;
  bool isSubmitting = false;
  GoogleMapController? mapController;
  Set<Polyline> w3wGridPolylines = {};
  List<dynamic> nearbyPlaces = [];
  String _countryCode = "+1";
  String _countryIsoCode = "+1";
  String get countryCode => _countryCode;
  List<dynamic> _filteredNearbyPlaces = []; // Added for RendezVousPoint search
  List<dynamic> get filteredNearbyPlaces => _filteredNearbyPlaces;
  final Map<String, GlobalKey> fieldKeys = {};
  // Getter


  String get countryIsoCode => _countryIsoCode;

  set countryIsoCode(String value) {
    _countryIsoCode = value;
  }
  final ValueNotifier<MapType> mapTypeNotifier = ValueNotifier(MapType.normal);// Added for W3W Grid

  AddPatientNotifier(this.patientRepository) {
    form = FormGroup({
      'First Name': FormControl<String>(validators: [Validators.required] ,),
      'Last Name': FormControl<String>(validators: [Validators.required]),
      'Email': FormControl<String>(validators: [Validators.pattern(AppValidations.emailRegex)]),
      'Phone no': FormControl<PhoneNumber>(),
      'age': FormControl<String>(validators: [Validators.required]),
      'gender': FormControl<String>(validators: [Validators.required]),
      'Address': FormControl<String>(validators: [Validators.required]),
      'City': FormControl<String>(validators: [Validators.required]),
      'State': FormControl<String>(validators: [Validators.required]),
      'Country': FormControl<String>(validators: [Validators.required]),
      'Zip Code': FormControl<String>(),
      'Dob': FormControl<DateTime>(validators: [Validators.required]),
      'Medical History': FormControl<String>(),
      'Name': FormControl<String>(),
      'Select Address': FormControl<String>(),
      'RendezVousPoint':FormControl<String>(),
      'W3W Address': FormControl<String>(),
    });
    for (final key in form.controls.keys) {
      fieldKeys[key] = GlobalKey();
    }
  }



  void setMapController(GoogleMapController controller) {
    mapController = controller;
  }


  void updateSelectedMarker(Marker marker) {
    selectedMarker = marker;
    notifyListeners();
  }

  void updatePredictions(List<dynamic> newPredictions) {
    predictions = newPredictions;
    notifyListeners();
  }

  // Method to update W3W grid polylines
  void updateW3WGrid(Set<Polyline> polylines) {
    w3wGridPolylines = polylines;
    notifyListeners();
  }

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services are disabled.");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permissions are denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permissions are permanently denied.");
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return position; // ✅ return position
  }

  Future<void> moveCamera(LatLng position, {double zoom = 8}) async {
    if (mapController != null) {
      await mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(position, zoom),
      );
    }
  }
  bool forceEditable = false;



  /*void validatePhoneNumber(String phoneNumber, String dialCode) {
    bool isValid = CountryUtils.validatePhoneNumber(phoneNumber, dialCode);
    if (!isValid) {
      print("The phone number is invalid.");
    }
  }*/
  void enableEditing() {
    forceEditable = true;
    notifyListeners();
  }

  void disableEditing() {
    forceEditable = false;
    notifyListeners();
  }


  void updateNearbyPlaces(List<dynamic> places) {
    nearbyPlaces = places;
    _filteredNearbyPlaces = places; // Initialize filtered list
    notifyListeners();
  }

  // New method for filtering nearby places
  void filterNearbyPlaces(String query) {
    if (query.isEmpty) {
      _filteredNearbyPlaces = nearbyPlaces;
    } else {
      _filteredNearbyPlaces = nearbyPlaces.where((place) {
        final name = place["name"].toString().toLowerCase();
        final vicinity = place["vicinity"].toString().toLowerCase();
        final lowerQuery = query.toLowerCase();
        return name.contains(lowerQuery) || vicinity.contains(lowerQuery);
      }).toList();
    }
    notifyListeners();
  }
  void updateCountryCode(String code,String countryIsoCode) {
    _countryCode = code;
    _countryIsoCode=countryIsoCode;
    notifyListeners();
  }
  Future<void> submitAddPatientForm(BuildContext context) async {
    final phoneControl = (form.control('Phone no').value as PhoneNumber);

    final fullPhoneNumber = phoneControl.international;

    if (!form.valid) {
      scrollToFirstError(context);
      form.markAllAsTouched();
      return;
    }
    final dobControl = form.control('Dob').value as DateTime?;
    final formattedDob =
    dobControl != null ? DateFormat('yyyy-MM-dd').format(dobControl) : null;
    isSubmitting = true;
    notifyListeners();

    int genderValue = 0; // default

    final gender = form.control('gender').value;

    if (gender != null) {
      if (gender.toString() == "Male") {
        genderValue = 0;
      } else if (gender.toString() == "Female") {
        genderValue = 1;
      }
    }
    final request = AddPatientRequestModel(
        id: "",
        firstName: form.control('First Name').value,
        lastName: form.control('Last Name').value,
        email: form.control('Email').value,
        phoneNumber: fullPhoneNumber,
        password: "",
        passwordConfirmation: "",
        dateOfBirth: formattedDob,
        age: int.tryParse(form.control('age').value ?? ""),
        gender: genderValue,
        address: form.control('Address').value,
        address2: "",
        area: "",
        city: form.control('City').value,
        state: form.control('State').value,
        country: form.control('Country').value,
        zipCode: form.control('Zip Code').value,
        symptoms: "",
        fullAddress: "",
        status: 0,
        medicalHistory: form.control('Medical History').value,
        bloodGroup: "",
        nickname: form.control('Name').value,
        w3wAddress: form.control('W3W Address').value,
        w3wLatitude: selectedMarker?.position.latitude,
        w3wLongitude: selectedMarker?.position.longitude,
        what3words: "",
        countryCode:"+${phoneControl.countryCode}" ,
        countryIsoCode: phoneControl.isoCode.name,
        latitude: selectedMarker?.position.latitude,
        longitude: selectedMarker?.position.longitude);

    final result = await patientRepository.addPatient(request);

    isSubmitting = false;
    notifyListeners();

    result.fold(
          (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.errorMessage)),
        );
      },
          (response) async {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(response.message ?? 'Patient added successfully')),
        );
        final patientListNotifier = context.read<PatientListNotifier>();

        await patientListNotifier.fetchPatientDetail(isInitial: true);
        Navigator.pop(context);
      },
    );
  }

  Future<void> fetchPatientDetailForEdit(
      BuildContext context, int patientId) async {
    form.reset();
    isSubmitting = true;
    notifyListeners();



    final result = await patientRepository.getPatientDetail(patientId);


    result.fold(
          (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.errorMessage)),
        );
      },
          (patient) async {
        // ✅ Handle phone number splitting
        if (patient.phoneNumber != null && patient.phoneNumber!.isNotEmpty) {
 /*         final rawPhone = patient.phoneNumber!.replaceAll(" ", "");

          if (rawPhone.length > 10) {
            final phoneNumber = rawPhone.substring(rawPhone.length - 10); // last 10 digits
            final countryCode = rawPhone.substring(0, rawPhone.length - 10); // rest as code

            updateCountryCode(countryCode,patient.countryIsoCode ?? "US");
            form.control('Phone no').value = phoneNumber;
          } else {
            // fallback: number has no code
            updateCountryCode("+1", "US");
            form.control('Phone no').value = rawPhone;
          }*/
          final rawPhone = patient.phoneNumber!.replaceAll(" ", "");
          final fullPhone = rawPhone.replaceAll(patient.countryCode ?? "+1", "");
          form.control('Phone no').value = PhoneNumber(
              isoCode: IsoCode.values.firstWhere((test) => test.name == patient.countryIsoCode,
                  orElse: () => IsoCode.US),
              nsn: fullPhone);
        }


        // ✅ Pre-fill the rest of the form
        form.control('First Name').value = patient.firstName;
        form.control('Last Name').value = patient.lastName;
        form.control('Email').value = patient.email;
        form.control('age').value = patient.age?.toString();
        form.control('gender').value = patient.gender == 0 ? "Male" : "Female";
        form.control('Address').value = patient.address;
        form.control('City').value = patient.city;
        form.control('State').value = patient.state;
        form.control('Country').value = patient.country;
        form.control('Zip Code').value = patient.zipCode;
        form.control('Dob').value = patient.dateOfBirth != null
            ? DateTime.tryParse(patient.dateOfBirth!)
            : null;
        form.control('Medical History').value = patient.medicalHistory;
        form.control('Name').value = patient.nickname;
        form.control('Select Address').value = patient.w3wAddress;
        form.control('W3W Address').value = patient.w3wAddress;

        // ✅ Handle map marker
        if (patient.w3wLatitude != null && patient.w3wLongitude != null) {
          final lat = double.tryParse(patient.w3wLatitude.toString());
          final lng = double.tryParse(patient.w3wLongitude.toString());

          if (lat != null && lng != null) {
            final pos = LatLng(lat, lng);

            updateSelectedMarker(
              Marker(
                markerId: const MarkerId("selected"),
                position: pos,
                infoWindow: InfoWindow(
                  title: patient.w3wAddress ?? "Selected Location",
                  snippet: "${patient.city}, ${patient.state}, ${patient.country}",
                ),
              ),
            );
            await moveCamera(pos);
          }
        }
      },
    );
    isSubmitting = false;
    notifyListeners();
  }


  void clearFormFields() {
    form.reset(value: {
      'First Name': '',
      'Last Name': '',
      'Email': '',
      'Phone no': PhoneNumber(nsn: "",isoCode: IsoCode.US),
      'age': '',
      'gender': '',
      'Address': '',
      'City': '',
      'State': '',
      'Country': '',
      'Zip Code': '',
      'Dob': null,
      'Medical History': '',
      'Name': '',
      'Select Address': '',
      'W3W Address': '',
    });
    selectedMarker = null;
    predictions = [];
    nearbyPlaces = [];
    _filteredNearbyPlaces = []; // Clear filtered list as well

    notifyListeners();
  }

  Future<void> submitEditPatientForm(
      BuildContext context, int patientId) async {
    if (!form.valid) {
      form.markAllAsTouched();
      return;
    }

    final dobControl = form
        .control('Dob')
        .value as DateTime?;
    final formattedDob =
    dobControl != null ? DateFormat('yyyy-MM-dd').format(dobControl) : null;

    isSubmitting = true;
    notifyListeners();

    int genderValue = 0; // default

    final gender = form
        .control('gender')
        .value;

    if (gender != null) {
      if (gender.toString() == "Male") {
        genderValue = 0;
      } else if (gender.toString() == "Female") {
        genderValue = 1;
      }
    }

    final phoneControl = form.control('Phone no').value as PhoneNumber;

    final request = AddPatientRequestModel(
        id: "",
        firstName: form
            .control('First Name')
            .value,
        lastName: form
            .control('Last Name')
            .value,
        email: form
            .control('Email')
            .value,
        phoneNumber: phoneControl.international,
        password: "",
        passwordConfirmation: "",
        dateOfBirth: formattedDob,
        age: int.tryParse(form
            .control('age')
            .value ?? ""),
        gender: genderValue,
        address: form
            .control('Address')
            .value,
        address2: "",
        area: "",
        city: form
            .control('City')
            .value,
        state: form
            .control('State')
            .value,
        country: form
            .control('Country')
            .value,
        zipCode: form
            .control('Zip Code')
            .value,
        symptoms: "",
        fullAddress: "",
        status: 0,
        medicalHistory: form
            .control('Medical History')
            .value,
        bloodGroup: "",
        nickname: form
            .control('Name')
            .value,
        w3wAddress: form
            .control('W3W Address')
            .value,
        w3wLatitude: selectedMarker?.position.latitude,
        w3wLongitude: selectedMarker?.position.longitude,
        what3words: "",
        countryCode:"+${phoneControl.countryCode}" ,
        countryIsoCode: phoneControl.isoCode.name,
        latitude: selectedMarker?.position.latitude,
        longitude: selectedMarker?.position.longitude);

    final result = await patientRepository.updatePatient(patientId, request);
    // 👆 new API call for edit

    isSubmitting = false;
    notifyListeners();

    result.fold(
          (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.errorMessage)),
        );
      },
          (response) async {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
              Text(response.message ?? 'Patient updated successfully')),
        );
        final patientListNotifier = context.read<PatientListNotifier>();
        await patientListNotifier.fetchPatientDetail(isInitial: true);
        Navigator.pop(context);
      },
    );
  }
  Future<String?> getW3WAddress(double lat, double lng) async {
    final url = Uri.parse(
      "https://api.what3words.com/v3/convert-to-3wa?coordinates=$lat,$lng&key=HEKP0U22",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['words'];
    } else {
      debugPrint("W3W API Error: ${response.body}");
      return null;
    }
  }

  Future<void> fetchAndDrawW3WGrid({
    required LatLng center,
    required AddPatientNotifier notifier,
    double delta = 0.001, // default ~110m radius// default blue with 50% opacity
    String idPrefix = "w3w_grid_",
  }) async {
    final southwest = LatLng(center.latitude - delta, center.longitude - delta);
    final northeast = LatLng(center.latitude + delta, center.longitude + delta);

    final url = Uri.parse(
      'https://api.what3words.com/v3/grid-section?bounding-box=${southwest.latitude},${southwest.longitude},${northeast.latitude},${northeast.longitude}&format=json&key=HEKP0U22',
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final lines = data['lines'] as List<dynamic>?;

        if (lines != null) {
          Set<Polyline> polylines = {};
          for (var line in lines) {
            final start = line['start'];
            final end = line['end'];
            polylines.add(
              Polyline(
                polylineId: PolylineId('$idPrefix${polylines.length}'),
                width: 1,
                color: AppColors.lightGray.withOpacity(0.4),
                points: [
                  LatLng(start['lat'], start['lng']),
                  LatLng(end['lat'], end['lng']),
                ],
              ),
            );
          }
          notifier.updateW3WGrid(polylines);
        }
      } else {
        debugPrint("W3W Grid API Error: ${response.statusCode} ${response.body}");
      }
    } catch (e) {
      debugPrint("Error fetching W3W grid: $e");
    }
  }
  Future<void> getNearbyPlaces(
      AddPatientNotifier notifier, double lat, double lng) async {
    final url =
        "https://maps.googleapis.com/maps/api/place/nearbysearch/json?location=$lat,$lng&radius=2000&type=point_of_interest&key=AIzaSyDoemwz8m5uBvjunbMetekrTyZYRyZaoH8";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data["results"] ?? [];
      notifier.updateNearbyPlaces(data["results"] ?? []);

      if (results.isNotEmpty) {
        // Optional: auto-fill first result - now handled by selection from list
        // form.control("RendezVousPoint").updateValue("");
      }
    }
  }
  void scrollToFirstError(BuildContext context) {
    // Find the first invalid control
    final firstErrorKey = form.controls.entries.firstWhere(
          (entry) => entry.value.invalid,
      orElse: () => MapEntry('', FormControl()),
    ).key;

    if (firstErrorKey.isNotEmpty && fieldKeys.containsKey(firstErrorKey)) {
      final key = fieldKeys[firstErrorKey];

      // Delay to ensure widget tree is built
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final contextField = key?.currentContext;
        if (contextField != null) {
          Scrollable.ensureVisible(
            contextField,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }


}