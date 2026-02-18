import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/add_patient/presentation/notifier/add_patient_notifier.dart';
import 'package:uyr_doctor/src/features/add_patient/presentation/widgets/add_patient_helper.dart';
@RoutePage()
class AddPatientScreen extends StatefulWidget {
  final bool isEdit;
  final int? patientId;

  const AddPatientScreen({
    super.key,
    this.isEdit = false,
    this.patientId,
  });

  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  final AddPatientHelper addPatientHelper = AddPatientHelper();

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.patientId != null) {
      // ✅ Editing → Fetch details and populate form
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context
            .read<AddPatientNotifier>()
            .fetchPatientDetailForEdit(context, widget.patientId!);
        context.read<AddPatientNotifier>().nearbyPlaces.clear();
      });
    } else {
      // ✅ Adding new → Clear all form fields
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<AddPatientNotifier>().clearFormFields();
        context.read<AddPatientNotifier>().nearbyPlaces.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<AddPatientNotifier>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? S.of(context).edit_patient : S.of(context).add_patient,
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  addPatientHelper.buildPersonalInfoForm(context,widget.isEdit,widget.patientId),
                  20.toVSB,
                ],
              ),
            ),
          ),
          if (notifier.isSubmitting)
            Container(
              color: Colors.white.withOpacity(0.8),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}

