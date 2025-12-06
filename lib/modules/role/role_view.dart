import 'package:change_request_management/modules/role/role_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../core/global widgets/global_widgets.dart';
import '../../core/theme/colors.dart';

class RoleView extends GetView<RoleController> {
  const RoleView({super.key});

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
        padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
        child: Column(
          children: [
            Header(title: 'Role Management', isMainpage: true),
            const SizedBox(height: 20),
            fields,
            const SizedBox(height: 20),
            const Divider(color: AppColors.black),
            const SizedBox(height: 20),
            Obx(
              () => Mtable(
                columns: controller.columns,
                rows: controller.rows.toList(),
                horizontalController: controller.horizontalController,
                verticalController: controller.verticalController,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget webfields() {
    return Form(
      key: controller.formkey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: DynamicTextField(
                  controller: controller.nameController,
                  label: 'Name:',
                  isRequired: true,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: DynamicTextField(
                  controller: controller.descriptionController,
                  label: 'Description:',
                  isRequired: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Flexible(
                flex: 1,
                child: DynamicCheckboxGroup(
                  label: 'Responsibilities',
                  options: controller.responsiblityOptions,
                  selectedValues: controller.selectedResponsibilities,
                  allowMultiple: true,
                  isRequired: true,
                ),
              ),
              const SizedBox(width: 20),
              Flexible(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: MButton(
                    function: () => controller.addRole(),
                    title: 'Add Role',
                    bgcolor: AppColors.primary,
                    fgcolor: AppColors.white,
                    isLoading: controller.isloading.value,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget mobilefields() {
    return Form(
      key: controller.formkey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          DynamicTextField(
            controller: controller.nameController,
            label: 'Name:',
            isRequired: true,
          ),
          const SizedBox(height: 20),
          DynamicTextField(
            controller: controller.descriptionController,
            label: 'Description:',
            isRequired: true,
          ),
          const SizedBox(height: 20),
          DynamicCheckboxGroup(
            label: 'Responsibilities',
            options: controller.responsiblityOptions,
            selectedValues: controller.selectedResponsibilities,
            isRequired: true,
          ),
          const SizedBox(height: 20),
          MButton(
            function: () => controller.addRole(),
            title: 'Add Role',
            bgcolor: AppColors.primary,
            fgcolor: AppColors.white,
            isLoading: controller.isloading.value,
          ),
        ],
      ),
    );
  }
}
