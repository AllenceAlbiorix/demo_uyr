import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_list_items.dart';

class PatientListViewHelper {
  final text = LocalizationExtension.getLocalizedText();
   CommonListView<Map<String, String>> buildPatientAppointmentList(
    BuildContext context,
  ) {
    return CommonListView<Map<String, String>>(
      items: PatientViewAppointment,
      /* onTap: (patients,index){
        context.router.push(PatientListViewRoute());
      },*/
      contentBuilder: (context, patient, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      "#${index + 1}",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                Text(
                  "Status: ${patient['Status']}",
                  style: TextStyle(
                    color: patient['status'] == 'Active'
                        ? Colors.black
                        : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            5.toVSB,
            SizedBox(
              height: 0.2, // controls exact height space it takes
              child: Divider(
                thickness: 0.2, // removes default vertical spacing
              ),
            ),
            5.toVSB,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${patient['Doctor Name']}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
                Row(
                  children: [
                    Text(euro),
                    4.toHSB,
                    Text("${patient['Fees']}"),
                  ],
                ),
              ],
            ),
            5.toVSB,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${patient['Date']}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
                Text("${patient['Time']}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
              ],
            ),
          ],
        );
      },
    );
  }

/* CommonListView<Map<String, String>> buildPatientPrescriptionsList(
    BuildContext context,
    Map<String, String> patientData,
  ) {
    return CommonListView<Map<String, String>>(
      items: PatientViewPrescriptions,
      onTap: (doctor, index) {
        showPrescriptionDialog(context, patientData, doctor,tabletPrescriptions);
      },
      contentBuilder: (context, patient, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "#${index + 1}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            5.toVSB,
            SizedBox(
              height: 0.2, // controls exact height space it takes
              child: Divider(
                thickness: 0.2, // removes default vertical spacing
              ),
            ),
            5.toVSB,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${patient['Doctor Name']}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
                Row(
                  children: [
                    Text("${patient['Appointment Time']}"),
                  ],
                ),
              ],
            ),
            5.toVSB,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${patient['Date']}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
                Text("${patient['Appointment Date']}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
              ],
            ),
          ],
        );
      },
    );
  }

   CommonListView<Map<String, String>> buildPatientMedicalReportList(
    BuildContext context,
  ) {
    return CommonListView<Map<String, String>>(
      items: PatientViewPrescriptions,
      contentBuilder: (context, patient, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ID
            Text(
              "ID: ${patient['id'] ?? '--'}",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),

            // Date
            Text(
              patient['Date'] ?? '--',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),

            // Description
            Text(
              patient['Description'] ?? '--',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),

            // Attachments
            Text(
              "Attachments: ${patient['attachments'] ?? 'None'}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),

            // Created
            Text(
              "Created: ${patient['created'] ?? '--'}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Divider(height: 16),
          ],
        );
      },
    );
  }

   void showPrescriptionDialog(
      BuildContext context,
      Map<String, String> patients,
      Map<String, String> doctor,
      List<Map<String, dynamic>> tabletPrescriptions,
      ) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Container(
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue[900],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            text.patient_prescription,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        // Close Icon
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Doctor and Patient Info
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            Helper.getImagePath(logo), // Replace with your actual image path
                            height: 80,
                            width: 80,
                          ),
                          Text(
                            text.doctor_info,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.primaryTextColour,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            doctor['Doctor Name'] ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: AppColors.secondaryTextColour),
                          ),
                          Text(
                            'General Practitioner (GP)',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color:AppColors.secondaryTextColour),
                          ),
                          Text(
                            'Douala, Littoral',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: AppColors.secondaryTextColour),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '06 May, 2025',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color:AppColors.secondaryTextColour),
                          ),
                          Text(
                            '#INV001',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: Colors.grey),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            text.patient_info,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.primaryTextColour,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            patients['name'] ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: AppColors.secondaryTextColour),
                          ),
                          Text(
                            patients['address'] ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: AppColors.secondaryTextColour),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Table with both horizontal and vertical scrolling
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Container(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.3,
                        ),
                        child: Scrollbar(
                          thumbVisibility: false,
                          trackVisibility: false,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Scrollbar(
                              thumbVisibility: false,
                              trackVisibility: false,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Table(
                                  border: TableBorder.all(color: Colors.blue.shade900, width: 1),
                                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                                  columnWidths: const {
                                    0: FixedColumnWidth(100),
                                    1: FixedColumnWidth(75),
                                    2: FixedColumnWidth(75),
                                    3: FixedColumnWidth(75),
                                    4: FixedColumnWidth(75),
                                    5: FixedColumnWidth(75),
                                    6: FixedColumnWidth(75),
                                  },
                                  children: [
                                    TableRow(
                                      decoration: BoxDecoration(color: Colors.blue.shade900),
                                      children: [
                                        _buildTableHeader(text.name, context),
                                        _buildTableHeader(text.qty, context),
                                        _buildTableHeader(text.days, context),
                                        _buildTableHeader(text.morning, context),
                                        _buildTableHeader(text.afternoon, context),
                                        _buildTableHeader(text.evening, context),
                                        _buildTableHeader(text.night, context),
                                      ],
                                    ),
                                    ...tabletPrescriptions.map((prescription) => buildRow(prescription, context)).toList(),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                // Footer Signature
                Padding(
                  padding: const EdgeInsets.only(right: 16.0, bottom: 16.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          doctor['Doctor Name'] ?? '',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text('General Practitioner (GP)'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _buildTableHeader(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.white),
        ),
      ),
    );
  }

  static TableRow buildRow(Map<String, dynamic> prescription, BuildContext context) {
    Widget check(bool? value) => Icon(
      value == true ? Icons.check : Icons.close,
      color: value == true ? Colors.green : Colors.red,
      size: 16,
    );
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(prescription['name']?.toString() ?? '',style:Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(color: AppColors.secondaryTextColour)),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Text(prescription['quantity']?.toString() ?? '',style:Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(color: AppColors.secondaryTextColour)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Text(prescription['days']?.toString() ?? '',style:Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(color: AppColors.secondaryTextColour)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: check(prescription['morning']),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: check(prescription['afternoon']),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: check(prescription['evening']),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: check(prescription['night']),
        ),
      ],
    );
  }*/
}
