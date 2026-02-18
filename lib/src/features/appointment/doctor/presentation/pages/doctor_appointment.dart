import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/BookingPatientDropdownDataResponse.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_request_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/book_appointment_notifier.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/search_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/widgets/emergency_policy_dialog.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_checkbox.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_divider.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_dropdown.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_radio_button.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textview.dart';

import '../../../../favorite_doctor/domain/models/favorite_doctor_response_model.dart';
import '../widgets/appointment_helper.dart';

@RoutePage()
class DoctorAppointment extends StatefulWidget {
  final bool fromDashboard;
  final bool isFromNurse;
  final bool isFromAppointment;
  final int? favoriteDoctorIndex;
  final dynamic FavoriteDoctorData;
  final int? charge;
  final int? doctorSuggestedId;
  final bool isFromEditAppointment;
  final bool isFromEditAppointmentNurse;

  const DoctorAppointment({
    super.key,
    this.fromDashboard = false,
    this.favoriteDoctorIndex,
    this.FavoriteDoctorData,
    this.isFromNurse = false,
    this.isFromAppointment = false,
    this.charge,
    this.doctorSuggestedId,
    this.isFromEditAppointment = false,
    this.isFromEditAppointmentNurse = false,
  });

  @override
  State<DoctorAppointment> createState() => _DoctorAppointmentState();
}

int? selectedPatientId;

class _DoctorAppointmentState extends State<DoctorAppointment>
    with SingleTickerProviderStateMixin {
  final AppointmentHelper appointmentHelper = AppointmentHelper();
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<String> _appBarTitle = ValueNotifier('Booking request');
  List<NurseMasterType> nurseDropDown = [];

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late FavoriteDoctorNotifier favoriteDoctorNotifier;
  late BookAppointmentNotifier bookAppointmentNotifier;

  late FormGroup form;

  String? medicalHistoryError;

  @override
  void initState() {
    final searchDoctorNotifier = context.read<SearchDoctorNotifier>();
    bookAppointmentNotifier = context.read<BookAppointmentNotifier>();
    bookAppointmentNotifier.resetKeys();

    searchDoctorNotifier.isLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      searchDoctorNotifier.setFullScreenLoader(true);
    });

    super.initState();
    _initializeForm();
    _initializeAnimation();
    _scrollController.addListener(_updateAppBarTitle);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _initializePatientListDropdown(searchDoctorNotifier);
      _initializeEmergencyPolicy();
      nurseDropDown = searchDoctorNotifier.dropdownData?.nurseMasterType ?? [];
      searchDoctorNotifier.fileName = "";

      if (widget.isFromEditAppointment) {
        await searchDoctorNotifier
            .fetchEditAppointmentData(widget.doctorSuggestedId!);

        final editData = searchDoctorNotifier.getEditAppointment;

        if (editData != null) {
          form.control('patient').value = editData.patientId?.toString();
          form.control('specialty').value = editData.typeSpecialist?.toString();
          form.control('visitType').value = editData.visitType?.toString();
          form.control('otherReason').value = editData.reason ?? '';
          final isRecommended = (editData.medicalRecommendation ?? 0) == 1;
          form.control('medicalRecommendation').value =
              isRecommended ? 'Yes' : 'No';
          if (isRecommended) {
            searchDoctorNotifier.fileName =
                (editData.medicalReportAttachment ?? 'No file attached')
                    .toString();
          } else {
            searchDoctorNotifier.fileName = ""; // clear if No
          }
          ;
          final selectedMedicalHistory = (editData.medicalHistory ?? "")
              .split(',') // split by comma only
              .map((e) => e
                  .replaceAll(r'\/', '/')
                  .trim()) // replace escaped slash with normal slash
              .toList();

          form.control('medicalHistory').value = selectedMedicalHistory;
          form.control('otherDetails').value = editData.description ?? '';
          form.control('bookingType').value =
              bookAppointmentNotifier.bookingTypeMap[
                  editData.appointmentBookingType?.toLowerCase() ?? 'normal'];

          final visitTypeId = editData.visitType?.toString();
          final typeSpecialist = editData.typeSpecialist?.toString();

          if (visitTypeId != null) {
            if (widget.isFromEditAppointmentNurse == true) {
              // Nurse dropdown preselect
              final nurseMatch = searchDoctorNotifier
                  .dropdownData?.nurseMasterServices
                  ?.firstWhere((item) => item.id.toString() == visitTypeId);

              if (nurseMatch != null) {
                form.control('visitType').value = nurseMatch.id.toString();
              }
            } else {
              // Doctor dropdown preselect
              final doctorMatch = searchDoctorNotifier
                  .dropdownData?.masterServices
                  ?.firstWhere((item) => item.id.toString() == visitTypeId);

              if (doctorMatch != null) {
                form.control('visitType').value = doctorMatch.id.toString();
              }
            }
            if (typeSpecialist != null) {
              if (widget.isFromEditAppointmentNurse == true) {
                // Nurse dropdown preselect
                final specialityMatch = searchDoctorNotifier
                    .dropdownData?.nurseMasterType
                    ?.firstWhere(
                        (item) => item.id.toString() == typeSpecialist);

                if (specialityMatch != null) {
                  form.control('specialty').value =
                      specialityMatch.id.toString();
                }
              } else {
                // Doctor dropdown preselect
                final specialityMatchdoctorMatch =
                    searchDoctorNotifier.dropdownData?.masterType?.firstWhere(
                        (item) => item.id.toString() == typeSpecialist);

                if (specialityMatchdoctorMatch != null) {
                  form.control('visitType').value =
                      specialityMatchdoctorMatch.id.toString();
                }
              }
            }
          }
        }
      }

      if (widget.fromDashboard && widget.FavoriteDoctorData != null) {
        FavoriteData? preFillData = widget.FavoriteDoctorData;
        if (preFillData != null) {
          selectedPatientId = int.parse(
              preFillData.patientArr?[0].patientId.toString() ?? 0.toString());
          if (selectedPatientId != 0) {
            form.control('patient').value = selectedPatientId.toString();
            form.control('patient').markAsTouched();
          }
          form.control('specialty').value = preFillData.type?.toString();
          final bookingKey = preFillData.bookingType?.toLowerCase();
          form.control('bookingType').value =
              bookAppointmentNotifier.bookingTypeMap[bookingKey] ?? '11';
          setState(() {});
        }
      }
      searchDoctorNotifier.isLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        searchDoctorNotifier.setFullScreenLoader(false);
      });
    });
  }

  void _initializeForm() {
    form = appointmentHelper.buildDoctorAppointmentForm();
  }

  static Future<void> scrollToFirstError(FormGroup form,
      Map<String, GlobalKey> fieldKeys,) async {
    for (String key in form.controls.keys) {
      if (form.control(key).invalid && fieldKeys[key] != null) {
        final context = fieldKeys[key]!.currentContext;
        if (context != null) {
          await Scrollable.ensureVisible(
            context,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
          );
          break;
        }
      }
    }
  }

  void _initializeAnimation() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: 1,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  Future<void> _initializePatientListDropdown(
      SearchDoctorNotifier searchDoctorNotifier) async {
    await searchDoctorNotifier.fetchPatientListDropdownData();
  }

  Future<void> _initializeEmergencyPolicy() async {
    await bookAppointmentNotifier.fetchAndShowEmergencyPolicy(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.removeListener(_updateAppBarTitle);
    _scrollController.dispose();
    log('dispose Method Called.......');

    super.dispose();
  }

  void _updateAppBarTitle() {
    var medicalHistoryOffset = MediaQuery.of(context).size.height * 0.8;
    final newTitle = _scrollController.offset >= medicalHistoryOffset
        ? S.of(context).medical_history_lbl
        : S.of(context).booking_request;

    if (_appBarTitle.value != newTitle) {
      _appBarTitle.value = newTitle;
      if (!newTitle.contains(S.of(context).medical_history_lbl)) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          toolbarHeight: 0,
          backgroundColor: AppColors.primaryLightColor,
        ),
        body: Consumer<SearchDoctorNotifier>(
          builder: (context, searchDoctorConsNotifier, _) {
            return Stack(
              children: [
                /// Main Form UI
                if (!searchDoctorConsNotifier.fullScreenLoader)
                  ReactiveForm(
                    formGroup: form,
                    child: CustomScrollView(
                      controller: _scrollController,
                      slivers: [
                        SliverAppBar(
                          automaticallyImplyLeading: false,
                          leading: IconButton(
                              onPressed: () {
                                searchDoctorConsNotifier.isLoading = false;
                                bookAppointmentNotifier
                                    .updatePolicyAcceptedStatus(false);
                                context.router.replaceAll([DashboardRoute()]);
                              },
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: AppColors.white,
                              )),
                          title: ValueListenableBuilder<String>(
                            valueListenable: _appBarTitle,
                            builder: (context, value, child) {
                              return TextView(
                                text: value,
                                color: AppColors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              );
                            },
                          ),
                          titleSpacing: 0,
                          floating: true,
                          pinned: true,
                        ),

                        /// Booking Request Section
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                10.toVSB,

                                /// Patient Dropdown
                                CustomDropdownWidget<String>(
                                  key: bookAppointmentNotifier
                                      .fieldKeys['patient'],
                                  formControlName: 'patient',
                                  labelText: S.of(context).patient,
                                  items: searchDoctorConsNotifier
                                          .dropdownData?.patient
                                          ?.where(
                                              (item) => item.patientId != null)
                                          .map((item) =>
                                              DropdownMenuItem<String>(
                                                value:
                                                    item.patientId.toString(),
                                                child: Text(
                                                    '${item.firstName ?? ''} ${item.lastName ?? ''}'
                                                        .trim()),
                                              ))
                                          .toList() ??
                                      [],
                                  validationMessages: {
                                    ValidationMessage.required: (_) =>
                                        AppValidations.selectPatient,
                                  },
                                  hintValue: S.of(context).patient,
                                  onChanged: (value) {
                                    final patient = searchDoctorConsNotifier
                                        .dropdownData!.patient!
                                        .firstWhere(
                                      (p) => p.patientId.toString() == value,
                                      orElse: () => Patient(),
                                    );
                                    selectedPatientId = patient.patientId ?? 0;
                                    debugPrint(
                                        "Selected PatientId: $selectedPatientId");
                                  },
                                ),

                                /// Specialty
                                CustomDropdownWidget<String>(
                                  key: bookAppointmentNotifier
                                      .fieldKeys['specialty'],
                                  formControlName: 'specialty',
                                  labelText: S.of(context).speciality,
                                  items: [
                                    const DropdownMenuItem<String>(
                                      value: '0',
                                      child: Text(
                                        'All',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    ...(widget.isFromNurse ||
                                            widget.isFromEditAppointmentNurse
                                        ? searchDoctorConsNotifier
                                                .dropdownData?.nurseMasterType
                                                ?.where((item) =>
                                                    item.id != null &&
                                                    item.typeName != null)
                                                .map((item) =>
                                                    DropdownMenuItem<String>(
                                                      value: item.id.toString(),
                                                      child: Text(
                                                        item.typeName ?? "",
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ))
                                                .toList() ??
                                            []
                                        : searchDoctorConsNotifier
                                                .dropdownData?.masterType
                                                ?.where((item) =>
                                                    item.id != null &&
                                                    item.typeName != null)
                                                .map((item) =>
                                                    DropdownMenuItem<String>(
                                                      value: item.id.toString(),
                                                      child: Text(
                                                        item.typeName ?? "",
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ))
                                                .toList() ??
                                            []),
                                  ],
                                  validationMessages: {
                                    ValidationMessage.required: (_) =>
                                        AppValidations.selectSpecialist,
                                  },
                                  hintValue: "Specialist",
                                ),

                                /// Booking Type
                                CustomDropdownWidget<String>(
                                  key: bookAppointmentNotifier
                                      .fieldKeys['bookingType'],
                                  formControlName: 'bookingType',
                                  labelText: S.of(context).booking_type,
                                  items: searchDoctorConsNotifier
                                      .getBookingTypeItems(),
                                  validationMessages: {
                                    ValidationMessage.required: (_) =>
                                        AppValidations.selectBookingType,
                                  },
                                  onChanged: (v) {
                                    bookAppointmentNotifier
                                        .updateBookingType(v ?? "11");
                                  },
                                  hintValue: S.of(context).booking_type,
                                ),

                                CustomDropdownWidget<String>(
                                  key: bookAppointmentNotifier
                                      .fieldKeys['visitType'],
                                  formControlName: 'visitType',
                                  labelText: S.of(context).visit_type,
                                  items: widget.isFromNurse ||
                                          widget.isFromEditAppointmentNurse
                                      ? searchDoctorConsNotifier
                                              .dropdownData?.nurseMasterServices
                                              ?.where((item) =>
                                                  item.id != null &&
                                                  item.serviceName != null)
                                              .map((item) =>
                                                  DropdownMenuItem<String>(
                                                    value: item.id.toString(),
                                                    child: Text(
                                                        item.serviceName ?? ""),
                                                  ))
                                              .toList() ??
                                          []
                                      : searchDoctorConsNotifier
                                              .dropdownData?.masterServices
                                              ?.where((item) =>
                                                  item.id != null &&
                                                  item.serviceName != null)
                                              .map((item) =>
                                                  DropdownMenuItem<String>(
                                                    value: item.id.toString(),
                                                    child: Text(
                                                        item.serviceName ?? ""),
                                                  ))
                                              .toList() ??
                                          [],
                                  validationMessages: {
                                    ValidationMessage.required: (_) =>
                                        AppValidations.selectVisitType
                                  },
                                  hintValue: S.of(context).visit_type,
                                  onChanged: (v) {
                                    print("Selected visit ID: $v");
                                  },
                                ),

                                /// Medical Recommendation
                                CustomReactiveRadioGroup(
                                  key: bookAppointmentNotifier
                                      .fieldKeys['medicalRecommendation'],
                                  formControlName: 'medicalRecommendation',
                                  labelText:
                                      S.of(context).medical_recommendation,
                                  validationMessages: {
                                    ValidationMessage.required: (_) =>
                                        AppValidations
                                            .selectMedicalRecommendation
                                  },
                                  options: appointmentHelper
                                      .getMedicalRecommendationOptions(),
                                ),

                                10.toVSB,

                                /// File Upload Section
                                ReactiveValueListenableBuilder<String>(
                                  formControlName: 'medicalRecommendation',
                                  builder: (context, control, child) {
                                    if (control.value == 'Yes') {
                                      return Column(
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  "Upload med report with recommen\ndation if available",
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                        color: AppColors
                                                            .primaryTextColour,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          10.toVSB,
                                          Row(
                                            children: [
                                              ElevatedButton(
                                                onPressed:
                                                    searchDoctorConsNotifier
                                                        .pickFile,
                                                style: ElevatedButton.styleFrom(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                                  minimumSize:
                                                      const Size(0, 40),
                                                  tapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                ),
                                                child: Text(
                                                  "Choose File",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          color:
                                                              AppColors.white),
                                                ),
                                              ),
                                              20.toHSB,
                                              Expanded(
                                                child: Text(
                                                  searchDoctorConsNotifier
                                                      .fileName,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          10.toVSB,
                                        ],
                                      );
                                    } else {
                                      return const SizedBox.shrink();
                                    }
                                  },
                                ),

                                /// Other Reason
                                CustomReactiveTextField(
                                  key: bookAppointmentNotifier
                                      .fieldKeys['otherReason'],
                                  formControlName: 'otherReason',
                                  labelText: S
                                      .of(context)
                                      .reason_medical_recommendation,
                                  isLable: true,
                                  isRequired: true,
                                  maxLines: 4,
                                  textInputAction: TextInputAction.next,
                                  validationMessages: {
                                    ValidationMessage.required: (_) =>
                                        AppValidations
                                            .selectMedicalRecommendation,
                                  },
                                  hintText:
                                      'Enter details for other reason here',
                                ),
                              ],
                            ),
                          ),
                        ),

                        /// Medical History Section
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                FadeTransition(
                                  opacity: _fadeAnimation,
                                  child: ValueListenableBuilder<String>(
                                    valueListenable: _appBarTitle,
                                    builder: (context, title, child) {
                                      return CustomDivider(
                                        text: 'Medical History',
                                        isVisible: true,
                                      );
                                    },
                                  ),
                                ),
                                10.toVSB,
                                ReactiveValueListenableBuilder(
                                  formControlName: 'medicalHistoryNone',
                                  builder: (context, control, child) {
                                    // This value determines if the "None" checkbox is checked.
                                    final bool isNoneChecked =
                                        control.value as bool;

                                    return AbsorbPointer(
                                      // This still prevents any taps from getting through when disabled.
                                      absorbing: isNoneChecked,
                                      child: Stack(
                                        children: [
                                          CustomReactiveCheckboxGroup(
                                            key: bookAppointmentNotifier
                                                .fieldKeys['medicalHistory'],
                                            formControlName: 'medicalHistory',
                                            labelText:
                                                S.of(context).patient_condition,
                                            conditions: appointmentHelper
                                                .getMedicalConditions(),
                                            validationMessages: {
                                              ValidationMessage.required: (_) =>
                                                  AppValidations
                                                      .selectMedicalHistoryCondition,
                                            },
                                            onChanged: (value) {
                                              form
                                                  .control('medicalHistory')
                                                  .markAsDirty();
                                              form
                                                  .control('medicalHistory')
                                                  .markAsTouched();
                                              form
                                                  .control('medicalHistoryNone')
                                                  .value = false;
                                              form
                                                  .control('medicalHistoryNone')
                                                  .markAsUntouched();
                                            },
                                          ),
                                          if (isNoneChecked)
                                            Positioned.fill(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withOpacity(0.6),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                20.toVSB,

                                /// Reactive Checkbox for "None"
                                Row(
                                  children: [
                                    ReactiveCheckbox(
                                      key: bookAppointmentNotifier
                                          .fieldKeys['medicalHistoryNone'],
                                      formControlName: 'medicalHistoryNone',
                                      onChanged: (control) {
                                        final isChecked =
                                            control.value ?? false;
                                        final medicalHistoryControl =
                                        form.control('medicalHistory');
                                        final otherDetailsControl =
                                        form.control('otherDetails');
                                        medicalHistoryControl.setValidators([]);
                                        if (isChecked) {
                                          medicalHistoryControl.value = [
                                            'none'
                                          ];
                                          otherDetailsControl.value = '';
                                          otherDetailsControl.setValidators([]);
                                          otherDetailsControl.markAsUntouched();
                                        } else {
                                          medicalHistoryControl.value = [];
                                          medicalHistoryControl.setValidators(
                                              [Validators.required]);
                                        }
                                        otherDetailsControl
                                            .updateValueAndValidity();
                                      },
                                    ),
                                    Text(
                                      'None (No known medical history)',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    )
                                  ],
                                ),
                                20.toVSB,
                                ReactiveValueListenableBuilder<bool>(
                                  formControlName: 'medicalHistoryNone',
                                  // Listen to the checkbox
                                  builder: (context, control, child) {
                                    final bool isNoneChecked =
                                        control.value ?? false;
                                    return AbsorbPointer(
                                      absorbing: isNoneChecked,
                                      // Disable taps if 'None' is checked
                                      child: Stack(
                                        // Use a Stack to layer the widgets
                                        children: [
                                          // LAYER 1: The TextField is always at the bottom
                                          CustomReactiveTextField(
                                            key: bookAppointmentNotifier
                                                .fieldKeys['otherDetails'],
                                            formControlName: 'otherDetails',
                                            labelText:
                                                S.of(context).tick_any_above,
                                            isLable: true,
                                            isRequired: !isNoneChecked,
                                            // The validation logic handles this
                                            maxLines: 4,
                                            textInputAction:
                                                TextInputAction.done,
                                            validationMessages: isNoneChecked
                                                ? {}
                                                : {
                                                    ValidationMessage.required:
                                                        (_) => AppValidations
                                                            .enterMedicalReason
                                                  },
                                            hintText:
                                                S.of(context).tick_any_above,
                                          ),

                                          // LAYER 2: The overlay is added on top only if 'None' is checked
                                          if (isNoneChecked)
                                            Positioned.fill(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withOpacity(0.6),
                                                  // It's good practice to match the border radius of your text field
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                10.toVSB,
                                ReactiveValueListenableBuilder<String>(
                                  formControlName: 'bookingType',
                                  builder: (context, control, child) {
                                    final bool isEmergencyType = control.value
                                            ?.toLowerCase()
                                            .contains('12') ??
                                        false;
                                    final emergencyBookingControl =
                                        form.control('isEmergencyBooking');
                                    if (isEmergencyType) {
                                      emergencyBookingControl.setValidators(
                                          [Validators.requiredTrue]);
                                      emergencyBookingControl
                                          .updateValueAndValidity();
                                      return Consumer<BookAppointmentNotifier>(
                                        builder: (context, value, child) {
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              TextButton(
                                                  onPressed: () async {
                                                    FocusScope.of(context)
                                                        .unfocus();
                                                    final bool? result =
                                                        await showEmergencyPolicyDialog(
                                                            context,
                                                            value
                                                                .emergencyPolicyResponse!);

                                                    value
                                                        .updatePolicyAcceptedStatus(
                                                            result ?? false);
                                                  },
                                                  child: Text(
                                                      'View Emergency Policy'),
                                                  style: ButtonStyle(
                                                      textStyle:
                                                          WidgetStatePropertyAll(
                                                    Theme.of(context)
                                                        .textTheme
                                                        .labelMedium!
                                                        .copyWith(
                                                          color: AppColors
                                                              .primaryLightColor,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                  ))),
                                              10.toVSB,
                                              Stack(
                                                children: [
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      ReactiveCheckbox(
                                                        key: value.fieldKeys[
                                                            'isEmergencyBooking'],
                                                        formControlName:
                                                            'isEmergencyBooking',
                                                        onChanged: (control) {},
                                                      ),
                                                      10.toHSB,
                                                      Flexible(
                                                        child: Text(
                                                          'I acknowledge that if an emergency doctor is unavailable, my request for an emergency appointment may be cancelled. I consent to continue with this booking under these conditions.',
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .labelMedium!
                                                                  .copyWith(
                                                                    color: value.isPolicyAccepted
                                                                        ? AppColors
                                                                            .red
                                                                        : Colors
                                                                            .grey
                                                                            .shade700,
                                                                    // Slightly less prominent when "disabled"
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  if (!value.isPolicyAccepted)
                                                    Positioned.fill(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Theme.of(
                                                                  context)
                                                              .canvasColor
                                                              .withOpacity(0.4),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    } else {
                                      emergencyBookingControl.setValidators([]);
                                      emergencyBookingControl
                                          .updateValueAndValidity();
                                      return const SizedBox
                                          .shrink(); // Or Container()
                                    }
                                  },
                                ),
                                10.toVSB,
                                Consumer<BookAppointmentNotifier>(
                                  builder: (BuildContext context, value,
                                      Widget? child) {
                                    final bool isEmergencyBookingType = form
                                            .control('bookingType')
                                            .value
                                            ?.toLowerCase()
                                            .contains('12') ??
                                        false;

                                    final bool isEmergencyCheckboxChecked = form
                                            .control('isEmergencyBooking')
                                            .value ==
                                        true; // Explicitly check for true
                                    bool shouldShowMessage = false;
                                    if (isEmergencyBookingType) {
                                      if (!value.isPolicyAccepted) {
                                        shouldShowMessage = true;
                                      } else if (value.isPolicyAccepted &&
                                          !isEmergencyCheckboxChecked) {
                                        shouldShowMessage = true;
                                      }
                                    }

                                    return Visibility(
                                        visible: shouldShowMessage,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          child: Text(
                                            "Please check the emergency booking agreement checkbox.",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                                  fontSize: 14,
                                                  color: AppColors.red,
                                                ),
                                          ),
                                        ));
                                  },
                                ),
                                20.toVSB,

                                SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: ElevatedButton(
                                    onPressed: context
                                            .read<SearchDoctorNotifier>()
                                            .isLoading
                                        ? null // 🔒 Disable button when loading
                                        : () async {
                                            final notifier = context
                                                .read<SearchDoctorNotifier>();

                                            // ✅ Validate form first
                                      if (!form.valid) {
                                        form.markAllAsTouched();
                                        await Future.delayed(
                                            const Duration(milliseconds: 100));
                                        scrollToFirstError(form,
                                            bookAppointmentNotifier.fieldKeys);
                                        setState(() {});
                                        return;
                                      }

                                      final emergencyBookingControlValue =
                                      form.control('isEmergencyBooking');
                                      if (!(bookAppointmentNotifier
                                          .isPolicyAccepted &&
                                          emergencyBookingControlValue
                                              .value as bool) &&
                                          (form
                                              .control('bookingType')
                                              .value
                                              ?.toLowerCase()
                                              .contains('12') ??
                                              false)) {
                                        ScaffoldMessenger
                                            .of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                "Please check the emergency booking agreement checkbox."),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return;
                                      }

                                            final medicalHistoryValue = form
                                                .control('medicalHistory')
                                                .value as List<dynamic>?;
                                            if (medicalHistoryValue == null ||
                                                medicalHistoryValue.isEmpty) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                      "Please select at least one medical history item"),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            notifier.isLoading =
                                      true; // 🔥 Start loading

                                            try {
                                              final latestAppointmentType =
                                                  bookAppointmentNotifier
                                                      .bookingTypeMap.entries
                                                      .firstWhere(
                                                        (entry) => entry.value
                                                            .contains(
                                                          bookAppointmentNotifier
                                                              .selectedBookingTypeId
                                                              .toString(),
                                                        ),
                                                        orElse: () =>
                                                            const MapEntry<
                                                                    String,
                                                                    String>(
                                                                'normal', '11'),
                                                      )
                                                      .key;

                                              final request = CreateAppointmentRequestModel(
                                          typeSpecialist:
                                          int.tryParse(form
                                              .control('specialty')
                                              .value ?? '0') ?? 0,
                                          dateOfSuggest: null,
                                          fromTime: "00:00:00",
                                          toTime: "00:00:00",
                                          healthSpecialist: "test",
                                          visitType: int.tryParse(
                                              form
                                                  .control('visitType')
                                                  .value
                                                  ?.toString() ?? '0') ??
                                              0,
                                          reason: form
                                              .control('otherReason')
                                              .value ?? 'Test',
                                          medicalHistory:
                                          medicalHistoryValue.map((e) =>
                                              e.toString()).toList(),
                                          description: form
                                              .control('otherDetails')
                                              .value ?? 'Test',
                                          medicalRecommendation:
                                          form
                                              .control('medicalRecommendation')
                                              .value == 'Yes' ? 1 : 0,
                                          patientId: selectedPatientId ?? 0,
                                          bookingFor:
                                          widget.isFromNurse ||
                                              widget.isFromEditAppointmentNurse
                                              ? "nurse"
                                              : "doctor",
                                          bookingType: "FindMySelf",
                                          serveAsEmergencyDoctor:
                                          form
                                              .control('isEmergencyBooking')
                                              .value ?? false,
                                          appointmentBookingType: latestAppointmentType,
                                        );

                                              // Await booking
                                              await notifier.bookAppointment(
                                                  request, context);

                                              // Navigate after booking
                                        final specialty = form
                                            .control('specialty')
                                            .value;

                                              if (widget
                                                  .isFromEditAppointment) {
                                                context.router.push(
                                                  SearchDoctorRoute(
                                                    selectedSpecialty:
                                                        specialty,
                                                    patientId:
                                                        selectedPatientId ?? 0,
                                                    isFromNurse: widget
                                                        .isFromEditAppointmentNurse,
                                                    isFromEditAppointment: widget
                                                        .isFromEditAppointment,
                                                    appointmentType:
                                                        latestAppointmentType,
                                                  ),
                                                );
                                              } else if (widget.fromDashboard &&
                                                  widget.isFromAppointment ==
                                                      false &&
                                                  widget.FavoriteDoctorData !=
                                                      null) {
                                                context.router.push(
                                                  FavoriteDoctorDetailRoute(
                                                    favoriteDoctorIndex: widget
                                                        .favoriteDoctorIndex!,
                                                    FavoriteDoctorData: widget
                                                        .FavoriteDoctorData!,
                                                    charge: widget.charge
                                                        .toString(),
                                                    appointmentType:
                                                        latestAppointmentType,
                                                  ),
                                                );
                                              } else {
                                                context.router.push(
                                                  SearchDoctorRoute(
                                                    selectedSpecialty:
                                                        specialty,
                                                    patientId:
                                                        selectedPatientId ?? 0,
                                                    isFromNurse:
                                                        widget.isFromNurse,
                                                    isFromEditAppointment: widget
                                                        .isFromEditAppointment,
                                                    appointmentType:
                                                        latestAppointmentType,
                                                  ),
                                                );
                                              }
                                            } finally {
                                              notifier.isLoading =
                                                  false; // ✅ Always reset
                                            }
                                          },
                                    style: ButtonStyle(
                                      backgroundColor: WidgetStatePropertyAll(
                                          AppColors.primaryLightColor),
                                      textStyle: WidgetStatePropertyAll(
                                        const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    child: context
                                            .watch<SearchDoctorNotifier>()
                                            .isLoading
                                        ? const SizedBox(
                                            height: 16,
                                            width: 16,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text(
                                            'Submit',
                                            style: TextStyle(
                                                color: AppColors.white),
                                          ),
                                  ),
                                ),
                                60.toVSB,
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                /// Loading overlay on top
                if (searchDoctorConsNotifier.fullScreenLoader)
                  Container(
                    color: Colors.white,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
