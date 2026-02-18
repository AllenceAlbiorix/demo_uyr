import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/repositories/abstract_get_patient_list_repository.dart';

class PatientListNotifier extends ChangeNotifier {
  final AbstractGetPatientListRepository repository =
  sl<AbstractGetPatientListRepository>();

  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  String _hintText = 'Search by';
  bool _isSearching = false;
  bool _showTitle = true;
  String? errorMessage;

  bool get isSearching => _isSearching;
  String get searchText => searchController.text;
  String get hintText => _hintText;
  bool get showTitle => _showTitle;

  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasMore = true;
  int _pageNo = 1;

  GetPatientListResponse? patientDetail;
  List<Data> patients = [];

  Timer? _debounce;

  PatientListNotifier() {
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 100) {
      fetchPatientDetail();
    }
  }

  Future<void> fetchPatientDetail({
    bool isInitial = false,
    bool isSearch = false,
  }) async {
    // 🚨 Guard: prevent multiple parallel calls
    if (isLoading || isLoadingMore) return;

    if (isInitial) {
      if (!isSearch) {
        patients.clear();
      }
      isLoading = true;
      isLoadingMore = false;
      _pageNo = 1;
      hasMore = true;
      errorMessage = null;
      notifyListeners();
    } else {
      if (!hasMore) return;
      isLoadingMore = true;
      notifyListeners();
    }

    try {
      final result = await repository.getPatientDetail(
        pageNo: _pageNo,
        keyword: searchController.text.trim(),
      );

      result.fold(
            (failure) {
          errorMessage = failure.errorMessage;
          hasMore = false;
        },
            (response) {
          final newPatients = response.data ?? [];

          if (_pageNo == 1) {
            patients = newPatients;
          } else {
            patients.addAll(newPatients);
          }

          // ✅ Remove duplicates (based on patient id)
          final seen = <int?>{};
          patients = patients.where((p) => seen.add(p.id)).toList();

          if (newPatients.isEmpty) {
            hasMore = false;
          } else {
            _pageNo++;
          }
        },
      );
    } catch (e) {
      errorMessage = e.toString();
      hasMore = false;
    } finally {
      isLoading = false;
      isLoadingMore = false;
      notifyListeners();
    }
  }

  void updateTitleVisibility(double offset) {
    final shouldShow = offset < 50;
    if (_showTitle != shouldShow) {
      _showTitle = shouldShow;
      notifyListeners();
    }
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) {
      searchController.clear();
      fetchPatientDetail(isInitial: true); // reload full list
    }
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    fetchPatientDetail(isInitial: true); // reload full list
    notifyListeners();
  }

  /// ✅ Debounced search trigger
  void updateSearchText(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _pageNo = 1;
      hasMore = true;

      if (text.trim().isEmpty) {
        // 👈 when field is cleared, reload all patients
        fetchPatientDetail(isInitial: true, isSearch: false);
      } else {
        fetchPatientDetail(isInitial: true, isSearch: true);
      }
    });
  }

  Future<void> deletePatient(int? index, int? patientId) async {
    if (index! < 0 || index >= patients.length) return;

    final result = await repository.deletePatient(patientId: patientId);

    result.fold(
          (failure) {
        errorMessage = failure.errorMessage;
      },
          (response) {
        patients.removeAt(index);
      },
    );

    notifyListeners();
  }

  @override
  void dispose() {
    scrollController.dispose();
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}
