import 'package:change_request_management/modules/role/role_view.dart';
import 'package:change_request_management/modules/user/user_view.dart';
import 'package:change_request_management/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../auth/auth_controller.dart';
import '../dashboard/dashboard_view.dart';
import '../report/report_view.dart';
import '../status/status_view.dart';

class HomeController extends GetxController {
  final supabase = Supabase.instance.client;
  final authController = Get.find<AuthController>();
  late PageController pageController;
  final pageIndex = 0.obs;

  RxBool isEnabled = false.obs;

  List<Widget> pages = [
    const DashboardView(),
    const UserView(),
    const RoleView(),
    const ReportView(),
    const StatusView(),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: pageIndex.value);
  }

  @override
  void onReady() {
    super.onReady();
    if (!pageController.hasClients) {
      pageController = PageController(initialPage: 0);
    }
  }

  @override
  void onClose() {
    if (pageController.hasClients) {
      pageController.dispose();
    }
    super.onClose();
  }

  void newFormDialog() {
    Get.toNamed(AppRoutes.formRoot);
  }

  void navigateToPage(int index) {
    if (pageController.hasClients) {
      pageController.jumpToPage(index);
      pageIndex.value = index;
    } else {
      debugPrint("PageController is not attached to any PageView.");
    }
  }
}
