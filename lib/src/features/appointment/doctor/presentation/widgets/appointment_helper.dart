


import 'package:reactive_forms/reactive_forms.dart';

class AppointmentHelper{
// Define the FormGroup
  FormGroup buildDoctorAppointmentForm() => FormGroup({
    'patient': FormControl<String>(
      validators: [Validators.required],
    ),
    'specialty': FormControl<String>(
      validators: [Validators.required],
    ),
    'bookingType': FormControl<String>(
      validators: [Validators.required],
    ),
    'visitType': FormControl<String>(
      validators: [Validators.required],
    ),
    'medicalRecommendation': FormControl<String>(
      validators: [Validators.required],
    ),
    'otherReason': FormControl<String>(
      validators: [Validators.required],
    ),
    'medicalHistory': FormControl<List<String>>(
      validators: [
        Validators.required,
      ],
    ),
    'medicalHistoryNone': FormControl<bool>(value: false),
    'isEmergencyBooking': FormControl<bool>(value: false),
    'otherDetails': FormControl<String>(
      validators: [Validators.required],
    ),
  });


  // List of medical conditions for the checkbox group
  List<String> getMedicalConditions() {
    return [
      'Thyroid Problems',
      'Varicose Veins',
      'Arthritis/Rheumatism',
      'Back Problems',
      'Other',
      'Headaches',
      'Eczema/Psoriasis',
      'Epilepsy',
      'Fungal Infection',
      'High/Low Blood Pressure',
      'Cancer',
      'Claustrophobia',
      'Diabetes',
      'Heart Condition',
      'IBS/Bowel Problems',
      'Asthma/Lung Problems',
      'Muscular Pain',
    ];
  }

  // Dynamic list of options for medical recommendation radio group
  List<String> getMedicalRecommendationOptions() {
    // Example static list; can be replaced with API call
    return ['Yes', 'No'];
  }

}