import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ApprovalHod2Controller extends GetxController {
  final nameController = TextEditingController();
  final designationController = TextEditingController();
  final departmentController = TextEditingController();
  final nameHODController = TextEditingController();
  final designationHODController = TextEditingController();
  final commentController = TextEditingController();

  final crId = 0.obs;
  final formKey = GlobalKey<FormState>();
  final pdfUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      crId.value = Get.arguments['crId'] ?? 0;
      pdfUrl.value = Get.arguments['pdfUrl'] ?? '';
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    designationController.dispose();
    departmentController.dispose();
    nameHODController.dispose();
    designationHODController.dispose();
    commentController.dispose();
    super.onClose();
  }
}
