import 'dart:io';
import 'package:change_request_management/core/theme/colors.dart';
import 'package:change_request_management/modules/initiator-1/initiator_1_controller.dart';
import 'package:change_request_management/modules/initiator-1/initiator_1_view.dart';
import 'package:change_request_management/routes/routes.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:universal_html/html.dart' as html;
import '../../core/services/pdf_service.dart';
import '../../core/services/snackbar_service.dart';

class FormRootController extends GetxController {
  final activityController = Get.find<Initiator1Controller>();
  final formkey = GlobalKey<FormState>();

  final horizontalController = ScrollController();
  final verticalController = ScrollController();

  final crScopeOfChange = TextEditingController();
  final crDescriptionController = TextEditingController();

  final RxList<String> applicableSiteOptions = <String>[].obs;
  final applicableSiteController = TextEditingController();
  final RxList<String> priorityOptions = <String>[].obs;
  final priorityController = TextEditingController();
  final RxList<String> changeWillImpactOptions = <String>[].obs;
  final changeWillImpactController = TextEditingController();
  final supportingDocumentsController = TextEditingController();
  final RxList<String> overallChangeImpactOptions = <String>[].obs;
  final overallChangeImpactController = TextEditingController();

  final crNumberController = 0.obs;
  final crId = 0.obs;
  final crDateofRequestController = DateTime.now().obs;

  List<Map<String, dynamic>> values = <Map<String, dynamic>>[].obs;

  RxList<String> changeInitiatorOptions = <String>[].obs;
  final changeInitiatorController = TextEditingController();
  RxList<String> downtimeRequiredOptions = <String>[].obs;
  final downtimeRequiredController = TextEditingController();

  Rx<TimeOfDay?> startDowntimeTime = Rx<TimeOfDay?>(null);
  Rx<TimeOfDay?> endDowntimeTime = Rx<TimeOfDay?>(null);
  Rx<TimeOfDay?> downTime = Rx<TimeOfDay?>(null);

  final activityDurationController = TextEditingController();
  final activityStartDateController = TextEditingController();
  final activityEndDateController = TextEditingController();
  final activityStartDate = Rx<DateTime?>(null);
  final activityEndDate = Rx<DateTime?>(null);

  final isEnabled = false.obs;
  final isTimeEnabled = false.obs;
  final isSubmitted = false.obs;

  final supabase = Supabase.instance.client;

  @override
  void onClose() {
    crScopeOfChange.dispose();
    crDescriptionController.dispose();
    changeInitiatorController.dispose();
    activityDurationController.dispose();
    activityStartDateController.dispose();
    activityEndDateController.dispose();
    downtimeRequiredController.dispose();
    horizontalController.dispose();
    verticalController.dispose();
    overallChangeImpactController.dispose();
    changeWillImpactController.dispose();
    applicableSiteController.dispose();
    priorityController.dispose();
    supportingDocumentsController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    fetchData();
    crScopeOfChange.addListener(updateButtonState);
    crDescriptionController.addListener(updateButtonState);
    changeInitiatorController.addListener(updateButtonState);
    downtimeRequiredController.addListener(updateButtonState);
    activityDurationController.addListener(updateButtonState);
    activityStartDateController.addListener(updateButtonState);
    activityEndDateController.addListener(updateButtonState);
    applicableSiteController.addListener(updateButtonState);
    priorityController.addListener(updateButtonState);
    changeWillImpactController.addListener(updateButtonState);
    downtimeRequiredController.addListener(updateTimeButtonState);
    overallChangeImpactController.addListener(updateButtonState);
    supportingDocumentsController.addListener(updateButtonState);
  }

  void clearform() {
    crScopeOfChange.clear();
    crDescriptionController.clear();
    changeInitiatorController.clear();
    downtimeRequiredController.clear();
    activityDurationController.clear();
    startDowntimeTime.value = null;
    endDowntimeTime.value = null;
    downTime.value = null;
    activityStartDate.value = null;
    activityEndDate.value = null;
    activityStartDateController.clear();
    activityEndDateController.clear();
    applicableSiteController.clear();
    priorityController.clear();
    changeWillImpactController.clear();
    supportingDocumentsController.clear();
    overallChangeImpactController.clear();
    activities.clear();
  }

  void updateButtonState() {
    isEnabled.value =
        crScopeOfChange.text.isNotEmpty &&
        crDescriptionController.text.isNotEmpty &&
        changeInitiatorController.text.isNotEmpty &&
        downtimeRequiredController.text.isNotEmpty &&
        activityStartDateController.text.isNotEmpty &&
        activityEndDateController.text.isNotEmpty &&
        applicableSiteController.text.isNotEmpty &&
        priorityController.text.isNotEmpty &&
        changeWillImpactController.text.isNotEmpty &&
        overallChangeImpactController.text.isNotEmpty &&
        // supportingDocumentsController.text.isNotEmpty &&
        activityDurationController.text.isNotEmpty;
  }

  void updateTimeButtonState() {
    isTimeEnabled.value = downtimeRequiredController.text == 'Yes';
  }

  void calculateActivityDuration() {
    if (activityStartDate.value != null && activityEndDate.value != null) {
      final start = activityStartDate.value!;
      final end = activityEndDate.value!;

      final difference = end.difference(start);

      if (difference.isNegative) {
        activityDurationController.text = 'Invalid: End before Start';
        return;
      }

      final hours = difference.inHours;
      final minutes = difference.inMinutes % 60;

      if (hours > 0 && minutes > 0) {
        activityDurationController.text = '$hours hrs $minutes mins';
      } else if (hours > 0) {
        activityDurationController.text = '$hours hrs';
      } else if (minutes > 0) {
        activityDurationController.text = '$minutes mins';
      } else {
        activityDurationController.text = '0 mins';
      }
    }
  }

  void fetchData() async {
    values = await supabase
        .from('list_items')
        .select('list_name, list_type, id');
    // debugPrint('Fetched list items: $values');

    final changeInitiator = values
        .where((item) => item['list_name'] == 'change_initiator')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    changeInitiatorOptions.addAll(changeInitiator);

    final downtimeRequired = values
        .where((item) => item['list_name'] == 'downtime_required')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    downtimeRequiredOptions.addAll(downtimeRequired);

    final applicableSite = values
        .where((item) => item['list_name'] == 'applicable_site')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    applicableSiteOptions.addAll(applicableSite);

    final priority = values
        .where((item) => item['list_name'] == 'priority')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    priorityOptions.addAll(priority);

    final changeWillImpact = values
        .where((item) => item['list_name'] == 'priority_impact')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    changeWillImpactOptions.addAll(changeWillImpact);

    final overallChangeImpact = values
        .where((item) => item['list_name'] == 'change_impact')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    overallChangeImpactOptions.addAll(overallChangeImpact);
  }

  List<DataColumn> columns = [
    const DataColumn(label: Text('No')),
    const DataColumn(label: Text('Associated Resource')),
    const DataColumn(label: Text('Change Type')),
    const DataColumn(label: Text('Change Outcome')),
    const DataColumn(label: Text('UAT Date')),
    const DataColumn(label: Text('Action')),
  ];

  final activities = <Map<String, String>>[].obs;

  List<DataRow> get rows => activities
      .asMap()
      .entries
      .map(
        (entry) => DataRow(
          cells: [
            DataCell(Text((entry.key + 1).toString())),
            DataCell(Text(entry.value['associatedResources'] ?? '')),
            DataCell(Text(entry.value['changeType'] ?? '')),
            DataCell(Text(entry.value['changeOutcome'] ?? '')),
            DataCell(Text(entry.value['uatDate'] ?? '')),
            DataCell(
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline_outlined,
                      color: AppColors.primary,
                    ),
                    onPressed: () {
                      activities.removeAt(entry.key);
                    },
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: Icon(Icons.edit_outlined, color: AppColors.primary),
                    onPressed: () {
                      editActivity(entry.key);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      )
      .toList();

  void addActivity() async {
    if (!isEnabled.value) return;

    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        title: Center(child: Text('Activity Details')),
        constraints: BoxConstraints(
          minWidth: MediaQuery.of(Get.context!).size.width * 0.8,
        ),
        backgroundColor: AppColors.white,
        shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(2)),
        content: Initiator1View(
          onSave: (activity) {
            activities.add(activity);
            Get.back();
          },
        ),
      ),
    );
  }

  void editActivity(int index) {
    final activity = activities[index];

    activityController.actionImpactController.text =
        activity['actionImpact'] ?? '';
    activityController.actionRequiredController.text =
        activity['actionRequired'] ?? '';
    activityController.associatedResourcesController.text =
        activity['associatedResources'] ?? '';
    activityController.changeJustificationController.text =
        activity['changeJustification'] ?? '';
    activityController.changeOutcomeController.text =
        activity['changeOutcome'] ?? '';
    activity['changeWillImpact'] ?? '';
    activityController.otherDetailsController.text =
        activity['otherDetails'] ?? '';
    activityController.productionCriticalImpact1Controller.text =
        activity['productionCriticalImpact1'] ?? '';
    activityController.productionCriticalImpact2Controller.text =
        activity['productionCriticalImpact2'] ?? '';
    activityController.uatDateController.text = activity['uatDate'] ?? '';
    activityController.uatSignedOffController.text =
        activity['uatSignedOff'] ?? '';
    activityController.changeTypeController.text = activity['changeType'] ?? '';

    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        title: Center(child: Text('Edit Activity Details')),
        constraints: BoxConstraints(
          minWidth: MediaQuery.of(Get.context!).size.width * 0.8,
        ),
        backgroundColor: AppColors.white,
        shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(2)),
        content: Initiator1View(
          onSave: (updatedActivity) {
            activities[index] = updatedActivity;
            Get.back();
          },
        ),
      ),
    );
  }

  Future<void> pickFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['tar', 'rar', 'zip'],
      );
      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        final allowedExtensions = ['tar', 'rar', 'zip'];
        final fileExtension = file.extension?.toLowerCase();

        if (fileExtension == null ||
            !allowedExtensions.contains(fileExtension)) {
          debugPrint('Selected file extension not allowed: $fileExtension');
          SnackbarService.showError(
            "Please select a .tar, .rar, or .zip file.",
          );
          return;
        }

        final Uint8List? document = file.bytes;
        if (document != null) {
          final String fullPath = await supabase.storage
              .from('supporting.document')
              .uploadBinary(file.name, document);
          supportingDocumentsController.text = fullPath;
          debugPrint('File uploaded to: $fullPath');
        } else if (file.path != null) {
          final bytes = await File(file.path!).readAsBytes();
          final String fullPath = await supabase.storage
              .from('supporting.document')
              .uploadBinary(file.name, bytes);
          supportingDocumentsController.text = fullPath;
          debugPrint('File uploaded to: $fullPath');
        }
      }
    } catch (e) {
      SnackbarService.showError(e.toString());
      debugPrint('File picking/upload error: ${e.toString()}');
    }
  }

  void sendForApproval() async {
    if (!formkey.currentState!.validate()) {
      return;
    }

    final formattedStart = DateFormat(
      'yyyy-MM-dd',
    ).format(activityStartDate.value ?? DateTime.now());
    final formattedEnd = DateFormat(
      'yyyy-MM-dd',
    ).format(activityEndDate.value ?? DateTime.now());
    final formattedRequestDate = DateFormat(
      'yyyy-MM-dd',
    ).format(crDateofRequestController.value);

    // debugPrint(downtimeRequiredController.text);
    // debugPrint(downTime.value!.format(Get.context!));

    try {
      final response = await supabase.from('master_crf').insert({
        'change_requested_date': formattedRequestDate,
        'scope_of_change': crScopeOfChange.text,
        'change_initiator': values
            .firstWhere(
              (value) => value['list_type'] == changeInitiatorController.text,
            )['id']
            .toString(),
        'downtime_required': downtimeRequiredController.text,
        'downtime': downtimeRequiredController.text == 'Yes'
            ? downTime.value!.format(Get.context!)
            : null,
        'activity_duration': activityDurationController.text,
        'activity_start_date': formattedStart,
        'activity_end_date': formattedEnd,
        'cr_description': crDescriptionController.text,
        'supporting_document': supportingDocumentsController.text,
        'applicable_site': values
            .firstWhere(
              (value) => value['list_type'] == applicableSiteController.text,
            )['id']
            .toString(),
        'priority': values
            .firstWhere(
              (value) => value['list_type'] == priorityController.text,
            )['id']
            .toString(),
        'priority_impact': values
            .firstWhere(
              (value) => value['list_type'] == changeWillImpactController.text,
            )['id']
            .toString(),
        'change_impact': values
            .firstWhere(
              (value) =>
                  value['list_type'] == overallChangeImpactController.text,
            )['id']
            .toString(),
      }).select();

      debugPrint('CRF inserted successfully: $response');
      crNumberController.value = response[0]['cr_number'];
      crId.value = response[0]['id'];
      debugPrint('Generated CR Number: ${crNumberController.value}');

      for (var activity in activities) {
        debugPrint('Processing activity: $activity');

        String? formattedUATDate;
        if (activity['uatDate'] != null && activity['uatDate']!.isNotEmpty) {
          final parsedUATDate = DateFormat(
            'dd-MM-yyyy',
          ).parse(activity['uatDate']!);
          formattedUATDate = DateFormat('yyyy-MM-dd').format(parsedUATDate);
        }

        final query = {
          'cr_id': crId.value,
          'change_type': activityController.values
              .firstWhere(
                (value) =>
                    value['list_name'] == 'change_type' &&
                    value['list_type'] == activity['changeType'],
              )['id']
              .toString(),
          'change_outcome': activity['changeOutcome'],
          'action_required': activity['actionRequired'],
          'associated_resource': activityController.response
              .firstWhere(
                (value) => value['username'] == activity['associatedResources'],
              )['user_id']
              .toString(),
          'action_impact': activity['actionImpact'],
          'change_justification': activity['changeJustification'],
          'risk_assessment': activity['productionCriticalImpact1'],
          'risk_mitigation_strategy': activity['productionCriticalImpact2'],
          'uat_date': formattedUATDate,
          'uat_signoff_attached': activityController.values
              .firstWhere(
                (value) =>
                    value['list_name'] == 'uat_sign_off_attached' &&
                    value['list_type'] == activity['uatSignedOff'],
              )['id']
              .toString(),
        };

        debugPrint('Inserting activity with data: $query');
        await supabase.from('activity_details').insert(query).select();
      }

      // 3. Generate PDF (AFTER all activities are inserted)
      debugPrint('Generating PDF...');
      final pdfBytes = await PdfService.generateCrfPdf(
        crNumber: crNumberController.value,
        requestDate: crDateofRequestController.value,
        scopeOfChange: crScopeOfChange.text,
        description: crDescriptionController.text,
        changeInitiator: changeInitiatorController.text,
        downtimeRequired: downtimeRequiredController.text,
        activityDuration: activityDurationController.text,
        activityStartDate: activityStartDateController.text,
        activityEndDate: activityEndDateController.text,
        applicableSite: applicableSiteController.text,
        priority: priorityController.text,
        changeImpact: changeWillImpactController.text,
        overallChangeImpact: overallChangeImpactController.text,
        activities: activities,
        supportingDocument: supportingDocumentsController.text,
      );
      debugPrint('PDF generated, size: ${pdfBytes.length} bytes');

      // 4. Download PDF locally
      final fileName = 'CR_${crNumberController.value}.pdf';
      final blob = html.Blob([pdfBytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      // ignore: unused_local_variable
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
      debugPrint('PDF downloaded locally');

      // 5. Upload PDF to Supabase
      debugPrint('Uploading PDF to Supabase...');
      await supabase.storage.from('crf').uploadBinary(fileName, pdfBytes);
      debugPrint('PDF uploaded successfully');

      // 6. Get public URL
      final pdfUrl = supabase.storage.from('crf').getPublicUrl(fileName);
      debugPrint('PDF public URL: $pdfUrl');

      // 7. Update master_crf with PDF URL
      await supabase
          .from('master_crf')
          .update({'pdf_url': pdfUrl})
          .eq('id', crId.value);

      // 8. Clear form and navigate
      isSubmitted.value = true;
      // clearform();

      // Navigate to HOD approval with PDF URL
      Get.offAndToNamed(
        AppRoutes.approverHOD1,
        arguments: {
          'pdfUrl': pdfUrl,
          'crId': crId.value,
          'duration': activityDurationController.text,
        },
      );
    } catch (e) {
      debugPrint('Error in sendForApproval: $e');
      SnackbarService.showError(
        'Failed to submit change request: ${e.toString()}',
      );
    }
  }

  Future<void> generatePdf() async {
    try {
      final pdf = await PdfService.generateCrfPdf(
        crNumber: crNumberController.value,
        requestDate: crDateofRequestController.value,
        scopeOfChange: crScopeOfChange.text,
        description: crDescriptionController.text,
        changeInitiator: changeInitiatorController.text,
        downtimeRequired: downtimeRequiredController.text,
        activityDuration: activityDurationController.text,
        activityStartDate: activityStartDateController.text,
        activityEndDate: activityEndDateController.text,
        applicableSite: applicableSiteController.text,
        priority: priorityController.text,
        changeImpact: changeWillImpactController.text,
        overallChangeImpact: overallChangeImpactController.text,
        activities: activities,
        supportingDocument: supportingDocumentsController.text,
      );

      final fileName = 'CR_${crNumberController.value}.pdf';
      final blob = html.Blob([pdf], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      // ignore: unused_local_variable
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', fileName)
        ..click();
      html.Url.revokeObjectUrl(url);

      // Get.snackbar('Success', 'PDF downloaded successfully');
      // clearform();
    } catch (e) {
      debugPrint('Error generating PDF: $e');
      // Get.snackbar('Error', 'Failed to generate PDF: $e');
    }
  }
}
