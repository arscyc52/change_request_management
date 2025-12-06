import 'package:change_request_management/core/global%20widgets/global_widgets.dart';
import 'package:change_request_management/core/theme/colors.dart';
import 'package:change_request_management/modules/initiator-1/initiator_1_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Initiator1View extends GetView<Initiator1Controller> {
  final void Function(Map<String, String>)? onSave;
  const Initiator1View({super.key, this.onSave});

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
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),
              fields,
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Change Outcome:',
                controller: controller.changeOutcomeController,
                maxLines: 4,
                isRequired: true,
              ),
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Other Details:',
                controller: controller.otherDetailsController,
                maxLines: 4,
                readOnly: controller.changeTypeController.text != 'Other'
                    ? false
                    : true,
              ),
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Action Required:',
                controller: controller.actionRequiredController,
                maxLines: 4,
                isRequired: true,
              ),
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Action Impact:',
                controller: controller.actionImpactController,
                maxLines: 4,
                isRequired: true,
              ),
              const SizedBox(height: 5),
              DynamicTextField(
                label: 'Change Justification:',
                controller: controller.changeJustificationController,
                maxLines: 4,
                isRequired: true,
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MButton(
                    function: () => controller.addActivity(onSave),
                    title: 'Save',
                    bgcolor: AppColors.primary,
                    fgcolor: AppColors.white,
                  ),
                  const SizedBox(width: 20),
                  MButton(
                    function: () => Get.back(),
                    title: 'Return',
                    bgcolor: AppColors.primary,
                    fgcolor: AppColors.white,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget webfields() {
    return Column(
      children: [
        Row(
          children: [
            Obx(
              () => Expanded(
                child: DynamicDropdown(
                  label: 'Change Type:',
                  options: controller.changeTypeOptions.value,
                  controller: controller.changeTypeController,
                  isRequired: true,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: DynamicDropdown(
                label: 'Associated Resources:',
                controller: controller.associatedResourcesController,
                options: controller.associatedResourcesOptions,
                isRequired: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          'Production Critical Impact',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            decorationThickness: 1,
            decoration: TextDecoration.underline,
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Expanded(
              child: DynamicTextField(
                label: 'Risk Assessment',
                controller: controller.productionCriticalImpact1Controller,
                maxLines: 4,
                isRequired: true,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: DynamicTextField(
                label: 'Risk Mitigation Strategy',
                controller: controller.productionCriticalImpact2Controller,
                maxLines: 4,
                isRequired: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Expanded(
              child: DynamicDateTimePicker(
                label: 'UAT \nDate:',
                controller: controller.uatDateController,
                suffixIcon: Icon(Icons.calendar_month_outlined),
                isTime: false,
                isRequired: true,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Obx(
                () => DynamicDropdown(
                  label: 'UAT Signed Off:',
                  options: controller.uatSignedOffOptions.value,
                  controller: controller.uatSignedOffController,
                  isRequired: true,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget mobilefields() {
    return Column(
      children: [
        Obx(
          () => DynamicDropdown(
            label: 'Change Type:',
            options: controller.changeTypeOptions.value,
            controller: controller.changeTypeController,
            isRequired: true,
          ),
        ),
        const SizedBox(height: 5),
        DynamicDropdown(
          label: 'Associated Resources:',
          controller: controller.associatedResourcesController,
          options: controller.associatedResourcesOptions,
          isRequired: true,
        ),
        const SizedBox(height: 5),
        Text(
          'Production Critical Impact',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            decorationThickness: 1,
            decoration: TextDecoration.underline,
          ),
        ),
        const SizedBox(height: 5),
        DynamicTextField(
          label: 'Risk Assessment',
          controller: controller.productionCriticalImpact1Controller,
          maxLines: 4,
          isRequired: true,
        ),
        const SizedBox(height: 5),
        DynamicTextField(
          label: 'Risk Mitigation Strategy',
          controller: controller.productionCriticalImpact2Controller,
          maxLines: 4,
          isRequired: true,
        ),
        const SizedBox(height: 5),
        DynamicDateTimePicker(
          label: 'UAT \nDate:',
          controller: controller.uatDateController,
          suffixIcon: Icon(Icons.calendar_month_outlined),
          isDate: true,
          isRequired: true,
        ),
        const SizedBox(height: 5),
        Obx(
          () => DynamicDropdown(
            label: 'UAT Signed Off:',
            options: controller.uatSignedOffOptions.value,
            controller: controller.uatSignedOffController,
            isRequired: true,
          ),
        ),
      ],
    );
  }
}
