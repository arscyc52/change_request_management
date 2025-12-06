import 'package:change_request_management/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/form root/form_root_controller.dart';
import '../theme/colors.dart';

class Header extends StatelessWidget {
  final String title;
  final bool isMainpage;
  const Header({super.key, required this.title, required this.isMainpage});

  @override
  Widget build(BuildContext context) {
    final fromRootController = Get.find<FormRootController>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            if (!isMainpage)
              Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: IconButton(
                  onPressed: () {
                    if (Get.key.currentState?.canPop() ?? false) {
                      Get.back();
                    } else {
                      Get.offAllNamed(AppRoutes.home);
                    }
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 30,
                    color: AppColors.white,
                  ),
                ),
              ),
            if (!isMainpage) const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            if (!isMainpage) const Spacer(),
            if (!isMainpage && MediaQuery.of(context).size.width > 620)
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(
                    () => Text(
                      'Date of Request: ${fromRootController.crDateofRequestController.value.day}-${fromRootController.crDateofRequestController.value.month}-${fromRootController.crDateofRequestController.value.year}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Obx(
                    () => Text(
                      'Change Request Number: VRG/\n${fromRootController.crNumberController.value}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: 5),
        const Divider(thickness: 5, color: AppColors.primary),
        const SizedBox(height: 20),
      ],
    );
  }
}
