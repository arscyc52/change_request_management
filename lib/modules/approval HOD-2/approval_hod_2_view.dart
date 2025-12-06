import 'package:change_request_management/modules/approval%20HOD-2/approval_hod_2_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../core/global widgets/global_widgets.dart';
import '../../core/theme/colors.dart';

class ApprovalHod2View extends GetView<ApprovalHod2Controller> {
  const ApprovalHod2View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MAppbar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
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
              // const SizedBox(height: 30),
              // Center(
              //   child: Text(
              //     'Changes Performed By',
              //     style: TextStyle(
              //       decorationStyle: TextDecorationStyle.solid,
              //       decoration: TextDecoration.underline,
              //       fontSize: 24,
              //       fontWeight: FontWeight.bold,
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 10),
              // DynamicTextField(
              //   label: 'Name',
              //   controller: controller.nameController,
              // ),
              // const SizedBox(height: 5),
              // DynamicTextField(
              //   label: 'Designation',
              //   controller: controller.designationController,
              // ),
              // const SizedBox(height: 5),
              // DynamicTextField(
              //   label: 'Department',
              //   controller: controller.departmentController,
              // ),
              // const SizedBox(height: 20),
              // const Text(
              //   'HOD',
              //   style: TextStyle(
              //     decorationStyle: TextDecorationStyle.solid,
              //     decoration: TextDecoration.underline,
              //     fontSize: 24,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              // const SizedBox(height: 20),
              // Row(
              //   children: [
              //     Expanded(
              //       flex: 3,
              //       child: Column(
              //         children: [
              //           DynamicTextField(
              //             label: 'Name:',
              //             controller: controller.nameHODController,
              //           ),
              //           DynamicTextField(
              //             label: 'Designation:',
              //             controller: controller.designationHODController,
              //           ),
              //         ],
              //       ),
              //     ),
              //     const SizedBox(width: 20),
              //     Expanded(
              //       flex: 5,
              //       child: Column(
              //         children: const [
              //           DynamicTextField(
              //             label: 'Signature:',
              //             readOnly: true,
              //             maxLines: 4,
              //             labelWidth: 80,
              //           ),
              //         ],
              //       ),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 20),
              // DynamicTextField(
              //   label: 'Comments:',
              //   maxLines: 4,
              //   controller: controller.commentController,
              // ),
              // const SizedBox(height: 20),
              // MButton(
              //   function: () {
              //     Get.toNamed(AppRoutes.home);
              //   },
              //   title: 'Submit',
              //   bgcolor: AppColors.buttonColorOK,
              //   fgcolor: AppColors.black,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
