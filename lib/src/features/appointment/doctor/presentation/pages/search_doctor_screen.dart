import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/style/app_text_style.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/search_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/widgets/search_doctor_helper.dart';

@RoutePage()
class SearchDoctorScreen extends StatefulWidget {
  final String? selectedSpecialty;
  final bool isFromNurse;
  final int patientId;
  final bool isFromEditAppointment;
  final String? appointmentType;

  const SearchDoctorScreen({
    super.key,
    this.selectedSpecialty,
    this.isFromNurse = false,
    required this.patientId,
    this.isFromEditAppointment = false,
      this.appointmentType});

  @override
  State<SearchDoctorScreen> createState() => _SearchDoctorScreenState();
}

class _SearchDoctorScreenState extends State<SearchDoctorScreen>
    with AutoRouteAwareStateMixin<SearchDoctorScreen> {

  @override
  void initState() {
    super.initState();
    final notifier = Provider.of<SearchDoctorNotifier>(context, listen: false);
    notifier.searchController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<SearchDoctorNotifier>();
    final searchDoctorHelper = SearchDoctorHelper();

    return Scaffold(
      body: Column(
        children: [
          // 🔹 Header
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              bottom: 12,
            ),
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xff2c44a4),
                  Color(0xFF3B53AF),
                  Color(0xFF4A62BA),
                ],
                stops: [0.5, 0.8, 1.0],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      widget.isFromNurse
                          ? S.of(context).search_nurse
                          : S.of(context).search_doctor,
                      style: AppTextStyle.xxxLargeBlack.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: notifier.searchController,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.only(left: 16),
                      hintText: widget.isFromNurse
                          ? S.of(context).search_nurse
                          : S.of(context).search_doctor,
                      border: InputBorder.none,
                      fillColor: Colors.white,
                      filled: true,
                    ),
                    style: const TextStyle(
                      color: AppColors.primaryTextColour,
                      fontSize: 12,
                    ),
                    onChanged: (value) {
                      notifier.updateSearchText(value);
                      debugPrint("Search text changed: $value");
                    },
                  ),
                ),
              ],
            ),
          ),

          // 🔹 Always show search form (outside of list condition)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: searchDoctorHelper.buildDoctorSearchForm(
              context,
              widget.selectedSpecialty,
              widget.isFromNurse,
            ),
          ),

          // 🔹 Doctor/Nurse List
          Expanded(
            child: notifier.isDoctorListLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : notifier.searchDoctorListItems.isEmpty
                ? Center(
              child: Text(
                widget.isFromNurse
                    ? "No Nurse Found"
                    : "No Doctor Found",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(
                  color: Colors.grey,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
                : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  searchDoctorHelper.buildFavoriteDoctorList(
                    context,
                    widget.patientId,
                    widget.isFromNurse,
                    widget.isFromEditAppointment,
                                widget.appointmentType),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
