import 'package:change_request_management/core/global%20widgets/global_widgets.dart';
import 'package:change_request_management/core/theme/colors.dart';
import 'package:change_request_management/modules/implementation-details/implementation_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ImplementationDetailsView
    extends GetView<ImplementationDetailsController> {
  const ImplementationDetailsView({super.key});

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
                Header(title: 'Implementation Details', isMainpage: false),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    'Outcome/Post-Deployment',
                    style: TextStyle(
                      decorationStyle: TextDecorationStyle.solid,
                      decoration: TextDecoration.underline,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                DynamicTextField(
                  label: 'Changes Reviewed By:',
                  controller: controller.changesReviewedByController,
                  isRequired: true,
                ),
                const SizedBox(height: 20),
                DynamicTextField(
                  label: 'Name:',
                  controller: controller.nameController,
                  isRequired: true,
                ),
                const SizedBox(height: 20),
                DynamicTextField(
                  label: 'Designation:',
                  controller: controller.designationController,
                  isRequired: true,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: DynamicTextField(
                        label: 'Start Time:',
                        controller: controller.stController,
                        labelWidth: 50,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: DynamicTextField(
                        label: 'End Time:',
                        controller: controller.edController,
                        labelWidth: 50,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: DynamicTextField(
                        label: 'Actual Time:',
                        controller: controller.actualTimeController,
                        suffixIcon: const Icon(Icons.hourglass_bottom_outlined),
                        isRequired: true,
                        // isTime: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                DynamicDateTimePicker(
                  label: 'Date of Change (Implemented):',
                  controller: controller.dateOfChangeImplementedController,
                  // readOnly: true,
                  suffixIcon: const Icon(Icons.hourglass_bottom_outlined),
                  isDate: true,
                  isRequired: true,
                ),
                const SizedBox(height: 20),
                DynamicDropdown(
                  label: 'Status',
                  options: controller.statusOptions,
                  controller: controller.statusController,
                  isRequired: true,
                ),
                const SizedBox(height: 20),
                DynamicTextField(
                  label: 'Implementation Comments:',
                  controller: controller.implementationsComment,
                  maxLines: 4,
                  isRequired: true,
                ),
                const SizedBox(height: 20),
                MButton(
                  function: () => controller.sendForReview(),
                  title: 'Send for Review',
                  bgcolor: AppColors.buttonColorOK,
                  fgcolor: AppColors.black,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
