import 'package:responsive_framework/responsive_framework.dart';
import '../../core/theme/colors.dart';
import '/core/global%20widgets/global_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/user/user_controller.dart';

class UserView extends GetView<UserController> {
  const UserView({super.key});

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
            Header(title: 'User Management', isMainpage: true),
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
            // mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DynamicTextField(
                      controller: controller.nameController,
                      label: 'Name:',
                      isRequired: true,
                    ),
                    const SizedBox(height: 20),
                    DynamicTextField(
                      controller: controller.designationController,
                      label: 'Designation:',
                      isRequired: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 25),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DynamicTextField(
                      controller: controller.emailController,
                      label: 'Email:',
                      isRequired: true,
                      isEmail: true,
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => DynamicDropdown(
                        label: 'Role:',
                        controller: controller.roleController,
                        options: controller.roles.value,
                        isRequired: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 25),
              Expanded(
                child: Column(
                  children: [
                    DynamicTextField(
                      controller: controller.passwordController,
                      label: 'Password:',
                      isRequired: true,
                      isPassword: true,
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => DynamicDropdown(
                        label: 'Department:',
                        controller: controller.departmentController,
                        options: controller.department.value,
                        isRequired: true,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: MButton(
              function: () => controller.addUser(),
              title: 'Add User',
              bgcolor: AppColors.primary,
              fgcolor: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget mobilefields() {
    return Form(
      key: controller.formkey,
      child: Column(
        children: [
          DynamicTextField(
            controller: controller.nameController,
            label: 'Name:',
            isRequired: true,
          ),
          const SizedBox(height: 20),
          DynamicTextField(
            controller: controller.emailController,
            label: 'Email:',
            isRequired: true,
            isEmail: true,
          ),
          const SizedBox(height: 20),
          DynamicTextField(
            controller: controller.designationController,
            label: 'Designation:',
            isRequired: true,
          ),
          const SizedBox(height: 20),
          Obx(
            () => DynamicDropdown(
              label: 'Role:',
              options: controller.roles.value,
              controller: controller.roleController,
              isRequired: true,
            ),
          ),
          const SizedBox(height: 20),
          DynamicTextField(
            controller: controller.passwordController,
            label: 'Password:',
            isRequired: true,
            isPassword: true,
          ),
          const SizedBox(height: 20),
          Obx(
            () => DynamicDropdown(
              label: 'Department:',
              controller: controller.departmentController,
              options: controller.department.value,
              isRequired: true,
            ),
          ),
          const SizedBox(height: 20),
          MButton(
            function: () => controller.addUser(),
            title: 'Add User',
            bgcolor: AppColors.primary,
            fgcolor: AppColors.white,
            isLoading: controller.isloading.value,
          ),
        ],
      ),
    );
  }
}
