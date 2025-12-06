import 'package:change_request_management/core/global%20widgets/global_widgets.dart';
import 'package:change_request_management/core/theme/colors.dart';
import 'package:change_request_management/modules/report/report_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ReportView extends GetView<ReportController> {
  const ReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context);

    Widget fields;
    if (breakpoint.isDesktop) {
      fields = webfields();
    } else {
      fields = mobilefields();
    }
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40),
        child: Column(
          children: [
            Header(title: 'Report', isMainpage: true),
            const SizedBox(height: 20),
            fields,
            const SizedBox(height: 20),
            const Divider(color: AppColors.black),
            const SizedBox(height: 20),
            Mtable(
              columns: controller.columns,
              rows: controller.rows,
              horizontalController: controller.horizontalController,
              verticalController: controller.verticalController,
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget webfields() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: Column(
            children: [
              DynamicTextField(
                controller: controller.datefrom,
                label: 'Date From',
              ),
              const SizedBox(height: 20),
              DynamicDropdown(
                controller: controller.environment,
                options: ['Production Recovery', 'Disaster Recovery'],
                label: 'Environment',
              ),
              const SizedBox(height: 20),
              DynamicDropdown(
                controller: controller.priority,
                options: ['High', 'Medium', 'Low'],
                label: 'Priority',
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            children: [
              DynamicTextField(controller: controller.dateto, label: 'Date To'),
              const SizedBox(height: 20),
              DynamicDropdown(
                controller: controller.impactedarea,
                options: ['Core Application', 'System Component', 'UI'],
                label: 'Impacted Area',
              ),
              const SizedBox(height: 20),
              DynamicTextField(controller: controller.crfid, label: 'CRF Id'),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            children: [
              DynamicDropdown(
                controller: controller.status,
                options: ['Active', 'Inactive'],
                label: 'Status',
              ),
              const SizedBox(height: 20),
              DynamicDropdown(
                controller: controller.type,
                options: [
                  'Change',
                  'Enhancement',
                  'New Requirement',
                  'Fixation',
                ],
                label: 'Type',
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: MButton(
                  bgcolor: AppColors.buttonColorOK,
                  fgcolor: AppColors.black,
                  function: () {},
                  title: 'Search',
                ),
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
        DynamicTextField(controller: controller.datefrom, label: 'Date From'),
        const SizedBox(height: 20),
        DynamicTextField(controller: controller.dateto, label: 'Date To'),
        const SizedBox(height: 20),
        DynamicDropdown(
          controller: controller.environment,
          options: ['Production Recovery', 'Disaster Recovery'],
          label: 'Environment',
        ),
        const SizedBox(height: 20),
        DynamicDropdown(
          controller: controller.impactedarea,
          options: ['Core Application', 'System Component', 'UI'],
          label: 'Impacted Area',
        ),
        const SizedBox(height: 20),
        DynamicDropdown(
          controller: controller.priority,
          options: ['High', 'Medium', 'Low'],
          label: 'Priority',
        ),
        const SizedBox(height: 20),
        DynamicTextField(controller: controller.crfid, label: 'CRF Id'),
        const SizedBox(height: 20),
        DynamicDropdown(
          controller: controller.status,
          options: ['Active', 'Inactive'],
          label: 'Status',
        ),
        const SizedBox(height: 20),
        DynamicDropdown(
          controller: controller.type,
          options: ['Change', 'Enhancement', 'New Requirement', 'Fixation'],
          label: 'Type',
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: MButton(
            bgcolor: AppColors.buttonColorOK,
            fgcolor: AppColors.black,
            function: () {},
            title: 'Search',
          ),
        ),
      ],
    );
  }
}
