import 'package:change_request_management/modules/approval%20HOD-1/approval_hod_1_controller.dart';
import 'package:change_request_management/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../core/global widgets/global_widgets.dart';
import '../../core/theme/colors.dart';

class ApprovalHod1View extends GetView<ApprovalHod1Controller> {
  const ApprovalHod1View({super.key});

  @override
  Widget build(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context);

    Widget fields;
    if (breakpoint.isDesktop) {
      fields = webfields();
    } else {
      fields = mobilefields();
    }
    return Scaffold(
      appBar: MAppbar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                Header(title: 'Approval HOD', isMainpage: false),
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
                const SizedBox(height: 20),
                Obx(
                  () => Mtable(
                    columns: controller.columns,
                    rows: controller.rows.value,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'HOD',
                  style: TextStyle(
                    decorationStyle: TextDecorationStyle.solid,
                    decoration: TextDecoration.underline,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                fields,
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
                      title: 'Send for Approval ->',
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

  Widget webfields() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              Obx(
                () => DynamicDropdown(
                  label: 'Name',
                  controller: controller.hodnameController,
                  options: controller.hodnameOptions.value,
                  isRequired: true,
                  onChanged: (value) {
                    // debugPrint('Selected HOD Name: $value');
                    controller.populateHodDetails(value!);
                  },
                ),
              ),
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Designation',
                controller: controller.hoddesignationController,
                isRequired: true,
                readOnly: true,
              ),
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Department',
                controller: controller.hoddepartmentController,
                isRequired: true,
                readOnly: true,
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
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
                isDate: true,
                isRequired: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget mobilefields() {
    return Column(
      children: [
        Obx(
          () => DynamicDropdown(
            label: 'Name',
            controller: controller.hodnameController,
            options: controller.hodnameOptions.value,
            isRequired: true,
            onChanged: (value) {
              // debugPrint('Selected HOD Name: $value');
              controller.populateHodDetails(value!);
            },
          ),
        ),
        const SizedBox(height: 5),
        DynamicTextField(
          label: 'Designation',
          controller: controller.hoddesignationController,
          isRequired: true,
          readOnly: true,
        ),
        const SizedBox(height: 5),
        DynamicTextField(
          label: 'Department',
          controller: controller.hoddepartmentController,
          isRequired: true,
          readOnly: true,
        ),
        const SizedBox(height: 5),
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
          isDate: true,
          isRequired: true,
        ),
      ],
    );
  }
}
