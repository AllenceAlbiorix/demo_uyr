import 'dart:async'; // Import for Timer

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/BookingPatientDropdownDataResponse.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_request_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/get_edit_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/search_doctor_list_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/repositories/abstract_get_search_doctor_list_repository.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_segment_button.dart';

import '../../../../../shared/presentation/notifier/get_location_notifier.dart';

class SearchDoctorNotifier extends ChangeNotifier implements RoleNotifier {
  // UI state
  String _hintText = 'Search by';
  static const roleDoctor = 'Doctor';
  static const roleNurse = 'Nurse';
  String _selectedFilter = 'type';

  String get selectedFilter => _selectedFilter;

  bool _isSearching = false;
  final TextEditingController searchController = TextEditingController();

  bool get isSearching => _isSearching;

  String get searchText => searchController.text;

  String get hintText => _hintText;

  // Role
  String _selectedRole = roleDoctor;

  String get selectedRole => _selectedRole;

  // Dropdown data
  BookingPatientDropdownDataResponse? _dropdownData;

  BookingPatientDropdownDataResponse? get dropdownData => _dropdownData;

  GetEditAppointmentResponseData? _getEditAppointment;

  GetEditAppointmentResponseData? get getEditAppointment => _getEditAppointment;


  XFile? _selectedFile;

  XFile? get selectedFile => _selectedFile;

  final ImagePicker _picker = ImagePicker();

  // File name
  String? _fileName;

  bool fullScreenLoader = false;
  String get fileName => _fileName ?? 'No file chosen';

  List<Map<String, String>> _doctorProfiles = List.from([]);

  List<Map<String, String>> get filteredDoctorProfiles => _doctorProfiles;

  // Repository
  final AbstractGetSearchDoctorListRepository repository =
  sl<AbstractGetSearchDoctorListRepository>();

  // Global loading and error (e.g., for initial screen load or booking)
  bool _isLoading = false;

  set isLoading(bool value) {
    _isLoading = value;
    /*notifyListeners();*/
  }

  set fileName(String value) {
    _fileName = value;
    notifyListeners();
  }

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  bool get isLoading => _isLoading;

  String? bookingtype;

  String? bookingfor;

  // Booking request ID
  int? _bookingRequestId;

  int? get bookingRequestId => _bookingRequestId;

  set bookingRequestId(int? value) {
    _bookingRequestId = value;
  }

  int? _patientId;


  int ?speciality;



  int? get PatientId => _patientId;

  set PatientId(int? value) {
    _patientId = value;
  }

  // API data
  SearchDoctorListResponseModel? _searchDoctorList;

  SearchDoctorListResponseModel? get searchDoctorList => _searchDoctorList;

  List<Data> _searchDoctorListItems = [];

  List<Data> get searchDoctorListItems => _searchDoctorListItems;

  // Specific loading state for doctor list (filters/search)
  bool _isDoctorListLoading = false; // Renamed from _isLoading to avoid confusion
  bool get isDoctorListLoading => _isDoctorListLoading;

  String? _doctorListError;

  String? get doctorListError => _doctorListError;

/*  final Map<String, String> _doctorAddresses = {};*/

  int _currentPage = 1;
  bool _hasMore = true;
  bool _isFetchingMore = false; // For pagination loading at the bottom

  bool get isFetchingMore => _isFetchingMore;

  bool get hasMore => _hasMore;

  bool _isBookingComplete = false;
  final locationNotifier = sl<GetLocationNotifier>();

  // Filter state
  String? _selectedDistance;
  String? _selectedPrice; // This will hold 'low_to_high' or 'high_to_low'
  String? _selectedType;

/*  String getDoctorAddress(String idOrKey) {
    return _doctorAddresses[idOrKey] ?? 'Loading...';
  }*/

  // Fetch control
  bool _hasFetched = false;

  bool get hasFetched => _hasFetched;

  set hasFetched(bool value) => _hasFetched = value;

  // Debounce timer for search
  Timer? _debounce;

  // --- Methods ---

  // Initial data fetch for dropdowns, etc.
  Future<void> fetchDoctorDropdownDataOnce() async {
    if (_hasFetched) return;
    _hasFetched = true;
    await fetchPatientListDropdownData();
  }

  void setFullScreenLoader(bool loading){
    fullScreenLoader = loading;
    notifyListeners();
  }

  Future<void> fetchPatientListDropdownData() async {
    _isLoading = true; // Use global loading for initial data
    _errorMessage = null;
    notifyListeners();

    final result = await repository.getBookingPatientDropdownData();
    result.fold(
          (failure) {
        _errorMessage = failure.errorMessage;
        _dropdownData = null;
      },
          (data) {
        _dropdownData = data;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> bookAppointment(
      CreateAppointmentRequestModel requestModel, BuildContext context) async {
    _errorMessage = null;
    _isLoading = true; // Use global loading for booking
    notifyListeners();

    final result = await repository.postBookingRequestData(requestModel,selectedFile);
    result.fold(
          (failure) {
        _errorMessage = failure.errorMessage;
        _isLoading = false; // Turn off loading on error
      },
          (response) async {
        bookingRequestId = response.id ?? 0;
        PatientId = requestModel.patientId;
        speciality = requestModel.typeSpecialist;
        bookingtype = requestModel.appointmentBookingType.toLowerCase();
        bookingfor = requestModel.bookingFor;
        debugPrint("Booking successful: $bookingRequestId");
        _isBookingComplete = true; // Mark booking as complete

        ///Fetch doctor list immediately after booking
        _searchDoctorListItems.clear(); // Clear old list before fetching new
        resetFiltersAndState();
        // After booking, we load the first page of doctors.
        // The _isDoctorListLoading will be true during this.
        await fetchDoctorDetail(
            role: requestModel.bookingFor,
            patientId: requestModel.patientId,
            bookingRequestId: bookingRequestId!,
            typeSpecialist: speciality,
            appointmentBookingType: bookingtype,
            isInitial: true);
        _isLoading = false; // Turn off global loading once initial doctor list fetch starts
      },
    );
    notifyListeners(); // Notify to update UI after booking result
  }

  Future<void> pickFile() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery, // or ImageSource.camera
        imageQuality: 80,
      );

      if (pickedFile != null) {
        _selectedFile = pickedFile;
        _fileName = pickedFile.name;
      } else {
        _selectedFile = null;
        _fileName = 'No file chosen';
      }
    } catch (e) {
      _selectedFile = null;
      _fileName = 'Failed to pick file';
      if (kDebugMode) {
        print('Error picking file: $e');
      }
    }
    notifyListeners();
  }

  Future<void> fetchDoctorDetail({
    required String role,
    required int patientId,
    required int bookingRequestId,
    bool isInitial = false,
    int pageNo = 1,
    required String? appointmentBookingType,
    required int? typeSpecialist,
    String? searchQuery,
  }) async {
    // Set doctor list specific loading state
    _isDoctorListLoading = true;
    _doctorListError = null; // Clear previous errors
    // If not initial, this is for pagination, so we don't clear the list yet
    if (isInitial) {
      _currentPage = 1;
      _hasMore = true;
      _searchDoctorListItems.clear(); // Only clear for a fresh fetch
      _searchDoctorList = null;
    }
    notifyListeners(); // Notify that loading has started, potentially showing a spinner

    final result = await repository.getSearchDoctorDetail(
      pageNo: pageNo,
      role: role,
      patientId: patientId,
      bookingRequestId: bookingRequestId,
      typeSpecialist: typeSpecialist,
      appointmentBookingType: appointmentBookingType ?? 'normal',
      distance: _selectedDistance,
      price: _selectedPrice, // Pass the price filter to the repository
      filterTypeSpecialist: _selectedType,
      searchQuery: searchQuery,
    );

    result.fold(
          (failure) {
        _doctorListError = failure.errorMessage;
        _hasMore = false; // Stop loading more if there's an error
      },
          (data) async {
        _searchDoctorList = data;
        final newItems = data.data ?? [];

        // Apply client-side sorting if a price filter is active
        if (_selectedPrice != null) {
          if (_selectedPrice == 'price_low_to_high') {
            newItems.sort((a, b) => (a.charge ?? 0).compareTo(b.charge ?? 0));
          } else if (_selectedPrice == 'price_high_to_low') {
            newItems.sort((a, b) => (b.charge ?? 0).compareTo(a.charge ?? 0));
          }
        }


        // If it's an initial fetch or filters/search were applied, replace the list
        if (isInitial || _selectedDistance != null || _selectedPrice != null || _selectedType != null || (searchQuery != null && searchQuery.isNotEmpty)) {
          _searchDoctorListItems = newItems;
        } else {
          // For pagination, append new items, preventing duplicates
          final existingIds = _searchDoctorListItems.map((d) => d.id).toSet();
          final filteredNewItems = newItems.where((d) => !existingIds.contains(d.id)).toList();
          _searchDoctorListItems.addAll(filteredNewItems);
        }

        _hasMore = newItems.length == (data.perPage ?? 20); // Assuming backend sends perPage or default size
        _currentPage = pageNo; // Update current page only on success

        // Fetch addresses for new items
      /*  await Future.wait(newItems.map((doctor) async {
          final lat = double.tryParse(doctor.latitude ?? '');
          final lon = double.tryParse(doctor.longitude ?? '');
          if (lat != null && lon != null) {
            final docAddress = await locationNotifier.fetchAddressFromLatLng(
                lat, lon, google_map_api);
            _doctorAddresses[doctor.id.toString()] = docAddress;
          }
        }));*/
      },
    );

    _isDoctorListLoading = false; // Turn off doctor list loading
    notifyListeners(); // Notify to rebuild with new data or error
  }

  // Refactor fetchDoctorDetailOnce to use the main fetchDoctorDetail
  Future<void> fetchDoctorDetailOnce({
    required String role,
    required int patientId,
    required int bookingRequestId,
    required int? typeSpecialist,
    required String? appointmentBookingType,
  }) async {
    await fetchDoctorDetail(
        role: role,
        patientId: patientId,
        bookingRequestId: bookingRequestId,
        typeSpecialist: typeSpecialist,
        appointmentBookingType: appointmentBookingType,
        isInitial: true,
        searchQuery: searchText
    );
  }

  Future<void> loadMoreDoctors({
    required String role,
    required int patientId,
    required int bookingRequestId,
    int? typeSpecialist, String? appointmentBookingType,
  }) async {
    if (_isFetchingMore || !_hasMore || _isDoctorListLoading) return; // Prevent multiple fetches
    _isFetchingMore = true; // Set pagination loading
    notifyListeners();

    final nextPage = _currentPage + 1;

    await fetchDoctorDetail(
      role: role,
      patientId: patientId,
      bookingRequestId: bookingRequestId,
      typeSpecialist: typeSpecialist,
      appointmentBookingType: appointmentBookingType,
      pageNo: nextPage,
      isInitial: false, // Not an initial fetch
      searchQuery: searchText,
    );

    _isFetchingMore = false; // Reset pagination loading
    notifyListeners();
  }

  void resetFiltersAndState() {
    _selectedDistance = null;
    _selectedPrice = null;
    _selectedType = null;
    _hintText = 'Search by';
    searchController.clear();
    _triggerFilteredSearch(); // Trigger a fresh search after clearing filters
  }

  // This method combines filters and search and triggers a full refresh
  void _triggerFilteredSearch() {
    // Only proceed if essential booking info is available
    if (bookingRequestId == null || PatientId == null) {
      debugPrint("Cannot trigger search: BookingRequestId or PatientId is null. Skipping search.");
      // Optionally, you might want to fetch a default list if no booking is active
      // For now, we'll just return
      return;
    }
    fetchDoctorDetail(
      role: bookingfor ?? selectedRole,
      patientId: PatientId!,
      bookingRequestId: bookingRequestId!,
      typeSpecialist: speciality,
      appointmentBookingType: bookingtype,
      isInitial: true, // Always treat filter/search changes as initial fetch
      searchQuery: searchText,
    );
  }

  void updateDistanceFilter(String? distance) {
    if (_selectedDistance == distance) return; // No change, no refetch
    _selectedDistance = distance;
    _triggerFilteredSearch();
  }

  void updatePriceFilter(String? price) {
    if (_selectedPrice == price) return; // No change, no refetch
    _selectedPrice = price;
    _triggerFilteredSearch();
  }

  void updateTypeFilter(String? typeId) {
    if (_selectedType == typeId) return; // No change, no refetch
    _selectedType = typeId;
    _triggerFilteredSearch();
  }

  void updateSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }


  void updateHint(String value) {
    _hintText = value;

    if (value.contains('Kilometer')) {
      _selectedFilter = 'km';
    } else if (value.contains('Type')) {
      _selectedFilter = 'type';
    } else if (value.contains('Price')) {
      _selectedFilter = 'price';
    }
    // No need to notify here, _triggerFilteredSearch will do it if filter changed
    // or the UI itself will react to hintText
    notifyListeners();
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) {
      searchController.clear();
      // If search is toggled off, reset search and refetch without query
      _triggerFilteredSearch(); // Refetch initial list without search query
    }
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    // After clearing search, trigger a fresh API call to remove search results
    _triggerFilteredSearch();
  }

  void updateSearchText(String text) {
    // No need to notifyListeners here immediately, debounce will handle the fetch
    searchController.text = text;
    debugPrint('Search text updated: $text');
    _debounceSearch();
  }

  void _debounceSearch() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _triggerFilteredSearch(); // Trigger API call with current search text
    });
  }

  // `filteredDoctors` getter is now redundant if the API returns already filtered list.
  // It should just return `_searchDoctorListItems`.
  List<Data> get filteredDoctors => _searchDoctorListItems;


  Future<void> isFavoriteDoctor(
      int index,
      int doctorId,
      int patientId,
      int? isFavoriteDoctor,
      ) async {
    if (index < 0 || index >= _searchDoctorListItems.length) return;

    final action = isFavoriteDoctor == 0 ? "Add" : "Unfavorite";

    final result = await repository.isFavoriteDoctor(
      doctorId: doctorId,
      patientId: patientId,
      action: action,
    );

    result.fold(
          (failure) {
        _doctorListError = failure.errorMessage;
        notifyListeners();
      },
          (response) {
        final newFavoriteStatus = (isFavoriteDoctor == 1) ? 0 : 1;
        _searchDoctorListItems[index].isFavoriteDoctor = newFavoriteStatus;
        notifyListeners();
      },
    );
  }

  void setRole(String role) {
    _selectedRole = role;
    notifyListeners();
  }

  void toggleFavoriteStatus(int doctorId) {
    final index = searchDoctorListItems.indexWhere((d) => d.id == doctorId);
    if (index != -1) {
      final doctor = searchDoctorListItems[index];
      doctor.isFavoriteDoctor = (doctor.isFavoriteDoctor == 1) ? 0 : 1;
      notifyListeners();
    }
  }

  List<DropdownMenuItem<String>> getBookingTypeItems() {
    return const [
      DropdownMenuItem(value: '11', child: Text('Normal Booking')),
      DropdownMenuItem(value: '12', child: Text('Emergency Booking')),
    ];
  }
  Future<void> fetchEditAppointmentData(appointmentId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await repository.getEditAppointmentData(appointmentId: appointmentId);
    result.fold(
          (failure) {
        _errorMessage = failure.errorMessage;
        _getEditAppointment = null;
      },
          (data) {
        _getEditAppointment = data;
      },
    );

    _isLoading = false;
    setFullScreenLoader(false);
    notifyListeners();
  }
}