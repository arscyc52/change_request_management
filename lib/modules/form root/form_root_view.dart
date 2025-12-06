import 'package:change_request_management/core/theme/colors.dart';
import 'package:change_request_management/modules/form%20root/form_root_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../core/global widgets/global_widgets.dart';
import '../home/home_controller.dart';

class FormRootView extends GetView<FormRootController> {
  FormRootView({super.key});

  final formController = Get.find<HomeController>();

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
      appBar: MAppbar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
          child: Form(
            key: controller.formkey,
            child: Column(
              children: [
                Header(title: 'CRF Form ', isMainpage: false),
                const SizedBox(height: 10),
                fields,
                Column(
                  children: [
                    const SizedBox(height: 10),
                    Obx(
                      () => DynamicDropdown(
                        label: 'Overall Change Impact:',
                        options: controller.overallChangeImpactOptions.value,
                        controller: controller.overallChangeImpactController,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DynamicTextField(
                      label: 'CR Description:',
                      maxLines: 4,
                      controller: controller.crDescriptionController,
                      isRequired: true,
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'Assigned Activities',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Obx(
                        () => MButton(
                          function: () => controller.addActivity(),
                          title: 'Add Activity',
                          bgcolor: controller.isEnabled.value
                              ? AppColors.primary
                              : AppColors.textField,
                          fgcolor: controller.isEnabled.value
                              ? AppColors.white
                              : AppColors.secondary,
                        ),
                      ),
                      // child: MButton(
                      //   function: () => controller.addActivity(),
                      //   title: 'Add Activity',
                      //   bgcolor: AppColors.primary,
                      //   fgcolor: AppColors.white,
                      // ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Obx(
                  () => Mtable(
                    columns: controller.columns,
                    rows: controller.rows,
                    horizontalController: controller.horizontalController,
                    verticalController: controller.verticalController,
                  ),
                ),
                SizedBox(height: Get.height * 0.15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(
                      () => controller.activities.isNotEmpty
                          ? MButton(
                              function: () => controller.sendForApproval(),
                              title: 'Send for Approval',
                              bgcolor: AppColors.primary,
                              fgcolor: AppColors.white,
                            )
                          : SizedBox.shrink(),
                    ),
                    // const SizedBox(width: 20),
                    // Obx(
                    //   () =>
                    //       controller.activities.isNotEmpty &&
                    //           controller.isSubmitted.value
                    //       ? MButton(
                    //           function: () => controller.generatePdf(),
                    //           title: 'Download as PDF',
                    //           bgcolor: AppColors.primary,
                    //           fgcolor: AppColors.white,
                    //         )
                    //       : SizedBox.shrink(),
                    // ),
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
              DynamicTextField(
                label: 'Scope of Change:',
                controller: controller.crScopeOfChange,
                isRequired: true,
              ),
              const SizedBox(height: 10),
              Obx(
                () => DynamicDropdown(
                  label: 'Change Initiator:',
                  options: controller.changeInitiatorOptions.value,
                  controller: controller.changeInitiatorController,
                  isRequired: true,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Obx(
                      () => DynamicDropdown(
                        label: 'Downtime Required:',
                        options: controller.downtimeRequiredOptions.value,
                        controller: controller.downtimeRequiredController,
                        isRequired: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 1,
                    child: Obx(
                      () => MButton(
                        function: controller.isTimeEnabled.value
                            ? () async {
                                final startTime = await showTimePicker(
                                  context: Get.context!,
                                  initialTime: TimeOfDay.now(),
                                );
                                if (startTime != null) {
                                  controller.startDowntimeTime.value =
                                      startTime;
                                  final endTime = await showTimePicker(
                                    context: Get.context!,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (endTime != null) {
                                    controller.endDowntimeTime.value = endTime;
                                  }
                                }
                              }
                            : () {},
                        title:
                            (controller.startDowntimeTime.value == null ||
                                controller.endDowntimeTime.value == null)
                            ? 'Pick Time'
                            : (() {
                                final start =
                                    controller.startDowntimeTime.value!;
                                final end = controller.endDowntimeTime.value!;
                                final startMinutes =
                                    start.hour * 60 + start.minute;
                                final endMinutes = end.hour * 60 + end.minute;
                                final diff = endMinutes - startMinutes;
                                if (diff < 0) return 'Invalid Time';
                                final hours = diff ~/ 60;
                                final minutes = diff % 60;
                                controller.downTime.value = TimeOfDay(
                                  hour: hours,
                                  minute: minutes,
                                );
                                return '${hours}h ${minutes}m';
                              })(),
                        bgcolor: controller.isTimeEnabled.value
                            ? AppColors.primary
                            : AppColors.textField,
                        fgcolor: controller.isTimeEnabled.value
                            ? AppColors.white
                            : AppColors.secondary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Obx(
                () => DynamicDropdown(
                  label: 'Applicable \nSite:',
                  options: controller.applicableSiteOptions.value,
                  controller: controller.applicableSiteController,
                  isRequired: true,
                ),
              ),
              const SizedBox(height: 10),
              Obx(
                () => DynamicDropdown(
                  label: 'Priority:',
                  options: controller.priorityOptions.value,
                  controller: controller.priorityController,
                  isRequired: true,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            children: [
              DynamicDateTimePicker(
                label: 'Start \nDate:',
                controller: controller.activityStartDateController,
                isDateTime: true,
                isRequired: true,
                onSelected: (DateTime picked) {
                  controller.activityStartDate.value = picked;
                  controller.calculateActivityDuration();
                },
              ),
              const SizedBox(height: 10),
              DynamicDateTimePicker(
                label: 'End \nDate:',
                isDateTime: true,
                controller: controller.activityEndDateController,
                isRequired: true,
                onSelected: (DateTime picked) {
                  controller.activityEndDate.value = picked;
                  controller.calculateActivityDuration();
                },
              ),
              const SizedBox(height: 10),
              DynamicTextField(
                label: 'Activity Duration:',
                controller: controller.activityDurationController,
                readOnly: true,
                isRequired: true,
              ),
              const SizedBox(height: 10),
              Obx(
                () => DynamicDropdown(
                  label: 'Change Will Impact:',
                  options: controller.changeWillImpactOptions.value,
                  controller: controller.changeWillImpactController,
                  isRequired: true,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: DynamicTextField(
                      label: 'Supporting Documents:',
                      controller: controller.supportingDocumentsController,
                      readOnly: true,
                      isRequired: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: MButton(
                      function: () => controller.pickFiles(),
                      title: 'Upload',
                      bgcolor: AppColors.primary,
                      fgcolor: AppColors.white,
                    ),
                  ),
                ],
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
        DynamicTextField(
          label: 'Scope of Change:',
          controller: controller.crScopeOfChange,
          isRequired: true,
        ),
        const SizedBox(height: 10),
        Obx(
          () => DynamicDropdown(
            label: 'Change Initiator:',
            options: controller.changeInitiatorOptions.value,
            controller: controller.changeInitiatorController,
            isRequired: true,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Obx(
                () => DynamicDropdown(
                  label: 'Downtime Required:',
                  options: controller.downtimeRequiredOptions.value,
                  controller: controller.downtimeRequiredController,
                  isRequired: true,
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              flex: 1,
              child: Obx(
                () => MButton(
                  function: controller.isTimeEnabled.value
                      ? () async {
                          final startTime = await showTimePicker(
                            context: Get.context!,
                            initialTime: TimeOfDay.now(),
                          );
                          if (startTime != null) {
                            controller.startDowntimeTime.value = startTime;
                            final endTime = await showTimePicker(
                              context: Get.context!,
                              initialTime: TimeOfDay.now(),
                            );
                            if (endTime != null) {
                              controller.endDowntimeTime.value = endTime;
                            }
                          }
                        }
                      : () {},
                  title:
                      (controller.startDowntimeTime.value == null ||
                          controller.endDowntimeTime.value == null)
                      ? 'Pick Time'
                      : (() {
                          final start = controller.startDowntimeTime.value!;
                          final end = controller.endDowntimeTime.value!;
                          final startMinutes = start.hour * 60 + start.minute;
                          final endMinutes = end.hour * 60 + end.minute;
                          final diff = endMinutes - startMinutes;
                          if (diff < 0) return 'Invalid Time';
                          final hours = diff ~/ 60;
                          final minutes = diff % 60;
                          controller.downTime.value = TimeOfDay(
                            hour: hours,
                            minute: minutes,
                          );
                          return '${hours}h ${minutes}m';
                        })(),
                  bgcolor: controller.isTimeEnabled.value
                      ? AppColors.primary
                      : AppColors.textField,
                  fgcolor: controller.isTimeEnabled.value
                      ? AppColors.white
                      : AppColors.secondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        DynamicDateTimePicker(
          label: 'Start Date:',
          isDateTime: true,
          controller: controller.activityStartDateController,
          isRequired: true,
          onSelected: (DateTime picked) {
            controller.activityStartDate.value = picked;
            controller.calculateActivityDuration();
          },
        ),
        const SizedBox(height: 10),
        DynamicDateTimePicker(
          label: 'End Date:',
          isDateTime: true,
          controller: controller.activityEndDateController,
          isRequired: true,
          onSelected: (DateTime picked) {
            controller.activityEndDate.value = picked;
            controller.calculateActivityDuration();
          },
        ),
        const SizedBox(height: 10),
        DynamicTextField(
          label: 'Activity Duration:',
          controller: controller.activityDurationController,
          readOnly: true,
          isRequired: true,
        ),
        const SizedBox(height: 10),
        Obx(
          () => DynamicDropdown(
            label: 'Applicable Site:',
            options: controller.applicableSiteOptions.value,
            controller: controller.applicableSiteController,
            isRequired: true,
          ),
        ),
        const SizedBox(height: 10),
        Obx(
          () => DynamicDropdown(
            label: 'Priority:',
            options: controller.priorityOptions.value,
            controller: controller.priorityController,
            isRequired: true,
          ),
        ),
        const SizedBox(height: 10),
        Obx(
          () => DynamicDropdown(
            label: 'Change Will Impact:',
            options: controller.changeWillImpactOptions.value,
            controller: controller.changeWillImpactController,
            isRequired: true,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DynamicTextField(
                label: 'Supporting Documents:',
                controller: controller.supportingDocumentsController,
                readOnly: true,
                // isRequired: true,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 1,
              child: MButton(
                function: () => controller.pickFiles(),
                title: 'Upload',
                bgcolor: AppColors.primary,
                fgcolor: AppColors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
