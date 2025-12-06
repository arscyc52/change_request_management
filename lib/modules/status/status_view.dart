import '../../core/global%20widgets/global_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/colors.dart';
import 'status_controller.dart';

class StatusView extends GetView<StatusController> {
  const StatusView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 40, right: 40),
      child: Column(
        children: [
          Header(title: 'Status', isMainpage: true),
          const SizedBox(height: 20),
          SizedBox(
            width: Get.width * 0.25,
            child: DynamicTextField(
              labelWidth: 80,
              controller: controller.searchId,
              label: 'Search:',
            ),
          ),
          const SizedBox(height: 20),
          const Divider(color: AppColors.black),
          const SizedBox(height: 20),
          Mtable(columns: controller.columns, rows: controller.rows,
                  horizontalController: controller.horizontalController,
                  verticalController: controller.verticalController,),
        ],
      ),
    );
  }
}
