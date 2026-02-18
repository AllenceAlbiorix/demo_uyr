import 'package:flutter/cupertino.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/repositories/abstract_get_patient_list_repository.dart';

class DoctorListNotifier extends ChangeNotifier {
  final AbstractGetPatientListRepository repository =
      sl<AbstractGetPatientListRepository>();

  final TextEditingController searchController = TextEditingController();

  String _hintText = 'Search by';
  bool _isSearching = false;
  bool _showTitle = true;
  String? errorMessage;

  bool get isSearching => _isSearching;

  String get searchText => searchController.text;

  String get hintText => _hintText;

  bool get showTitle => _showTitle;

  bool isLoading = false;

  /// Full doctor list from API
  List<AppointmentData> _allDoctors = [];

  /// Filtered list (for UI)
  List<AppointmentData> doctors = [];

  /// ✅ Fetch doctor list once from API
  Future<void> fetchDoctorList(int patientId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await repository.getDoctorAppointmentList(
      patientId: patientId,
    );

    result.fold(
      (failure) {
        errorMessage = failure.errorMessage;
      },
      (response) {
        _allDoctors = response.appointmentData ?? [];
        doctors = List.from(_allDoctors); // show full list initially
      },
    );

    isLoading = false;
    notifyListeners();
  }

  /// ✅ Local search (no API call)
  void updateSearchText(String text) {
    if (text.isEmpty) {
      doctors = List.from(_allDoctors); // restore full list
    } else {
      final query = text.toLowerCase();
      doctors = _allDoctors.where((doc) {
        final doctorName = (doc.doctorName ?? '').toLowerCase();
        final refId =
            (doc.ref_no ?? '').toLowerCase(); // assuming your field is refId
        return doctorName.contains(query) || refId.contains(query);
      }).toList();
    }
    notifyListeners();
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) {
      searchController.clear();
      doctors = List.from(_allDoctors); // reset list
    }
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    doctors = List.from(_allDoctors); // reset list
    notifyListeners();
  }

  void updateTitleVisibility(double offset) {
    final shouldShow = offset < 50;
    if (_showTitle != shouldShow) {
      _showTitle = shouldShow;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
