import 'package:change_request_management/core/global%20widgets/global_widgets.dart';
import 'package:change_request_management/modules/approval%20CEO/approval_ceo_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../core/theme/colors.dart';
import '../../routes/routes.dart';

class ApprovalCeoView extends GetView<ApprovalCeoController> {
  const ApprovalCeoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MAppbar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                Header(title: 'Approval CEO', isMainpage: false),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    'Changes Requested',
                    style: TextStyle(
                      decorationStyle: TextDecorationStyle.solid,
                      decoration: TextDecoration.underline,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Obx(() {
                  if (controller.pdfUrl.value.isEmpty) {
                    return Container(
                      width: double.infinity,
                      height: 500,
                      color: AppColors.textField,
                      child: Center(child: Text('No PDF available')),
                    );
                  }
                  return Container(
                    width: double.infinity,
                    height: 1000,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.black),
                      color: AppColors.white,
                    ),
                    child: SfPdfViewer.network(
                      controller.pdfUrl.value,
                      pageLayoutMode: PdfPageLayoutMode.single,
                      enableDoubleTapZooming: true,
                      initialZoomLevel: 1.5,
                    ),
                  );
                }),
                const SizedBox(height: 30),
                Center(
                  child: Text(
                    'Changes Performed By',
                    style: TextStyle(
                      decorationStyle: TextDecorationStyle.solid,
                      decoration: TextDecoration.underline,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                DynamicTextField(
                  label: 'Name',
                  controller: controller.nameController,
                  isRequired: true,
                  readOnly: true,
                ),
                const SizedBox(height: 5),
                DynamicTextField(
                  label: 'Designation',
                  controller: controller.designationController,
                  isRequired: true,
                  readOnly: true,
                ),
                const SizedBox(height: 5),
                DynamicTextField(
                  label: 'Department',
                  controller: controller.departmentController,
                  isRequired: true,
                  readOnly: true,
                ),
                Row(
                  children: [
                    Expanded(
                      child: DynamicTextField(
                        label: 'Duration',
                        controller: controller.durationController,
                        // isRequired: true,
                        readOnly: true,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: DynamicTextField(
                        label: 'Downtime Required:',
                        controller: controller.downtimerequiredController,
                        // options: controller.downtimeRequiredOptions,
                        isRequired: true,
                        readOnly: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'CEO',
                  style: TextStyle(
                    decorationStyle: TextDecorationStyle.solid,
                    decoration: TextDecoration.underline,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      // flex: 3,
                      child: Column(
                        children: [
                          DynamicDropdown(
                            label: 'Downtime Approved:',
                            options: controller.downtimeapprovedOptions,
                            controller: controller.downtimeApprovedController,
                            isRequired: true,
                          ),
                          DynamicDropdown(
                            label: 'Approval:',
                            options: controller.approvalOptions,
                            controller: controller.approvalController,
                            isRequired: true,
                          ),
                          DynamicDateTimePicker(
                            label: 'Date:',
                            controller: controller.dateController,
                            suffixIcon: Icon(Icons.calendar_month_outlined),
                            isTime: false,
                            isRequired: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      // flex: 5,
                      child: Column(
                        children: [
                          DynamicTextField(
                            label: 'Name',
                            controller: controller.ceonameController,
                            isRequired: true,
                          ),
                          const SizedBox(height: 5),
                          DynamicTextField(
                            label: 'Designation',
                            controller: controller.ceodesignationController,
                            isRequired: true,
                          ),
                          const SizedBox(height: 5),
                          DynamicTextField(
                            label: 'Department',
                            controller: controller.ceodepartmentController,
                            isRequired: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                DynamicTextField(
                  label: 'Comments',
                  maxLines: 4,
                  controller: controller.commentController,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MButton(
                      function: () => Get.offAndToNamed(AppRoutes.home),
                      title: 'Reject',
                      bgcolor: AppColors.primary,
                      fgcolor: AppColors.white,
                    ),
                    const SizedBox(width: 20),
                    MButton(
                      function: () => controller.sendForApproval(),
                      title: 'Send for Implementation ->',
                      bgcolor: AppColors.buttonColorOK,
                      fgcolor: AppColors.black,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
