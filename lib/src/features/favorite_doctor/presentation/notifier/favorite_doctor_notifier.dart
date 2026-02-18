import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/search_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/repositories/abstract_get_favorite_doctor_list_repository.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/time_sloat_notifier.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_segment_button.dart';

import '../../../../shared/presentation/notifier/get_location_notifier.dart';
import '../../domain/models/favorite_doctor_response_model.dart';

class FavoriteDoctorNotifier extends ChangeNotifier implements RoleNotifier {
  final AbstractGetFavoriteDoctorListReository repository =
  sl<AbstractGetFavoriteDoctorListReository>();

  static const roleDoctor = 'Doctor';
  static const roleNurse = 'Nurse';

  String _selectedRole = roleDoctor;

  String get selectedRole => _selectedRole;

  FavoriteDoctorResponseModel? fullFavoriteDoctorResponse;
  List<FavoriteData> currentList = [];
  List<FavoriteData> _filteredList = []; // For local search

  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasMore = true;
  int _pageNo = 1;

  bool _isSearching = false;
  String _hintText = 'Search by';
  String? errorMessage;
  final TextEditingController searchController = TextEditingController();

  int _currentPage = 1;
  bool _hasMore = true;
  bool isFetchingMore = false;

  DateTime selectedDate = DateTime.now();
  DateTime currentMonth = DateTime.now();
  String? selectedTime;
  final locationNotifier = sl<GetLocationNotifier>();

  bool get isSearching => _isSearching;

  String get hintText => _hintText;

  String get searchText => searchController.text;
  bool _hasFetched = false;

  final saved = sl<ObjectBoxService>().getUser();

  String _address = '';
  String _patientddress = '';

  String get address => _address;

  String get patientaddress => _patientddress;
  final Map<String, String> _doctorAddresses = {};
  final Map<String, String> _patientAddresses = {}; // key: doctor ID or index

  String getDoctorAddress(String idOrKey) {
    return _doctorAddresses[idOrKey] ?? 'Loading...';
  }

  String getPatientAddress(String patientId) =>
      _patientAddresses[patientId] ?? 'Loading...';

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) searchController.clear();
    _filterList(); // Reset filter when toggling search off
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    _filterList(); // Clear filter when clearing search text
    notifyListeners();
  }

  void updateSearchText(String text) {
    _filterList(); // Filter list whenever search text changes
    notifyListeners();
  }

  // Local Search/Filter functionality
  void _filterList() {
    if (searchController.text.isEmpty) {
      _filteredList = List.from(currentList); // Show all if search is empty
    } else {
      _filteredList = currentList.where((doctor) {
        final doctorName = doctor.firstName?.toLowerCase() ?? '';
        final searchText = searchController.text.toLowerCase();
        return doctorName.contains(searchText);
      }).toList();
    }
    notifyListeners(); // Notify listeners after filtering
  }

  List<FavoriteData> get filteredDoctorList {
    return _filteredList;
  }

  Future<List<String>> updateDate(DateTime date, TimeSloatApi timeSloatApi, int doctorId,BuildContext context,{isFromCalender = false}) async {
    selectedDate = date;
    currentMonth = date;
    if(isFromCalender){
      await timeSloatApi.bookAppointment(doctorId, date,context.read<FavoriteDoctorMoreNotifier>());
    }
    notifyListeners();
    return timeSloatApi.response?.availableDates ?? [];
  }


  void updateSelectedDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void updateSelectedTime(String time) {
    selectedTime = time;
    notifyListeners();
  }

  Future<void> deleteFavoritDoctor(
      BuildContext context,
      int index,
      int doctorId,
      int patientId,
      int? isFavoriteDoctor,
      ) async {
    // Correctly get the doctor from the filtered list to remove
    final doctorToDelete = filteredDoctorList[index];

    final result = await repository.deleteFavoriteDoctor(
      doctorId: doctorId, // Use the ID of the specific doctor
      patientId: patientId,
      action: "Unfavorite",
    );

    result.fold(
          (failure) {
        errorMessage = failure.errorMessage;
      },
          (response) {

        // Remove from both currentList and filteredList
        currentList.removeWhere((d) => d.id == doctorToDelete.id);
        _filteredList.removeWhere((d) => d.id == doctorToDelete.id);

        final searchNotifier = context.read<SearchDoctorNotifier>();
        final indexInSearchList = searchNotifier.searchDoctorListItems
            .indexWhere((d) => d.id == doctorId);
        if (indexInSearchList != -1) {
          searchNotifier.searchDoctorListItems[indexInSearchList]
              .isFavoriteDoctor = 0; // or 1/ force UI rebuild
        }
        fetchFavoriteDoctorList();
      },
    );

    notifyListeners();
  }

  Future<void> setRole(String role) async {
    if (_selectedRole != role) {
      _selectedRole = role;
      currentList.clear();
      _filteredList.clear(); // Clear filtered list too
      errorMessage = null;
      notifyListeners(); // optional: show loading immediately
      await fetchFavoriteDoctorList(isInitial: true);
      notifyListeners();
    }
  }

  @override
  void setFilterType(String type) {}

  Future<void> fetchDoctorDetailOnce(BuildContext? context) async {
    await fetchFavoriteDoctorList(isInitial: true);
  }

  Future<void> fetchFavoriteDoctorList({bool isInitial = false}) async {
    isLoading = true;
    errorMessage = null;
    _currentPage = 1;
    _hasMore = true;
    currentList.clear();
    _filteredList.clear(); // Clear filtered list when fetching new data
    notifyListeners();

    final result = await repository.getFavoriteDoctorDetail(
        pageNo: _currentPage, role: _selectedRole);

    result.fold((failure) {
      errorMessage = failure.errorMessage;
      currentList = [];
      _filteredList = [];
    }, (response) async {
      final fetchedData = response.data ?? [];
      currentList = fetchedData;
      _filteredList = List.from(currentList); // Initialize filtered list
      _hasMore = fetchedData.isNotEmpty;

      for (final doctor in currentList) {
        final lat = double.tryParse(doctor.doctorLatitude ?? '');
        final lon = double.tryParse(doctor.doctorLongitude ?? '');

        if (lat != null && lon != null) {
          final docAddress =
          await locationNotifier.getAddressFromLatLng(lat, lon);
          _doctorAddresses[doctor.id.toString()] = docAddress;
        }

        final patient = doctor.patientArr?.first;
        final patLat = double.tryParse(patient?.patientLatitude ?? '');
        final patLon = double.tryParse(patient?.patientLongitude ?? '');

        if (patLat != null && patLon != null) {
          final patAddress =
          await locationNotifier.getAddressFromLatLng(patLat, patLon);
          _patientAddresses[patient!.patientId.toString()] = patAddress;
        }

        notifyListeners(); // Notify after each address fetch
      }
    });

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadMoreDoctorList() async {
    if (isFetchingMore || !hasMore) return; // Use the notifier's hasMore

    isFetchingMore = true;
    notifyListeners();

    final nextPage = _currentPage + 1;
    final result = await repository.getFavoriteDoctorDetail(
        pageNo: nextPage, role: _selectedRole);

    result.fold(
          (failure) {
        hasMore = false; // Update hasMore here
      },
          (response) {
        final newData = response.data ?? [];
        if (newData.isNotEmpty) {
          currentList.addAll(newData);
          _filteredList = List.from(currentList); // Re-initialize filtered list after adding new data
          _currentPage = nextPage;
        } else {
          hasMore = false; // Update hasMore here
        }
      },
    );

    isFetchingMore = false;
    notifyListeners();
  }

  void resetDateAndTime() {
    selectedDate = DateTime.now();
    selectedTime = null;
  }
}