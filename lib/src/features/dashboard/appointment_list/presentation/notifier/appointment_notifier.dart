import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/latest_appointment_response_model.dart' show Doctors, Nurses;
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/repositories/abstract_get_appointment_list_repository.dart';

import '../../../../../shared/presentation/widgets/common_segment_button.dart';

class AppointmentNotifier extends ChangeNotifier implements RoleNotifier {
  static const roleDoctor = 'Doctor';
  static const roleNurse = 'Nurse';

  // Define filter types
  static const String filterNormal = 'Normal';
  static const String filterEmergency = 'Emergency';
  static const String filterAll = 'All'; // New: All filter type

  final AbstractGetAppointmentListRepository repository =
  sl<AbstractGetAppointmentListRepository>();

  String _selectedStatus = "Pending";
  String _selectedRole = roleDoctor;

  // Changed to a single current filter type that will be shared
  String _currentFilterType = filterAll; // Default to 'All' globally

  final TextEditingController searchController = TextEditingController();
  bool _isSearching = false;
  bool isLoading = false;
  String? errorMessage;

  // The _filterByRole map is no longer needed for current active filter synchronization
  // If you had other role-specific settings besides the current filter, you'd keep it.
  // For the filter synchronization, we now use _currentFilterType directly.

  // State maps per role-status
  final Map<String, List<Data>> _appointmentsByStatus = {};
  final Map<String, int> _pageByStatus = {};
  final Map<String, bool> _hasMoreByStatus = {};
  final Map<String, bool> _isFetchingMoreByStatus = {};

  List _latestFiveAppointments = [];
  List get latestFiveAppointments => _latestFiveAppointments;

  String get selectedStatus => _selectedStatus;
  String get selectedRole => _selectedRole;
  bool get isSearching => _isSearching;

  // Get current filter - now directly from _currentFilterType
  String get filterType => _currentFilterType;

  // Helper to create unique keys per role-status
  String _getCompositeKey(String role, String status) => '$role-$status';

  /// Get filtered appointments based on status, filter type, and search
  List<Data> getAppointments(String status) {
    final key = _getCompositeKey(_selectedRole, status);
    List<Data> appointments = _appointmentsByStatus[key] ?? [];

    // Apply booking type filter
    if (_currentFilterType == filterEmergency) { // Use _currentFilterType
      appointments =
          appointments.where((a) => a.bookingType?.toLowerCase() == 'emergency').toList();
    } else if (_currentFilterType == filterNormal) { // Use _currentFilterType
      appointments =
          appointments.where((a) => a.bookingType?.toLowerCase() == 'normal').toList();
    }
    // If _currentFilterType is 'All', no booking type filtering is applied here.

    // Apply search filter
    final searchQuery = searchController.text.trim().toLowerCase();
    if (searchQuery.isNotEmpty) {
      appointments = appointments.where((appointment) {
        final doctorName = appointment.doctorName?.toLowerCase() ?? '';
        final patientName = appointment.patientName?.toLowerCase() ?? '';
        final refNo = appointment.refNo?.toLowerCase() ?? '';

        return doctorName.contains(searchQuery) ||
            patientName.contains(searchQuery) ||
            refNo.contains(searchQuery);
      }).toList();
    }

    return appointments;
  }

  @override
  bool get isFetchingMore {
    final key = _getCompositeKey(_selectedRole, _selectedStatus);
    return _isFetchingMoreByStatus[key] ?? false;
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) searchController.clear();
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    notifyListeners();
  }

  void clearAllData() {
    _selectedStatus = "Pending";
    latestFiveAppointments.clear();
    _appointmentsByStatus.clear();
    searchController.clear();
    _currentFilterType = filterAll; // Reset global filter as well
    notifyListeners();
  }

  void clearAllAppointments() {
    _appointmentsByStatus.clear();
    notifyListeners();
  }

  void clearFilters() {
    searchController.clear();
    // No need to clear _currentFilterType here unless desired
    notifyListeners();
  }

  void updateSearchText(String text) {
    notifyListeners();
  }

  void setStatus(String status) {
    _selectedStatus = status;
    notifyListeners();
  }

  /// Set filter type for the current role (now applies globally)
  void setFilterType(String type) {
    _currentFilterType = type; // Update the single global filter
    // When the filter type changes, we need to notify listeners
    // so the UI's `getAppointments` getter re-evaluates with the new filter.
    notifyListeners();
  }

  /// Switch role and reset status; filter remains synchronized
  void setRole(String role) {
    _selectedRole = role;

    // Clear all cached data for appointments related to the previous role
    _appointmentsByStatus.clear();
    _pageByStatus.clear();
    _hasMoreByStatus.clear();
    _isFetchingMoreByStatus.clear();

    // Reset status to "Pending"
    _selectedStatus = "Pending";

    // The _currentFilterType is NOT reset here; it remains whatever it was,
    // thereby synchronizing the filter across roles.

    // Notify listeners immediately to reflect role and potentially filter changes
    notifyListeners(); // Important for UI to react quickly

    // Fetch initial data for default status with the new role
    // The filterType will already be set to _currentFilterType.
    fetchAppointmentsForStatus(_selectedStatus);
  }

  /// Fetch appointments for a status tab
  Future<void> fetchAppointmentsForStatus(String status) async {
    _selectedStatus = status;
    final key = _getCompositeKey(_selectedRole, status);
    await getAppointmentsFromApi(isInitial: true, status: status);
  }

  Future<void> getAppointmentsFromApi({
    bool isInitial = false,
    String? status,
  }) async {
    if (status == null) return;
    final key = _getCompositeKey(_selectedRole, status);

    isLoading = true;
    errorMessage = null;

    if (isInitial) {
      _pageByStatus[key] = 1;
      _appointmentsByStatus[key] = []; // Clear existing data for initial fetch
      _hasMoreByStatus[key] = true;
    }
    notifyListeners();

    final result = await repository.getAppointmentList(
      pageNo: _pageByStatus[key]!,
      role: _selectedRole,
      status: status,
    );

    result.fold(
          (failure) {
        errorMessage = failure.errorMessage;
        _appointmentsByStatus[key] = [];
        _hasMoreByStatus[key] = false;
      },
          (response) {
        // If it's an initial fetch, replace the data. Otherwise, append.
        if (isInitial) {
          _appointmentsByStatus[key] = response.data ?? [];
        } else {
          final existingData = _appointmentsByStatus[key] ?? [];
          _appointmentsByStatus[key] = [...existingData, ...(response.data ?? [])];
        }
        _appointmentsByStatus[key]
            ?.sort((a, b) => (b.id ?? 0).compareTo(a.id ?? 0));
        _pageByStatus[key] = response.currentPage ?? 1;
        _hasMoreByStatus[key] = response.nextPageUrl != null;
      },
    );

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadMoreAppointments(String? status) async {
    if (status == null) return;
    final key = _getCompositeKey(_selectedRole, status);

    if (_isFetchingMoreByStatus[key] == true || _hasMoreByStatus[key] == false)
      return;

    _isFetchingMoreByStatus[key] = true;
    notifyListeners();

    final nextPage = (_pageByStatus[key] ?? 1) + 1;
    final result = await repository.getAppointmentList(
      pageNo: nextPage,
      role: _selectedRole,
      status: status,
    );

    result.fold(
          (failure) {
        _hasMoreByStatus[key] = false;
      },
          (response) {
        final newData = response.data ?? [];
        final existingData = _appointmentsByStatus[key] ?? [];
        _appointmentsByStatus[key] = [...existingData, ...newData];
        _appointmentsByStatus[key]
            ?.sort((a, b) => (b.id ?? 0).compareTo(a.id ?? 0));
        _pageByStatus[key] = response.currentPage ?? nextPage;
        _hasMoreByStatus[key] = response.nextPageUrl != null;
      },
    );

    _isFetchingMoreByStatus[key] = false;
    notifyListeners();
  }

  Future<void> getLatestAppointments() async {
    isLoading = true;
    errorMessage = null;

    final result = await repository.getLatestAppointData();

    result.fold(
          (failure) {
        errorMessage = failure.errorMessage;
        _latestFiveAppointments = [];
      },
          (response) {
        final List<Doctors> doctorList = response.original?.data?.doctors ?? [];
        final List<Nurses> nurseList = response.original?.data?.nurses ?? [];

        // Merge lists
        _latestFiveAppointments = [...doctorList, ...nurseList];

        // Sort by latest appointment date & time (descending)
        final dateFormat = DateFormat('dd MMMM, yyyy hh:mm a'); // matches your API format
        _latestFiveAppointments.sort((a, b) {
          DateTime parseDateTime(String? date, String? time) {
            try {
              if (date == null || time == null) return DateTime(1970);
              return dateFormat.parse('$date $time');
            } catch (_) {
              return DateTime(1970);
            }
          }

          final dateA = parseDateTime(a.appointmentDate, a.appointmentTime);
          final dateB = parseDateTime(b.appointmentDate, b.appointmentTime);

          return dateB.compareTo(dateA); // latest first
        });
      },
    );

    isLoading = false;
    notifyListeners();
  }


  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}