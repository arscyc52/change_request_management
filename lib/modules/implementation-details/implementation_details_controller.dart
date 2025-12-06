import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:universal_html/html.dart' as html;
import '../../core/services/pdf_service.dart';
import '../../core/services/snackbar_service.dart';
import '../../routes/routes.dart';

class ImplementationDetailsController extends GetxController {
  final nameController = TextEditingController();
  final changesReviewedByController = TextEditingController();
  final designationController = TextEditingController();
  final actualTimeController = TextEditingController();
  final stController = TextEditingController();
  final edController = TextEditingController();
  final dateOfChangeImplementedController = TextEditingController();
  final implementationsComment = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final supabase = Supabase.instance.client;
  final crId = 0.obs;

  final List<String> statusOptions = [
    'Completed',
    'Failed, Rolled Back, Deffered For More Testings',
  ];
  final statusController = TextEditingController();

  // PDF URL and CR data
  // final pdfUrl = ''.obs;
  final crNumber = 0.obs;
  final duration = ''.obs;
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

  // HOD approval data (to include in PDF)
  final hodName = ''.obs;
  final hodDesignation = ''.obs;
  final hodDepartment = ''.obs;
  final hodDate = ''.obs;
  final hodDowntimeApproved = ''.obs;
  final hodDuration = ''.obs;
  final initiatorName = ''.obs;
  final initiatorDesignation = ''.obs;
  final initiatorDepartment = ''.obs;

  //ceo data
  final ceoName = ''.obs;
  final ceoDesignation = ''.obs;
  final ceoDate = ''.obs;
  final ceoDowntimeApproved = ''.obs;
  final ceoDuration = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      crId.value = Get.arguments['crId'] ?? 0;
      duration.value = Get.arguments['duration'] ?? '';
    }

    fetchCRData();
  }

  Future<void> fetchCRData() async {
    try {
      // 1. Fetch master CRF data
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

      // 2. Fetch list items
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
          .select('*')
          .eq('cr_id', crId.value);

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

        // Fetch associated resource username
        final userResponse = await supabase
            .from('users')
            .select('username')
            .eq('user_id', activity['associated_resource'])
            .single();

        activities.add({
          'changeType': changeType,
          'changeOutcome': activity['change_outcome'] ?? '',
          'actionRequired': activity['action_required'] ?? '',
          'associatedResources': userResponse['username'] ?? '',
          'actionImpact': activity['action_impact'] ?? '',
          'changeJustification': activity['change_justification'] ?? '',
          'productionCriticalImpact1': activity['risk_assessment'] ?? '',
          'productionCriticalImpact2':
              activity['risk_mitigation_strategy'] ?? '',
          'uatDate': activity['uat_date'] ?? '',
          'uatSignedOff': uatSignedOff,
        });
      }

      // 6. Fetch HOD approval data
      final hodApprovalResponse = await supabase
          .from('approver_actions')
          .select('*')
          .eq('cr_id', crId.value)
          .order('action_time', ascending: false)
          .limit(1)
          .maybeSingle();

      if (hodApprovalResponse != null) {
        hodName.value = hodApprovalResponse['hod_name'] ?? '';
        hodDesignation.value = hodApprovalResponse['hod_designation'] ?? '';
        hodDepartment.value = hodApprovalResponse['hod_department'] ?? '';
        hodDate.value = hodApprovalResponse['hod_date'] ?? '';
        hodDowntimeApproved.value =
            hodApprovalResponse['hod_downtime_approved'] ?? '';
        hodDuration.value = hodApprovalResponse['initiator_duration'] ?? '';
        initiatorName.value = hodApprovalResponse['initiator_name'] ?? '';
        initiatorDesignation.value =
            hodApprovalResponse['initiator_designation'] ?? '';
        initiatorDepartment.value =
            hodApprovalResponse['initiator_department'] ?? '';

        //ceo data
        ceoName.value = hodApprovalResponse['ceo_name'] ?? '';
        ceoDesignation.value = hodApprovalResponse['ceo_designation'] ?? '';
        ceoDate.value = hodApprovalResponse['ceo_date'] ?? '';
        ceoDowntimeApproved.value =
            hodApprovalResponse['ceo_downtime_approved'] ?? '';
        ceoDuration.value = hodApprovalResponse['ceo_duration'] ?? '';
      }

      debugPrint('CR data fetched successfully');
    } catch (e) {
      debugPrint('Error fetching CR data: $e');
      SnackbarService.showError('Failed to fetch CR data: $e');
    }
  }

  void sendForReview() async {
    if (!formKey.currentState!.validate()) {
      SnackbarService.showWarning('Please fill all required fields');
      return;
    }

    try {
      await supabase.from('post_deployment').insert({
        'changes_reviewed_by': changesReviewedByController.text,
        'name': nameController.text,
        'designation': designationController.text,
        'deployment_start_time': stController.text,
        'deployment_end_time': edController.text,
        'actual_time': actualTimeController.text,
        'implementation_date': dateOfChangeImplementedController.text,
        'implementation_comments': implementationsComment.text,
        'status': statusController.text,
        'cr_id': crId.value,
      });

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
        hodName: hodName.value,
        hodDesignation: hodDesignation.value,
        hodDepartment: hodDepartment.value,
        name: initiatorName.value,
        designation: initiatorDesignation.value,
        department: initiatorDepartment.value,
        hodDate: hodDate.value,
        hodDowntimeApproved: hodDowntimeApproved.value,
        // hodDuration: hodDuration.value,
        // CEO Approval fields
        ceoName: ceoName.value,
        ceoDesignation: ceoDesignation.value,
        ceoDate: ceoDate.value,
        // ceoDuration: ceoDuration.value,
        changeReviewerName: nameController.text,
        changeReviewerDesignation: designationController.text,
        implementationDate: dateOfChangeImplementedController.text,
        st: stController.text,
        ed: edController.text,
        actualTime: actualTimeController.text,
        implementationComments: implementationsComment.text,
        implementationStatus: statusController.text,
        duration: duration.value,
      );
      debugPrint('PDF generated, size: ${pdfBytes.length} bytes');

      // 3. Download PDF locally
      final fileName = 'CR_${crNumber.value}_POST_DEPLOYMENT.pdf';
      final blob = html.Blob([pdfBytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      // ignore: unused_local_variable
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
      debugPrint('PDF downloaded locally');

      // Upload new file
      await supabase.storage.from('crf').uploadBinary(fileName, pdfBytes);
      debugPrint('PDF uploaded successfully');

      // 5. Get public URL
      final newPdfUrl = supabase.storage.from('crf').getPublicUrl(fileName);
      debugPrint('PDF public URL: $newPdfUrl');

      // 6. Update master_crf with new PDF URL
      await supabase
          .from('master_crf')
          .update({'pdf_url': newPdfUrl})
          .eq('id', crId.value);
      debugPrint('Master CRF updated with new PDF URL');

      // 8. Navigate to implementation details with updated PDF URL
      Get.offAndToNamed(
        AppRoutes.approverHOD2,
        arguments: {'pdfUrl': newPdfUrl, 'crId': crId.value},
      );

      SnackbarService.showSuccess(
        'Implementation details submitted successfully',
      );
    } on Exception catch (e) {
      debugPrint('Error submitting implementation details: $e');
      SnackbarService.showError('Failed to submit implementation details: $e');
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    changesReviewedByController.dispose();
    designationController.dispose();
    actualTimeController.dispose();
    stController.dispose();
    edController.dispose();
    dateOfChangeImplementedController.dispose();
    implementationsComment.dispose();
    super.onClose();
  }
}
