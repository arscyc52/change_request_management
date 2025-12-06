import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:universal_html/html.dart' as html;
import '../../core/services/pdf_service.dart';
import '../../core/services/snackbar_service.dart';
import '../../routes/routes.dart';

class ApprovalHod1Controller extends GetxController {
  final supabase = Supabase.instance.client;
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final designationController = TextEditingController();
  final departmentController = TextEditingController();
  final dateController = TextEditingController();
  final durationController = TextEditingController();
  final downtimerequiredController = TextEditingController();
  final List<String> downtimeRequiredOptions = ['Yes', 'No'];
  final downtimeApprovedController = TextEditingController();
  final List<String> downtimeapprovedOptions = ['Yes', 'No'];
  final approvalController = TextEditingController();
  final List<String> approvalOptions = ['Yes', 'No'];
  final commentController = TextEditingController();

  final hodnameController = TextEditingController();
  final hodnameOptions = <String>[].obs;
  final hoddesignationController = TextEditingController();
  final hoddepartmentController = TextEditingController();

  // PDF URL and CR data
  final pdfUrl = ''.obs;
  final crId = 0.obs;
  final crNumber = 0.obs;
  final crDate = Rx<DateTime?>(null);
  final scopeOfChange = ''.obs;
  final description = ''.obs;
  final changeInitiator = ''.obs;
  final downtimeRequired = false.obs;
  final activityDuration = ''.obs;
  final activityStartDate = ''.obs;
  final activityEndDate = ''.obs;
  final applicableSite = ''.obs;
  final priority = ''.obs;
  final changeImpact = ''.obs;
  final overallChangeImpact = ''.obs;
  final supportingDocument = ''.obs;

  final activities = <Map<String, String>>[].obs;
  final columns = <DataColumn>[
    const DataColumn(label: Text('Activity Id')),
    const DataColumn(label: Text('Resource Name')),
    const DataColumn(label: Text('Change Type')),
    const DataColumn(label: Text('UAT Date')),
  ].obs;
  var rows = <DataRow>[].obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      pdfUrl.value = Get.arguments['pdfUrl'] ?? '';
      crId.value = Get.arguments['crId'] ?? 0;
      durationController.text = Get.arguments['duration'] ?? '';

      // Fetch CR data for PDF regeneration
      fetchCRData();
    }
  }

  Future<void> fetchCRData() async {
    try {
      // 1. Fetch master CRF data (without join)
      final crfResponse = await supabase
          .from('master_crf')
          .select('*')
          .eq('id', crId.value)
          .single();

      crNumber.value = crfResponse['cr_number'];
      crDate.value = DateTime.parse(crfResponse['change_requested_date']);
      scopeOfChange.value = crfResponse['scope_of_change'];
      description.value = crfResponse['cr_description'];
      downtimeRequired.value = crfResponse['downtime_required'];
      activityDuration.value = crfResponse['activity_duration'];
      activityStartDate.value = crfResponse['activity_start_date'];
      activityEndDate.value = crfResponse['activity_end_date'];
      supportingDocument.value = crfResponse['supporting_document'] ?? '';

      // 2. Fetch list items separately
      final listItems = await supabase.from('list_items').select();

      // 3. Map IDs to display values
      changeInitiator.value = listItems.firstWhere(
        (item) =>
            item['id'].toString() == crfResponse['change_initiator'].toString(),
      )['list_type'];
      applicableSite.value = listItems.firstWhere(
        (item) =>
            item['id'].toString() == crfResponse['applicable_site'].toString(),
      )['list_type'];
      priority.value = listItems.firstWhere(
        (item) => item['id'].toString() == crfResponse['priority'].toString(),
      )['list_type'];
      changeImpact.value = listItems.firstWhere(
        (item) =>
            item['id'].toString() == crfResponse['priority_impact'].toString(),
      )['list_type'];
      overallChangeImpact.value = listItems.firstWhere(
        (item) =>
            item['id'].toString() == crfResponse['change_impact'].toString(),
      )['list_type'];

      // 4. Fetch activity details
      final activityResponse = await supabase
          .from('activity_details')
          .select('*, associated_resource(username)')
          .eq('cr_id', crId.value);

      debugPrint('Fetched activities response: $activityResponse');

      // 5. Process each activity
      for (var activity in activityResponse) {
        final changeType = listItems.firstWhere(
          (item) => item['id'].toString() == activity['change_type'].toString(),
        )['list_type'];
        final uatSignedOff = listItems.firstWhere(
          (item) =>
              item['id'].toString() ==
              activity['uat_signoff_attached'].toString(),
        )['list_type'];

        activities.add({
          'changeType': changeType,
          'changeOutcome': activity['change_outcome'] ?? '',
          'actionRequired': activity['action_required'] ?? '',
          'associatedResources':
              activity['associated_resource']['username'] ?? '',
          'actionImpact': activity['action_impact'] ?? '',
          'changeJustification': activity['change_justification'] ?? '',
          'productionCriticalImpact1': activity['risk_assessment'] ?? '',
          'productionCriticalImpact2':
              activity['risk_mitigation_strategy'] ?? '',
          'uatDate': activity['uat_date'] ?? '',
          'uatSignedOff': uatSignedOff,
        });
      }

      debugPrint('Fetched activities: $activities');

      final newRows = List.generate(activities.length, (int index) {
        final activity = activities[index];
        return DataRow(
          cells: [
            DataCell(Text((index + 1).toString())),
            DataCell(Text(activity['associatedResources'] ?? '')),
            DataCell(Text(activity['changeType'] ?? '')),
            DataCell(Text(activity['uatDate'] ?? '')),
          ],
        );
      });

      rows.addAll(newRows);

      // debugPrint(
      //   'Generated rows for activities table: ${rows.map((row) => row.cells.map((cell) => (cell.child as Text).data).toList()).toList()}',
      // );

      final users = await supabase.from('users').select('username');
      hodnameOptions.addAll(users.map<String>((user) => user['username']));
      debugPrint('HOD Name Options: $hodnameOptions');

      debugPrint('CR data fetched successfully');
    } catch (e) {
      debugPrint('Error fetching CR data: $e');
      SnackbarService.showError('Failed to fetch CR data: $e');
    }
  }

  void populateHodDetails(String username) async {
    try {
      final userResponse = await supabase
          .from('users')
          .select('designation, department(list_type)')
          .eq('username', username)
          .single();

      hoddesignationController.text = userResponse['designation'] ?? '';
      hoddepartmentController.text =
          userResponse['department']['list_type'] ?? '';

      // debugPrint('Populated HOD details for $username');
    } catch (e) {
      debugPrint('Error populating HOD details: $e');
      SnackbarService.showError('Failed to populate HOD details: $e');
    }
  }

  void sendForApproval() async {
    // Validate form
    if (!formKey.currentState!.validate()) {
      SnackbarService.showWarning('Please fill all required fields');
      return;
    }

    final inputDateFormat = DateFormat('dd-MM-yyyy');
    final outputDateFormat = DateFormat('yyyy-MM-dd');
    final parsedDate = inputDateFormat.parse(dateController.text);
    final formattedDate = outputDateFormat.format(parsedDate);

    // Cache all values
    final cachedName = nameController.text;
    final cachedDesignation = designationController.text;
    final cachedDepartment = departmentController.text;
    final cachedDate = formattedDate;
    final cachedDuration = durationController.text;
    final cachedDowntimeRequired = downtimerequiredController.text;
    final cachedDowntimeApproved = downtimeApprovedController.text;
    final cachedApproval = approvalController.text;
    final cachedComment = commentController.text;
    final cachedHodName = hodnameController.text;
    final cachedHodDesignation = hoddesignationController.text;
    final cachedHodDepartment = hoddepartmentController.text;

    try {
      // 1. Insert HOD approval data
      debugPrint('Inserting HOD approval data...');
      await supabase.from('approver_actions').insert({
        'cr_id': crId.value,
        'initiator_name': cachedName,
        'initiator_designation': cachedDesignation,
        'initiator_department': cachedDepartment,
        'hod_date': cachedDate,
        'initiator_duration': cachedDuration,
        'initiator_downtime_required': cachedDowntimeRequired,
        'hod_downtime_approved': cachedDowntimeApproved,
        'hod_approval': cachedApproval,
        'hod_comments': cachedComment,
        'hod_name': cachedHodName,
        'hod_designation': cachedHodDesignation,
        'hod_department': cachedHodDepartment,
      });
      debugPrint('HOD approval data inserted successfully');

      // 2. Generate PDF with approval data
      debugPrint('Generating PDF with HOD approval...');
      final pdfBytes = await PdfService.generateCrfPdf(
        crNumber: crNumber.value,
        requestDate: crDate.value ?? DateTime.now(),
        scopeOfChange: scopeOfChange.value,
        description: description.value,
        changeInitiator: changeInitiator.value,
        downtimeRequired: downtimeRequired.value ? 'Yes' : 'No',
        activityDuration: activityDuration.value,
        activityStartDate: activityStartDate.value,
        activityEndDate: activityEndDate.value,
        applicableSite: applicableSite.value,
        priority: priority.value,
        changeImpact: changeImpact.value,
        overallChangeImpact: overallChangeImpact.value,
        activities: activities,
        supportingDocument: supportingDocument.value,
        // HOD Approval fields
        hodName: cachedHodName,
        hodDesignation: cachedHodDesignation,
        hodDepartment: cachedHodDepartment,
        name: cachedName,
        designation: cachedDesignation,
        department: cachedDepartment,
        hodDate: cachedDate,
        hodDowntimeApproved: cachedDowntimeApproved,
        duration: cachedDuration,
      );
      debugPrint('PDF generated, size: ${pdfBytes.length} bytes');

      // 3. Download PDF locally
      final fileName = 'CR_${crNumber.value}_HOD_Approved.pdf';
      final blob = html.Blob([pdfBytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      // ignore: unused_local_variable
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
      debugPrint('PDF downloaded locally');

      await supabase.storage.from('crf').uploadBinary(fileName, pdfBytes);
      debugPrint('PDF uploaded successfully');

      // 4. Get public URL
      final newPdfUrl = supabase.storage.from('crf').getPublicUrl(fileName);
      debugPrint('PDF public URL: $newPdfUrl');

      // 5. Update master_crf with new PDF URL
      await supabase
          .from('master_crf')
          .update({'pdf_url': newPdfUrl})
          .eq('id', crId.value);
      debugPrint('Master CRF updated with new PDF URL');

      // 6. Show success message
      SnackbarService.showSuccess('HOD approval submitted successfully');

      // 7. Navigate to CEO approval with updated PDF URL
      Get.offAndToNamed(
        AppRoutes.approvalCEO,
        arguments: {
          'pdfUrl': newPdfUrl,
          'crId': crId.value,
          'name': cachedName,
          'designation': cachedDesignation,
          'department': cachedDepartment,
          'duration': cachedDuration,
          'downtimeRequired': cachedDowntimeRequired,
        },
      );
    } catch (e) {
      debugPrint('Error in sendForApproval: $e');
      SnackbarService.showError('Failed to submit approval: $e');
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    designationController.dispose();
    departmentController.dispose();
    dateController.dispose();
    durationController.dispose();
    downtimerequiredController.dispose();
    downtimeApprovedController.dispose();
    approvalController.dispose();
    commentController.dispose();
    hodnameController.dispose();
    hoddesignationController.dispose();
    hoddepartmentController.dispose();
    super.onClose();
  }
}
